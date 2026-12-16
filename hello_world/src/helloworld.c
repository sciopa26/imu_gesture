#include <stdint.h>
#include <string.h>

#include "xil_printf.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "xparameters.h"
#include "xiltimer.h"
#include "xuartps.h"

extern char inbyte(void);
extern void outbyte(char c);

// ============================================================
// UART CONFIGURATION (Vitis Unified IDE SDT flow)
// ============================================================
#ifdef STDIN_BASEADDRESS
#define UART_BASEADDR   STDIN_BASEADDRESS
#else
#define UART_BASEADDR   XPAR_XUARTPS_0_BASEADDR
#endif

#define UART_BAUD       921600u

// ============================================================
// IMU 1D-CNN INPUT DIMENSIONS (6 channels x 64 timesteps)
// ============================================================
#define IN_CHANNELS     6
#define SEQ_LEN         64
#define N_INPUTS        (IN_CHANNELS * SEQ_LEN)   // 384 samples
#define RX_BYTES        (N_INPUTS * 4)            // 1536 bytes (float32 LE)

// UART framing protocol (matches sender.py)
#define FRAME_START_0   0xA6u
#define FRAME_START_1   0x6Au
#define REPLY_START     0xA5u
#define REPLY_END       0x5Au

// ============================================================
// IMU_CNN AXI4-LITE REGISTER MAP (verify in ximu_cnn_hw.h)
// ============================================================
#ifdef XPAR_IMU_CNN_0_BASEADDR
#define IP_BASE_ADDR    XPAR_IMU_CNN_0_BASEADDR
#else
#define IP_BASE_ADDR    XPAR_IMU_CNN_0_S_AXI_CONTROL_BASEADDR
#endif

#define REG_AP_CTRL         0x00u
#define REG_INPUT_SEQ_L     0x10u
#define REG_INPUT_SEQ_H     0x14u
#define REG_PRED_OUT        0x1Cu
#define REG_LOGITS_BASE     0x30u
#define AP_DONE_BIT         1u


static const float NORM_MEAN[6]    = {-0.08537136f, -0.09090632f, 0.61628336f, 0.00226089f, -0.00163035f, 0.02300810f};
static const float NORM_INV_STD[6] = {0.40680829f, 0.35596871f, 0.76699799f, 1.44458365f, 1.04250324f, 2.39060307f};

// ============================================================
// Z-SCORE NORMALIZATION PARAMETERS (replace with checkpoint values)
// ============================================================

// ============================================================
// BUFFERS (64-byte aligned for AXI HP burst transfers)
// ============================================================
static uint8_t rx_buf[RX_BYTES];
static int16_t ddr_input[N_INPUTS] __attribute__((aligned(64)));

// ============================================================
// AXI-LITE & QUANTIZATION HELPERS
// ============================================================
static inline void ip_write(uint32_t offset, uint32_t val)
{
    Xil_Out32(IP_BASE_ADDR + offset, val);
}

static inline uint32_t ip_read(uint32_t offset)
{
    return Xil_In32(IP_BASE_ADDR + offset);
}

// Convert float32 to signed Q8.8 fixed-point (ap_fixed<16, 8>)
static inline int16_t float_to_q8_8(float val)
{
    float scaled = val * 256.0f;
    if (scaled >= 32767.0f) {
        return 32767;
    }
    if (scaled <= -32768.0f) {
        return -32768;
    }
    return (scaled >= 0.0f) ? (int16_t)(scaled + 0.5f) : (int16_t)(scaled - 0.5f);
}

// ============================================================
// UART HELPERS
// ============================================================
static void uart_set_baudrate(uint32_t baud)
{
    XUartPs uart_inst;
    XUartPs_Config *cfg = XUartPs_LookupConfig(UART_BASEADDR);
    if (!cfg) {
        return;
    }
    if (XUartPs_CfgInitialize(&uart_inst, cfg, cfg->BaseAddress) != XST_SUCCESS) {
        return;
    }
    XUartPs_SetOperMode(&uart_inst, XUARTPS_OPER_MODE_NORMAL);
    (void)XUartPs_SetBaudRate(&uart_inst, baud);
}

static inline uint8_t read_byte_blocking(void)
{
    return (uint8_t)inbyte();
}

static void wait_for_frame_header(void)
{
    while (1) {
        if (read_byte_blocking() == FRAME_START_0) {
            if (read_byte_blocking() == FRAME_START_1) {
                return;
            }
        }
    }
}

// Reply frame expected by sender.py:
//   0xA5 <pred u8> <time_us u32 LE> 0x5A (7 bytes total)
static void uart_send_reply(uint8_t pred, uint32_t time_us)
{
    outbyte((char)REPLY_START);
    outbyte((char)pred);

    outbyte((char)((time_us >> 0)  & 0xFFu));
    outbyte((char)((time_us >> 8)  & 0xFFu));
    outbyte((char)((time_us >> 16) & 0xFFu));
    outbyte((char)((time_us >> 24) & 0xFFu));

    outbyte((char)REPLY_END);
}

// ============================================================
// MAIN APPLICATION
// ============================================================
int main(void)
{
    Xil_ICacheEnable();
    Xil_DCacheEnable();
    uart_set_baudrate(UART_BAUD);

    xil_printf("\r\nIMU 1D-CNN PS-PL Accelerator Ready (baud=%lu)\r\n",
               (unsigned long)UART_BAUD);

    while (1) {
        wait_for_frame_header();

        // Read 16-bit little-endian payload length
        uint16_t len = (uint16_t)read_byte_blocking() |
                       ((uint16_t)read_byte_blocking() << 8);

        if (len != RX_BYTES) {
            continue;
        }

        // Receive 384 float32 samples (1536 bytes)
        for (int i = 0; i < RX_BYTES; i++) {
            rx_buf[i] = read_byte_blocking();
        }

        // Reconstruct float32, apply Z-score normalization, quantize to Q8.8
        for (int i = 0; i < N_INPUTS; i++) {
            uint32_t raw_bits =
                ((uint32_t)rx_buf[i * 4 + 0] << 0)  |
                ((uint32_t)rx_buf[i * 4 + 1] << 8)  |
                ((uint32_t)rx_buf[i * 4 + 2] << 16) |
                ((uint32_t)rx_buf[i * 4 + 3] << 24);

            float raw_val;
            memcpy(&raw_val, &raw_bits, sizeof(float));

            int ch = i / SEQ_LEN;
            float z = (raw_val - NORM_MEAN[ch]) * NORM_INV_STD[ch];
            ddr_input[i] = float_to_q8_8(z);
        }

        // Flush D-Cache so HP AXI master reads updated data from DDR
        Xil_DCacheFlushRange((UINTPTR)ddr_input, N_INPUTS * sizeof(int16_t));

        // Configure input_seq pointer in DDR (32-bit physical address on Zynq-7000)
        UINTPTR buf_addr = (UINTPTR)ddr_input;
        ip_write(REG_INPUT_SEQ_L, (uint32_t)(buf_addr & 0xFFFFFFFFu));
        ip_write(REG_INPUT_SEQ_H, 0u);

        // Measure pure hardware inference latency
        XTime t0, t1;
        XTime_GetTime(&t0);

        ip_write(REG_AP_CTRL, 0x01u); // Assert ap_start
        while (((ip_read(REG_AP_CTRL) >> AP_DONE_BIT) & 0x1u) == 0u) {
            // Poll ap_done
        }

        XTime_GetTime(&t1);

        uint64_t dt_ticks = (uint64_t)(t1 - t0);
        uint32_t time_us = (uint32_t)((dt_ticks * 1000000ULL) / (uint64_t)COUNTS_PER_SECOND);

        uint32_t pred = ip_read(REG_PRED_OUT);

        uart_send_reply((uint8_t)(pred & 0xFFu), time_us);
    }

    Xil_DCacheDisable();
    Xil_ICacheDisable();
    return 0;
}