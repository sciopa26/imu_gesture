#include "ap_fixed.h"
#include "ap_int.h"
#include "imu_cnn_weights_data.h"

typedef ap_fixed<16, 8>  data_t;
typedef ap_fixed<24, 12> acc_t;

// ============================================================
// ReLU
// ============================================================
static inline data_t relu_dt(data_t x) {
#pragma HLS INLINE
    return (x > 0) ? x : (data_t)0;
}

// ============================================================
// CONV1 (k=5, pad=2) + ReLU + MAXPOOL(2)
// ============================================================
static void conv1_relu_maxpool(
    data_t in[IN_CHANNELS][SEQ_LEN],
    data_t out[C1][P1_LEN])
{
#pragma HLS INLINE off
#pragma HLS BIND_OP op=mul impl=dsp

    for (int pt = 0; pt < P1_LEN; pt++) {
        for (int oc = 0; oc < C1; oc++) {
            data_t maxv = 0;
            int ot0 = 2 * pt;

            for (int p = 0; p < 2; p++) {
                int ot = ot0 + p;
                acc_t acc = weights::CONV1_B[oc];

                for (int ic = 0; ic < IN_CHANNELS; ic++) {
#pragma HLS PIPELINE II=1
                    for (int k = 0; k < 5; k++) {
                        int it = ot + k - 2;
                        data_t inval = ((unsigned)it < SEQ_LEN)
                            ? in[ic][it]
                            : (data_t)0;
                        acc += inval * weights::CONV1_W[oc][ic][k];
                    }
                }

                data_t v = relu_dt((data_t)acc);
                if (p == 0 || v > maxv) maxv = v;
            }
            out[oc][pt] = maxv;
        }
    }
}

// ============================================================
// CONV2 (k=3, pad=1) + ReLU + MAXPOOL(2)
// ============================================================
static void conv2_relu_maxpool(
    data_t in[C1][P1_LEN],
    data_t out[C2][P2_LEN])
{
#pragma HLS INLINE off
#pragma HLS BIND_OP op=mul impl=dsp

    for (int pt = 0; pt < P2_LEN; pt++) {
        for (int oc = 0; oc < C2; oc++) {
            data_t maxv = 0;
            int ot0 = 2 * pt;

            for (int p = 0; p < 2; p++) {
                int ot = ot0 + p;
                acc_t acc = weights::CONV2_B[oc];

                for (int ic = 0; ic < C1; ic++) {
#pragma HLS PIPELINE II=1
                    for (int k = 0; k < 3; k++) {
                        int it = ot + k - 1;
                        data_t inval = ((unsigned)it < P1_LEN)
                            ? in[ic][it]
                            : (data_t)0;
                        acc += inval * weights::CONV2_W[oc][ic][k];
                    }
                }

                data_t v = relu_dt((data_t)acc);
                if (p == 0 || v > maxv) maxv = v;
            }
            out[oc][pt] = maxv;
        }
    }
}

// ============================================================
// CONV3 (k=3, pad=1) + ReLU
// ============================================================
static void conv3_relu(
    data_t in[C2][P2_LEN],
    data_t out[C3][P3_LEN])
{
#pragma HLS INLINE off
#pragma HLS BIND_OP op=mul impl=dsp

    for (int ot = 0; ot < P3_LEN; ot++) {
        for (int oc = 0; oc < C3; oc++) {
            acc_t acc = weights::CONV3_B[oc];

            for (int ic = 0; ic < C2; ic++) {
#pragma HLS PIPELINE II=1
                for (int k = 0; k < 3; k++) {
                    int it = ot + k - 1;
                    data_t inval = ((unsigned)it < P2_LEN)
                        ? in[ic][it]
                        : (data_t)0;
                    acc += inval * weights::CONV3_W[oc][ic][k];
                }
            }
            out[oc][ot] = relu_dt((data_t)acc);
        }
    }
}

// ============================================================
// GAP -> FC1 -> FC2 -> LOGITS & ARGMAX (5 CLASSES)
// ============================================================
static int gap_fc_logits_argmax(
    data_t feat[C3][P3_LEN],
    data_t logits_out[N_CLASSES])
{
#pragma HLS INLINE off
#pragma HLS BIND_OP op=mul impl=dsp

    acc_t gap[C3];
#pragma HLS ARRAY_PARTITION variable=gap complete dim=1

    for (int ic = 0; ic < C3; ic++) {
#pragma HLS UNROLL
        gap[ic] = 0;
    }

    for (int t = 0; t < P3_LEN; t++) {
        for (int ic = 0; ic < C3; ic++) {
#pragma HLS PIPELINE II=1
            gap[ic] += feat[ic][t];
        }
    }

    const acc_t inv16 = (acc_t)1 / P3_LEN;
    for (int ic = 0; ic < C3; ic++) {
#pragma HLS PIPELINE II=1
        gap[ic] *= inv16;
    }

    // FC1 (64 -> 32) + ReLU
    data_t dense1[DENSE_UNITS];
#pragma HLS ARRAY_PARTITION variable=dense1 complete dim=1

    for (int o = 0; o < DENSE_UNITS; o++) {
        acc_t acc = weights::FC1_B[o];
        for (int ic = 0; ic < C3; ic++) {
#pragma HLS PIPELINE II=1
            acc += gap[ic] * weights::FC1_W[o][ic];
        }
        dense1[o] = relu_dt((data_t)acc);
    }

    // FC2 (32 -> 5) -> Logits
    acc_t logits[N_CLASSES];
#pragma HLS ARRAY_PARTITION variable=logits complete dim=1

    for (int o = 0; o < N_CLASSES; o++) {
        acc_t acc = weights::FC2_B[o];
        for (int i = 0; i < DENSE_UNITS; i++) {
#pragma HLS PIPELINE II=1
            acc += dense1[i] * weights::FC2_W[o][i];
        }
        logits[o] = acc;
        logits_out[o] = (data_t)acc;
    }

    // Argmax over 5 classes
    int argmax = 0;
    data_t maxv = (data_t)logits[0];
    for (int o = 1; o < N_CLASSES; o++) {
        data_t v = (data_t)logits[o];
        if (v > maxv) {
            maxv = v;
            argmax = o;
        }
    }
    return argmax;
}

// ============================================================
// TOP
// ============================================================
void imu_cnn(
    const data_t *input_seq,
    int *pred_out,
    data_t logits_out[N_CLASSES])
{
#pragma HLS INTERFACE m_axi port=input_seq offset=slave bundle=gmem depth=384
#pragma HLS INTERFACE s_axilite port=input_seq bundle=control
#pragma HLS INTERFACE s_axilite port=pred_out bundle=control
#pragma HLS INTERFACE s_axilite port=logits_out bundle=control
#pragma HLS INTERFACE s_axilite port=return bundle=control

    static data_t seq[IN_CHANNELS][SEQ_LEN];
    static data_t pool1[C1][P1_LEN];
    static data_t pool2[C2][P2_LEN];
    static data_t conv3[C3][P3_LEN];

#pragma HLS BIND_STORAGE variable=seq   type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=pool1 type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=pool2 type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=conv3 type=ram_2p impl=bram

    for (int ic = 0; ic < IN_CHANNELS; ic++) {
        for (int t = 0; t < SEQ_LEN; t++) {
#pragma HLS PIPELINE II=1
            seq[ic][t] = input_seq[ic * SEQ_LEN + t];
        }
    }

    conv1_relu_maxpool(seq, pool1);
    conv2_relu_maxpool(pool1, pool2);
    conv3_relu(pool2, conv3);

    *pred_out = gap_fc_logits_argmax(conv3, logits_out);
}
