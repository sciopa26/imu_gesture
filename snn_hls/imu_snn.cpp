#include "ap_fixed.h"
#include "ap_int.h"
#include "imu_snn_weights_data.h"

// ============================================================
// TEMPORAL DELTA-MODULATION ENCODER (6x64 -> 12x64 binary spikes)
// ============================================================
static void delta_encode(
    data_t in_seq[IN_CHANNELS][SEQ_LEN],
    spike_t out_spikes[IN_SPIKE_CHANNELS][SEQ_LEN])
{
#pragma HLS INLINE off

    const data_t thresh = weights::DELTA_THRESH[0];

    for (int c = 0; c < IN_CHANNELS; c++) {
        data_t ref = in_seq[c][0];
        out_spikes[2 * c][0]     = 0;
        out_spikes[2 * c + 1][0] = 0;

        for (int t = 1; t < SEQ_LEN; t++) {
#pragma HLS PIPELINE II=1
            data_t diff = in_seq[c][t] - ref;
            spike_t on_spk  = (diff >= thresh)  ? (spike_t)1 : (spike_t)0;
            spike_t off_spk = (diff <= -thresh) ? (spike_t)1 : (spike_t)0;

            out_spikes[2 * c][t]     = on_spk;
            out_spikes[2 * c + 1][t] = off_spk;

            if (on_spk) {
                ref += thresh;
            } else if (off_spk) {
                ref -= thresh;
            }
        }
    }
}

// ============================================================
// CONV1 (k=5, pad=2) + TemporalLIF1D + MAXPOOL(2)
// ============================================================
static void conv1_lif_maxpool(
    spike_t in[IN_SPIKE_CHANNELS][SEQ_LEN],
    spike_t out[C1][P1_LEN])
{
#pragma HLS INLINE off

    const acc_t beta = weights::LIF_BETA[0];
    const acc_t v_th = weights::LIF_V_TH[0];

    // Iterate oc outermost so membrane state evolves chronologically across t = 0..63
    for (int oc = 0; oc < C1; oc++) {
        acc_t mem = 0;

        for (int pt = 0; pt < P1_LEN; pt++) {
            spike_t pool_spk = 0;
            int ot0 = 2 * pt;

            for (int p = 0; p < 2; p++) {
                int ot = ot0 + p;
                acc_t acc = weights::CONV1_B[oc];

                for (int ic = 0; ic < IN_SPIKE_CHANNELS; ic++) {
#pragma HLS PIPELINE II=1
                    for (int k = 0; k < 5; k++) {
                        int it = ot + k - 2;
                        if ((unsigned)it < SEQ_LEN && in[ic][it]) {
                            acc += weights::CONV1_W[oc][ic][k];
                        }
                    }
                }

                mem = mem * beta + acc;
                spike_t spk = (mem >= v_th) ? (spike_t)1 : (spike_t)0;
                if (spk) {
                    mem -= v_th;
                }
                pool_spk |= spk;
            }
            out[oc][pt] = pool_spk;
        }
    }
}

// ============================================================
// CONV2 (k=3, pad=1) + TemporalLIF1D + MAXPOOL(2)
// ============================================================
static void conv2_lif_maxpool(
    spike_t in[C1][P1_LEN],
    spike_t out[C2][P2_LEN])
{
#pragma HLS INLINE off

    const acc_t beta = weights::LIF_BETA[0];
    const acc_t v_th = weights::LIF_V_TH[0];

    for (int oc = 0; oc < C2; oc++) {
        acc_t mem = 0;

        for (int pt = 0; pt < P2_LEN; pt++) {
            spike_t pool_spk = 0;
            int ot0 = 2 * pt;

            for (int p = 0; p < 2; p++) {
                int ot = ot0 + p;
                acc_t acc = weights::CONV2_B[oc];

                for (int ic = 0; ic < C1; ic++) {
#pragma HLS PIPELINE II=1
                    for (int k = 0; k < 3; k++) {
                        int it = ot + k - 1;
                        if ((unsigned)it < P1_LEN && in[ic][it]) {
                            acc += weights::CONV2_W[oc][ic][k];
                        }
                    }
                }

                mem = mem * beta + acc;
                spike_t spk = (mem >= v_th) ? (spike_t)1 : (spike_t)0;
                if (spk) {
                    mem -= v_th;
                }
                pool_spk |= spk;
            }
            out[oc][pt] = pool_spk;
        }
    }
}

// ============================================================
// CONV3 (k=3, pad=1) + TemporalLIF1D
// ============================================================
static void conv3_lif(
    spike_t in[C2][P2_LEN],
    spike_t out[C3][P3_LEN])
{
#pragma HLS INLINE off

    const acc_t beta = weights::LIF_BETA[0];
    const acc_t v_th = weights::LIF_V_TH[0];

    for (int oc = 0; oc < C3; oc++) {
        acc_t mem = 0;

        for (int ot = 0; ot < P3_LEN; ot++) {
            acc_t acc = weights::CONV3_B[oc];

            for (int ic = 0; ic < C2; ic++) {
#pragma HLS PIPELINE II=1
                for (int k = 0; k < 3; k++) {
                    int it = ot + k - 1;
                    if ((unsigned)it < P2_LEN && in[ic][it]) {
                        acc += weights::CONV3_W[oc][ic][k];
                    }
                }
            }

            mem = mem * beta + acc;
            spike_t spk = (mem >= v_th) ? (spike_t)1 : (spike_t)0;
            if (spk) {
                mem -= v_th;
            }
            out[oc][ot] = spk;
        }
    }
}

// ============================================================
// GAP -> FC1 -> StaticLIF -> FC2 -> LOGITS & ARGMAX
// ============================================================
static int gap_fc_lif_logits_argmax(
    spike_t feat[C3][P3_LEN],
    data_t logits_out[N_CLASSES])
{
#pragma HLS INLINE off
#pragma HLS BIND_OP op=mul impl=dsp

    const acc_t beta       = weights::LIF_BETA[0];
    const acc_t v_th       = weights::LIF_V_TH[0];
    const data_t inv_p3    = (data_t)1 / P3_LEN;
    const data_t inv_steps = (data_t)1 / DENSE_LIF_STEPS;

    ap_uint<8> spk_sum[C3];
#pragma HLS ARRAY_PARTITION variable=spk_sum complete dim=1

    for (int ic = 0; ic < C3; ic++) {
#pragma HLS UNROLL
        spk_sum[ic] = 0;
    }

    for (int t = 0; t < P3_LEN; t++) {
        for (int ic = 0; ic < C3; ic++) {
#pragma HLS PIPELINE II=1
            if (feat[ic][t]) {
                spk_sum[ic]++;
            }
        }
    }

    data_t gap[C3];
#pragma HLS ARRAY_PARTITION variable=gap complete dim=1

    for (int ic = 0; ic < C3; ic++) {
#pragma HLS PIPELINE II=1
        gap[ic] = (data_t)spk_sum[ic] * inv_p3;
    }

    // FC1 (64 -> 32) + StaticLIF (rate-coded over DENSE_LIF_STEPS ticks)
    data_t dense1[DENSE_UNITS];
#pragma HLS ARRAY_PARTITION variable=dense1 complete dim=1

    for (int o = 0; o < DENSE_UNITS; o++) {
        acc_t current = weights::FC1_B[o];
        for (int ic = 0; ic < C3; ic++) {
#pragma HLS PIPELINE II=1
            current += gap[ic] * weights::FC1_W[o][ic];
        }

        acc_t mem = 0;
        ap_uint<8> lif_spikes = 0;
        for (int s = 0; s < DENSE_LIF_STEPS; s++) {
#pragma HLS PIPELINE II=1
            mem = mem * beta + current;
            if (mem >= v_th) {
                mem -= v_th;
                lif_spikes++;
            }
        }
        dense1[o] = (data_t)lif_spikes * inv_steps;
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
// TOP FUNCTION
// ============================================================
void imu_snn(
    const data_t *input_seq,
    int *pred_out,
    data_t logits_out[N_CLASSES])
{
#pragma HLS INTERFACE m_axi port=input_seq offset=slave bundle=gmem depth=384
#pragma HLS INTERFACE s_axilite port=input_seq bundle=control
#pragma HLS INTERFACE s_axilite port=pred_out bundle=control
#pragma HLS INTERFACE s_axilite port=logits_out bundle=control
#pragma HLS INTERFACE s_axilite port=return bundle=control

    static data_t  seq[IN_CHANNELS][SEQ_LEN];
    static spike_t spikes_in[IN_SPIKE_CHANNELS][SEQ_LEN];
    static spike_t pool1[C1][P1_LEN];
    static spike_t pool2[C2][P2_LEN];
    static spike_t conv3[C3][P3_LEN];

#pragma HLS BIND_STORAGE variable=seq       type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=spikes_in type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=pool1     type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=pool2     type=ram_2p impl=bram
#pragma HLS BIND_STORAGE variable=conv3     type=ram_2p impl=bram

    for (int ic = 0; ic < IN_CHANNELS; ic++) {
        for (int t = 0; t < SEQ_LEN; t++) {
#pragma HLS PIPELINE II=1
            seq[ic][t] = input_seq[ic * SEQ_LEN + t];
        }
    }

    delta_encode(seq, spikes_in);
    conv1_lif_maxpool(spikes_in, pool1);
    conv2_lif_maxpool(pool1, pool2);
    conv3_lif(pool2, conv3);

    *pred_out = gap_fc_lif_logits_argmax(conv3, logits_out);
}