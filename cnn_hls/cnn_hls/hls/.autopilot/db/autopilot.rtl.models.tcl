set SynModuleInfo {
  {SRCNAME imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2 MODELNAME imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2 RTLNAME imu_cnn_imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2
    SUBMODULES {
      {MODELNAME imu_cnn_mul_7ns_9ns_15_1_1 RTLNAME imu_cnn_mul_7ns_9ns_15_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_urem_7ns_4ns_3_11_1 RTLNAME imu_cnn_urem_7ns_4ns_3_11_1 BINDTYPE op TYPE urem IMPL auto LATENCY 10 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_mac_muladd_4ns_3ns_5ns_7_4_1 RTLNAME imu_cnn_mac_muladd_4ns_3ns_5ns_7_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_cnn_flow_control_loop_pipe_sequential_init RTLNAME imu_cnn_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME imu_cnn_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME conv1_relu_maxpool MODELNAME conv1_relu_maxpool RTLNAME imu_cnn_conv1_relu_maxpool
    SUBMODULES {
      {MODELNAME imu_cnn_mul_64ns_66ns_129_5_1 RTLNAME imu_cnn_mul_64ns_66ns_129_5_1 BINDTYPE op TYPE mul IMPL auto LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_urem_6ns_3ns_2_10_1 RTLNAME imu_cnn_urem_6ns_3ns_2_10_1 BINDTYPE op TYPE urem IMPL auto LATENCY 9 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_urem_6ns_4ns_3_10_1 RTLNAME imu_cnn_urem_6ns_4ns_3_10_1 BINDTYPE op TYPE urem IMPL auto LATENCY 9 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_mul_3ns_5ns_7_1_1 RTLNAME imu_cnn_mul_3ns_5ns_7_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_mul_6ns_8ns_13_1_1 RTLNAME imu_cnn_mul_6ns_8ns_13_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_sparsemux_11_3_16_1_1 RTLNAME imu_cnn_sparsemux_11_3_16_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME imu_cnn_mul_5ns_5ns_8_1_1 RTLNAME imu_cnn_mul_5ns_5ns_8_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_mac_muladd_16s_8s_28s_28_4_1 RTLNAME imu_cnn_mac_muladd_16s_8s_28s_28_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_cnn_mac_muladd_16s_9s_28s_28_4_1 RTLNAME imu_cnn_mac_muladd_16s_9s_28s_28_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_0_ROM_AUTO_1R RTLNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_1_ROM_AUTO_1R RTLNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_2_ROM_AUTO_1R RTLNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_3_ROM_AUTO_1R RTLNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_3_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_4_ROM_AUTO_1R RTLNAME imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_4_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv1_relu_maxpool_weights_CONV1_B_ROM_AUTO_1R RTLNAME imu_cnn_conv1_relu_maxpool_weights_CONV1_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv2_relu_maxpool MODELNAME conv2_relu_maxpool RTLNAME imu_cnn_conv2_relu_maxpool
    SUBMODULES {
      {MODELNAME imu_cnn_urem_5ns_3ns_2_9_1 RTLNAME imu_cnn_urem_5ns_3ns_2_9_1 BINDTYPE op TYPE urem IMPL auto LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_mul_5ns_7ns_11_1_1 RTLNAME imu_cnn_mul_5ns_7ns_11_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_sparsemux_7_2_15_1_1 RTLNAME imu_cnn_sparsemux_7_2_15_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME imu_cnn_mac_muladd_15ns_9s_28s_28_4_1 RTLNAME imu_cnn_mac_muladd_15ns_9s_28s_28_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R RTLNAME imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R RTLNAME imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R RTLNAME imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv2_relu_maxpool_weights_CONV2_B_ROM_AUTO_1R RTLNAME imu_cnn_conv2_relu_maxpool_weights_CONV2_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv3_relu MODELNAME conv3_relu RTLNAME imu_cnn_conv3_relu
    SUBMODULES {
      {MODELNAME imu_cnn_conv3_relu_weights_CONV3_B_ROM_AUTO_1R RTLNAME imu_cnn_conv3_relu_weights_CONV3_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_0_ROM_AUTO_1R RTLNAME imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_1_ROM_AUTO_1R RTLNAME imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_2_ROM_AUTO_1R RTLNAME imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3 MODELNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3 RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3
    SUBMODULES {
      {MODELNAME imu_cnn_sparsemux_129_6_24_1_1 RTLNAME imu_cnn_sparsemux_129_6_24_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4 MODELNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4 RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4}
  {SRCNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6 MODELNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6 RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6
    SUBMODULES {
      {MODELNAME imu_cnn_mac_muladd_24s_8s_32s_32_4_1 RTLNAME imu_cnn_mac_muladd_24s_8s_32s_32_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Bbkb RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Bbkb BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Wcud RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Wcud BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8 MODELNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8 RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8
    SUBMODULES {
      {MODELNAME imu_cnn_sparsemux_65_5_16_1_1 RTLNAME imu_cnn_sparsemux_65_5_16_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8_weights_FC2_W_ROM_AUTO_1R RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8_weights_FC2_W_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9 MODELNAME gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9 RTLNAME imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9
    SUBMODULES {
      {MODELNAME imu_cnn_sparsemux_9_3_20_1_1 RTLNAME imu_cnn_sparsemux_9_3_20_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME gap_fc_logits_argmax MODELNAME gap_fc_logits_argmax RTLNAME imu_cnn_gap_fc_logits_argmax
    SUBMODULES {
      {MODELNAME imu_cnn_gap_fc_logits_argmax_weights_FC2_B_ROM_AUTO_1R RTLNAME imu_cnn_gap_fc_logits_argmax_weights_FC2_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME imu_cnn MODELNAME imu_cnn RTLNAME imu_cnn IS_TOP 1
    SUBMODULES {
      {MODELNAME imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_RAM_2P_BRAM_1R1W RTLNAME imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_RAM_2P_BRAM_1R1W BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_RAM_2P_BRAMhbi RTLNAME imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_RAM_2P_BRAMhbi BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_RAM_2P_BRAMkbM RTLNAME imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_RAM_2P_BRAMkbM BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_conv3_RAM_2P_BRAM_1R1W RTLNAME imu_cnn_conv3_RAM_2P_BRAM_1R1W BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_cnn_gmem_m_axi RTLNAME imu_cnn_gmem_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME imu_cnn_control_s_axi RTLNAME imu_cnn_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
