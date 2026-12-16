# Inferred from syn.array_partition.complete_threshold=4
set_directive_array_partition imu_cnn/weights::FC2_B -dim=1 -type=complete weights::FC2_B
# Inferred from syn.compile.pipeline_loops=64
set_directive_pipeline gap_fc_logits_argmax/VITIS_LOOP_182_9
# Inferred from performance & pipeline pragmas/directives
set_directive_array_partition imu_cnn/imu_cnn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::seq -dim=2 -type=cyclic -factor=5 imu_cnn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::seq
set_directive_loop_flatten conv1_relu_maxpool/VITIS_LOOP_35_4
set_directive_array_partition imu_cnn/imu_cnn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool1 -dim=2 -type=cyclic -factor=3 imu_cnn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool1
set_directive_loop_flatten conv2_relu_maxpool/VITIS_LOOP_73_4
set_directive_array_partition imu_cnn/imu_cnn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool2 -dim=2 -type=cyclic -factor=3 imu_cnn(ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0> const*, int*, ap_fixed<16, 8, (ap_q_mode)5, (ap_o_mode)3, 0>*)::pool2
set_directive_loop_flatten conv3_relu/VITIS_LOOP_106_3
set_directive_loop_flatten gap_fc_logits_argmax/VITIS_LOOP_140_3
set_directive_loop_flatten gap_fc_logits_argmax/VITIS_LOOP_158_6
set_directive_loop_flatten imu_cnn/VITIS_LOOP_217_2
