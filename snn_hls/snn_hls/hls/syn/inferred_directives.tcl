# Inferred from syn.compile.pipeline_loops=64
set_directive_pipeline gap_fc_lif_logits_argmax/VITIS_LOOP_249_10
# Inferred from performance & pipeline pragmas/directives
set_directive_loop_flatten delta_encode/VITIS_LOOP_16_1 -off
set_directive_array_partition imu_snn/imu_snn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::spikes_in -dim=1 -type=cyclic -factor=2 imu_snn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::spikes_in
set_directive_loop_flatten conv1_lif_maxpool/VITIS_LOOP_59_3 -off
set_directive_loop_flatten conv2_lif_maxpool/VITIS_LOOP_104_3 -off
set_directive_array_partition imu_snn/imu_snn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool1 -dim=2 -type=cyclic -factor=3 imu_snn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool1
set_directive_loop_flatten conv3_lif/VITIS_LOOP_145_2 -off
set_directive_array_partition imu_snn/imu_snn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool2 -dim=2 -type=cyclic -factor=3 imu_snn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool2
set_directive_loop_flatten gap_fc_lif_logits_argmax/VITIS_LOOP_192_3
set_directive_loop_flatten imu_snn/VITIS_LOOP_286_2
