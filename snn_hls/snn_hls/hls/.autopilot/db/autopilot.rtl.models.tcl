set SynModuleInfo {
  {SRCNAME imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2 MODELNAME imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2 RTLNAME imu_snn_imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2
    SUBMODULES {
      {MODELNAME imu_snn_flow_control_loop_pipe_sequential_init RTLNAME imu_snn_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME imu_snn_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME delta_encode_Pipeline_VITIS_LOOP_21_2 MODELNAME delta_encode_Pipeline_VITIS_LOOP_21_2 RTLNAME imu_snn_delta_encode_Pipeline_VITIS_LOOP_21_2
    SUBMODULES {
      {MODELNAME imu_snn_urem_7ns_4ns_3_11_1 RTLNAME imu_snn_urem_7ns_4ns_3_11_1 BINDTYPE op TYPE urem IMPL auto LATENCY 10 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_mul_6ns_8ns_13_1_1 RTLNAME imu_snn_mul_6ns_8ns_13_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME delta_encode MODELNAME delta_encode RTLNAME imu_snn_delta_encode}
  {SRCNAME conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4 MODELNAME conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4 RTLNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4
    SUBMODULES {
      {MODELNAME imu_snn_mul_3ns_5ns_7_1_1 RTLNAME imu_snn_mul_3ns_5ns_7_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_sparsemux_11_3_1_1_1 RTLNAME imu_snn_sparsemux_11_3_1_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_0_ROM_AUTO_1R RTLNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_1_ROM_AUTO_1R RTLNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_2_ROM_AUTO_1R RTLNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_3_ROM_AUTO_1R RTLNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_3_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_4_ROM_AUTO_1R RTLNAME imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_4_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv1_lif_maxpool MODELNAME conv1_lif_maxpool RTLNAME imu_snn_conv1_lif_maxpool
    SUBMODULES {
      {MODELNAME imu_snn_mul_64ns_66ns_129_5_1 RTLNAME imu_snn_mul_64ns_66ns_129_5_1 BINDTYPE op TYPE mul IMPL auto LATENCY 4 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_urem_6ns_4ns_3_10_seq_1 RTLNAME imu_snn_urem_6ns_4ns_3_10_seq_1 BINDTYPE op TYPE urem IMPL auto_seq LATENCY 9 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_mul_5ns_7ns_11_1_1 RTLNAME imu_snn_mul_5ns_7ns_11_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_mul_7ns_9ns_15_1_1 RTLNAME imu_snn_mul_7ns_9ns_15_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_mac_muladd_24s_12ns_36s_36_4_1 RTLNAME imu_snn_mac_muladd_24s_12ns_36s_36_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_snn_conv1_lif_maxpool_weights_CONV1_B_ROM_AUTO_1R RTLNAME imu_snn_conv1_lif_maxpool_weights_CONV1_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4 MODELNAME conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4 RTLNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4
    SUBMODULES {
      {MODELNAME imu_snn_sparsemux_7_2_1_1_1 RTLNAME imu_snn_sparsemux_7_2_1_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R RTLNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R RTLNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R RTLNAME imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv2_lif_maxpool MODELNAME conv2_lif_maxpool RTLNAME imu_snn_conv2_lif_maxpool
    SUBMODULES {
      {MODELNAME imu_snn_urem_5ns_3ns_2_9_seq_1 RTLNAME imu_snn_urem_5ns_3ns_2_9_seq_1 BINDTYPE op TYPE urem IMPL auto_seq LATENCY 8 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_mul_4ns_6ns_9_1_1 RTLNAME imu_snn_mul_4ns_6ns_9_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv2_lif_maxpool_weights_CONV2_B_ROM_AUTO_1R RTLNAME imu_snn_conv2_lif_maxpool_weights_CONV2_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv3_lif_Pipeline_VITIS_LOOP_148_3 MODELNAME conv3_lif_Pipeline_VITIS_LOOP_148_3 RTLNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3
    SUBMODULES {
      {MODELNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_0_ROM_AUTO_1R RTLNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_0_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_1_ROM_AUTO_1R RTLNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_1_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_2_ROM_AUTO_1R RTLNAME imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_2_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME conv3_lif MODELNAME conv3_lif RTLNAME imu_snn_conv3_lif
    SUBMODULES {
      {MODELNAME imu_snn_conv3_lif_weights_CONV3_B_ROM_AUTO_1R RTLNAME imu_snn_conv3_lif_weights_CONV3_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3 MODELNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3 RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3
    SUBMODULES {
      {MODELNAME imu_snn_sparsemux_129_6_8_1_1 RTLNAME imu_snn_sparsemux_129_6_8_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4 MODELNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4 RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4}
  {SRCNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6 MODELNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6 RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6
    SUBMODULES {
      {MODELNAME imu_snn_sparsemux_129_6_16_1_1 RTLNAME imu_snn_sparsemux_129_6_16_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME imu_snn_mac_muladd_16s_9s_28s_28_4_1 RTLNAME imu_snn_mac_muladd_16s_9s_28s_28_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6_weights_FC1_W_ROM_AUTO_1R RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6_weights_FC1_W_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7 MODELNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7 RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7
    SUBMODULES {
      {MODELNAME imu_snn_mac_muladd_24s_12ns_36s_36_2_1 RTLNAME imu_snn_mac_muladd_24s_12ns_36s_36_2_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 1}
    }
  }
  {SRCNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9 MODELNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9 RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9
    SUBMODULES {
      {MODELNAME imu_snn_sparsemux_65_5_16_1_1 RTLNAME imu_snn_sparsemux_65_5_16_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
      {MODELNAME imu_snn_mac_muladd_16s_10s_28s_28_4_1 RTLNAME imu_snn_mac_muladd_16s_10s_28s_28_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
      {MODELNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9_weights_FC2_W_ROM_AUTO_1R RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9_weights_FC2_W_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10 MODELNAME gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10 RTLNAME imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10
    SUBMODULES {
      {MODELNAME imu_snn_sparsemux_9_3_20_1_1 RTLNAME imu_snn_sparsemux_9_3_20_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME gap_fc_lif_logits_argmax MODELNAME gap_fc_lif_logits_argmax RTLNAME imu_snn_gap_fc_lif_logits_argmax
    SUBMODULES {
      {MODELNAME imu_snn_gap_fc_lif_logits_argmax_weights_FC1_B_ROM_AUTO_1R RTLNAME imu_snn_gap_fc_lif_logits_argmax_weights_FC1_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_gap_fc_lif_logits_argmax_weights_FC2_B_ROM_AUTO_1R RTLNAME imu_snn_gap_fc_lif_logits_argmax_weights_FC2_B_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME imu_snn MODELNAME imu_snn RTLNAME imu_snn IS_TOP 1
    SUBMODULES {
      {MODELNAME imu_snn_seq_RAM_2P_BRAM_1R1W RTLNAME imu_snn_seq_RAM_2P_BRAM_1R1W BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_bkb RTLNAME imu_snn_imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_bkb BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_RAM_2P_BRAM_1lbW RTLNAME imu_snn_imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_RAM_2P_BRAM_1lbW BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_RAM_2P_BRAM_1ocq RTLNAME imu_snn_imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_RAM_2P_BRAM_1ocq BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_conv3_RAM_2P_BRAM_1R1W RTLNAME imu_snn_conv3_RAM_2P_BRAM_1R1W BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME imu_snn_gmem_m_axi RTLNAME imu_snn_gmem_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME imu_snn_control_s_axi RTLNAME imu_snn_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
