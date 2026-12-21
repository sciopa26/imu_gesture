#include <stdint.h>
#include <string.h>

#include "xil_printf.h"
#include "xil_io.h"
#include "xil_cache.h"
#include "xparameters.h"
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
// ARM CORTEX-A9 GLOBAL TIMER (Zynq-7000 fixed MPCore map)
// ============================================================
#define GTIMER_BASEADDR     0xF8F00200u
#define GTIMER_CNT_LO       (GTIMER_BASEADDR + 0x00u)
#define GTIMER_CNT_HI       (GTIMER_BASEADDR + 0x04u)
#define GTIMER_CTRL         (GTIMER_BASEADDR + 0x08u)

// Global Timer runs on PERIPHCLK = CPU_CLK / 2 (325 MHz on Pynq-Z2)
#if defined(XPAR_CPU_CORE_CLOCK_FREQ_HZ)
#define GTIMER_BASE_CLK_HZ  ((uint64_t)XPAR_CPU_CORE_CLOCK_FREQ_HZ / 2ULL)
#elif defined(XPAR_PS7_CORTEXA9_0_CPU_CLK_FREQ_HZ)
#define GTIMER_BASE_CLK_HZ  ((uint64_t)XPAR_PS7_CORTEXA9_0_CPU_CLK_FREQ_HZ / 2ULL)
#else
#define GTIMER_BASE_CLK_HZ  325000000ULL
#endif

// ============================================================
// IMU 1D-CNN DIMENSIONS (6 channels x 64 timesteps -> 5 classes)
// ============================================================
#define IN_CHANNELS     6
#define SEQ_LEN         64
#define N_INPUTS        (IN_CHANNELS * SEQ_LEN)   // 384 Q8.8 samples
#define RX_BYTES        (N_INPUTS * 4)            // 1536 bytes (float32 LE)
#define N_CLASSES       5                         // square, circle, inf, straight_line, none

// UART framing protocol (matches sender_2.py)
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
#define REG_LOGITS_BASE     0x30u   // 5 x int16 Q8.8 packed across 0x30, 0x34, 0x38
#define AP_DONE_BIT         1u

// ============================================================
// Z-SCORE NORMALIZATION PARAMETERS (update from imu_cnn_weights_data.h)
// ============================================================
static const float NORM_MEAN[6]    = {-0.00464506f, -0.27238461f, 0.80904216f, 0.02364087f, 0.00986291f, -0.04357329f};
static const float NORM_INV_STD[6] = {0.30258271f, 0.29953983f, 0.48153996f, 1.07556653f, 0.87367737f, 1.40905833f};

// ============================================================
// BUFFERS (64-byte aligned for AXI HP burst transfers)
// ============================================================
static uint8_t rx_buf[RX_BYTES];
static int16_t ddr_input[N_INPUTS] __attribute__((aligned(64)));

// ============================================================
// GLOBAL TIMER HELPERS
// ============================================================
static uint64_t gtimer_enable_and_get_hz(void)
{
    uint32_t ctrl = Xil_In32(GTIMER_CTRL);
    if ((ctrl & 0x1u) == 0u) {
        Xil_Out32(GTIMER_CTRL, ctrl | 0x1u);
        ctrl = Xil_In32(GTIMER_CTRL);
    }
    uint32_t prescaler = (ctrl >> 8) & 0xFFu;
    return GTIMER_BASE_CLK_HZ / (uint64_t)(prescaler + 1u);
}

static inline uint64_t gtimer_read64(void)
{
    uint32_t hi1, lo, hi2;
    do {
        hi1 = Xil_In32(GTIMER_CNT_HI);
        lo  = Xil_In32(GTIMER_CNT_LO);
        hi2 = Xil_In32(GTIMER_CNT_HI);
    } while (hi1 != hi2);
    return ((uint64_t)hi1 << 32) | (uint64_t)lo;
}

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

// Read predicted class (0..4) and unpack all 5 Q8.8 output logits from AXI-Lite
static uint8_t read_cnn_results(int16_t logits_q8_8[N_CLASSES])
{
    uint32_t pred_raw = ip_read(REG_PRED_OUT);

    uint32_t w0 = ip_read(REG_LOGITS_BASE + 0x0u); // [logit0, logit1]
    uint32_t w1 = ip_read(REG_LOGITS_BASE + 0x4u); // [logit2, logit3]
    uint32_t w2 = ip_read(REG_LOGITS_BASE + 0x8u); // [logit4, padding]

    logits_q8_8[0] = (int16_t)(w0 & 0xFFFFu);
    logits_q8_8[1] = (int16_t)((w0 >> 16) & 0xFFFFu);
    logits_q8_8[2] = (int16_t)(w1 & 0xFFFFu);
    logits_q8_8[3] = (int16_t)((w1 >> 16) & 0xFFFFu);
    logits_q8_8[4] = (int16_t)(w2 & 0xFFFFu);

    uint8_t pred = (uint8_t)(pred_raw & 0xFFu);
    return (pred < N_CLASSES) ? pred : (N_CLASSES - 1u);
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

// Reply frame expected by sender_2.py:
//   0xA5 <pred u8> <time_us u32 LE> <logit0..4 i16 LE (Q8.8)> 0x5A (17 bytes total)
static void uart_send_reply(uint8_t pred, uint32_t time_us, const int16_t logits[N_CLASSES])
{
    outbyte((char)REPLY_START);
    outbyte((char)pred);

    outbyte((char)((time_us >> 0)  & 0xFFu));
    outbyte((char)((time_us >> 8)  & 0xFFu));
    outbyte((char)((time_us >> 16) & 0xFFu));
    outbyte((char)((time_us >> 24) & 0xFFu));

    for (int c = 0; c < N_CLASSES; c++) {
        uint16_t raw = (uint16_t)logits[c];
        outbyte((char)(raw & 0xFFu));
        outbyte((char)((raw >> 8) & 0xFFu));
    }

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

    uint64_t gtimer_hz = gtimer_enable_and_get_hz();

    xil_printf("\r\nIMU 1D-CNN Ready (classes=%d, baud=%lu, GTimer=%lu Hz, CTRL=0x%lx)\r\n",
               N_CLASSES,
               (unsigned long)UART_BAUD,
               (unsigned long)gtimer_hz,
               (unsigned long)Xil_In32(GTIMER_CTRL));

    int16_t logits[N_CLASSES];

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

        // Clear any stale COR ap_done bit before starting latency measurement
        (void)ip_read(REG_AP_CTRL);

        // Measure pure hardware CNN inference latency
        uint64_t t0 = gtimer_read64();

        ip_write(REG_AP_CTRL, 0x01u); // Assert ap_start
        while (((ip_read(REG_AP_CTRL) >> AP_DONE_BIT) & 0x1u) == 0u) {
            // Poll ap_done
        }

        uint64_t t1 = gtimer_read64();

        uint64_t dt_ticks = t1 - t0;
        uint32_t time_us = (uint32_t)((dt_ticks * 1000000ULL + (gtimer_hz / 2ULL)) / gtimer_hz);

        uint8_t pred = read_cnn_results(logits);
        uart_send_reply(pred, time_us, logits);
    }

    Xil_DCacheDisable();
    Xil_ICacheDisable();
    return 0;
}