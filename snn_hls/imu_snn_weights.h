#ifndef IMU_SNN_WEIGHTS_H
#define IMU_SNN_WEIGHTS_H

#include "ap_fixed.h"
#include "ap_int.h"

// ---------- types ----------
typedef ap_fixed<16, 8>  data_t;
typedef ap_fixed<24, 12> acc_t;
typedef ap_uint<1>       spike_t;

// ---------- network sizes ----------
static const int IN_CHANNELS       = 6;
static const int IN_SPIKE_CHANNELS = 12; // 6 channels x 2 (ON/OFF delta spikes)
static const int SEQ_LEN           = 64;
static const int N_IN              = IN_CHANNELS * SEQ_LEN; // 384

static const int C1                = 16; // conv1 output channels
static const int C2                = 32; // conv2 output channels
static const int C3                = 64; // conv3 output channels
static const int DENSE_UNITS       = 32; // fc1 hidden units
static const int N_CLASSES         = 5;  // square, circle, inf, straight_line, none

static const int P1_LEN            = 32; // after maxpool(2)
static const int P2_LEN            = 16; // after maxpool(2)
static const int P3_LEN            = 16; // after conv3 (pool=1)

// ---------- weights namespace (defined in imu_snn_weights_data.h) ----------
namespace weights {

extern const data_t NORM_MEAN[IN_CHANNELS];
extern const data_t NORM_INV_STD[IN_CHANNELS];
extern const data_t DELTA_THRESH[1];
extern const data_t LIF_BETA[1];
extern const data_t LIF_V_TH[1];

extern const data_t CONV1_W[C1][IN_SPIKE_CHANNELS][5];
extern const data_t CONV1_B[C1];

extern const data_t CONV2_W[C2][C1][3];
extern const data_t CONV2_B[C2];

extern const data_t CONV3_W[C3][C2][3];
extern const data_t CONV3_B[C3];

extern const data_t FC1_W[DENSE_UNITS][C3];
extern const data_t FC1_B[DENSE_UNITS];

extern const data_t FC2_W[N_CLASSES][DENSE_UNITS];
extern const data_t FC2_B[N_CLASSES];

} // namespace weights

#endif // IMU_SNN_WEIGHTS_H