set moduleName gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set isPipelined_legacy 1
set pipeline_type loop_auto_rewind
set FunctionProtocol ap_ctrl_hs
set restart_counter_num 0
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 19
set C_modelName {gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict conv3 { MEM_WIDTH 1 MEM_SIZE 1024 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ spk_sum_load_out int 8 regular {pointer 1}  }
	{ spk_sum_1_load_out int 8 regular {pointer 1}  }
	{ spk_sum_2_load_out int 8 regular {pointer 1}  }
	{ spk_sum_3_load_out int 8 regular {pointer 1}  }
	{ spk_sum_4_load_out int 8 regular {pointer 1}  }
	{ spk_sum_5_load_out int 8 regular {pointer 1}  }
	{ spk_sum_6_load_out int 8 regular {pointer 1}  }
	{ spk_sum_7_load_out int 8 regular {pointer 1}  }
	{ spk_sum_8_load_out int 8 regular {pointer 1}  }
	{ spk_sum_9_load_out int 8 regular {pointer 1}  }
	{ spk_sum_10_load_out int 8 regular {pointer 1}  }
	{ spk_sum_11_load_out int 8 regular {pointer 1}  }
	{ spk_sum_12_load_out int 8 regular {pointer 1}  }
	{ spk_sum_13_load_out int 8 regular {pointer 1}  }
	{ spk_sum_14_load_out int 8 regular {pointer 1}  }
	{ spk_sum_15_load_out int 8 regular {pointer 1}  }
	{ spk_sum_16_load_out int 8 regular {pointer 1}  }
	{ spk_sum_17_load_out int 8 regular {pointer 1}  }
	{ spk_sum_18_load_out int 8 regular {pointer 1}  }
	{ spk_sum_19_load_out int 8 regular {pointer 1}  }
	{ spk_sum_20_load_out int 8 regular {pointer 1}  }
	{ spk_sum_21_load_out int 8 regular {pointer 1}  }
	{ spk_sum_22_load_out int 8 regular {pointer 1}  }
	{ spk_sum_23_load_out int 8 regular {pointer 1}  }
	{ spk_sum_24_load_out int 8 regular {pointer 1}  }
	{ spk_sum_25_load_out int 8 regular {pointer 1}  }
	{ spk_sum_26_load_out int 8 regular {pointer 1}  }
	{ spk_sum_27_load_out int 8 regular {pointer 1}  }
	{ spk_sum_28_load_out int 8 regular {pointer 1}  }
	{ spk_sum_29_load_out int 8 regular {pointer 1}  }
	{ spk_sum_30_load_out int 8 regular {pointer 1}  }
	{ spk_sum_31_load_out int 8 regular {pointer 1}  }
	{ spk_sum_32_load_out int 8 regular {pointer 1}  }
	{ spk_sum_33_load_out int 8 regular {pointer 1}  }
	{ spk_sum_34_load_out int 8 regular {pointer 1}  }
	{ spk_sum_35_load_out int 8 regular {pointer 1}  }
	{ spk_sum_36_load_out int 8 regular {pointer 1}  }
	{ spk_sum_37_load_out int 8 regular {pointer 1}  }
	{ spk_sum_38_load_out int 8 regular {pointer 1}  }
	{ spk_sum_39_load_out int 8 regular {pointer 1}  }
	{ spk_sum_40_load_out int 8 regular {pointer 1}  }
	{ spk_sum_41_load_out int 8 regular {pointer 1}  }
	{ spk_sum_42_load_out int 8 regular {pointer 1}  }
	{ spk_sum_43_load_out int 8 regular {pointer 1}  }
	{ spk_sum_44_load_out int 8 regular {pointer 1}  }
	{ spk_sum_45_load_out int 8 regular {pointer 1}  }
	{ spk_sum_46_load_out int 8 regular {pointer 1}  }
	{ spk_sum_47_load_out int 8 regular {pointer 1}  }
	{ spk_sum_48_load_out int 8 regular {pointer 1}  }
	{ spk_sum_49_load_out int 8 regular {pointer 1}  }
	{ spk_sum_50_load_out int 8 regular {pointer 1}  }
	{ spk_sum_51_load_out int 8 regular {pointer 1}  }
	{ spk_sum_52_load_out int 8 regular {pointer 1}  }
	{ spk_sum_53_load_out int 8 regular {pointer 1}  }
	{ spk_sum_54_load_out int 8 regular {pointer 1}  }
	{ spk_sum_55_load_out int 8 regular {pointer 1}  }
	{ spk_sum_56_load_out int 8 regular {pointer 1}  }
	{ spk_sum_57_load_out int 8 regular {pointer 1}  }
	{ spk_sum_58_load_out int 8 regular {pointer 1}  }
	{ spk_sum_59_load_out int 8 regular {pointer 1}  }
	{ spk_sum_60_load_out int 8 regular {pointer 1}  }
	{ spk_sum_61_load_out int 8 regular {pointer 1}  }
	{ spk_sum_62_load_out int 8 regular {pointer 1}  }
	{ spk_sum_63_load_out int 8 regular {pointer 1}  }
	{ conv3 int 1 regular {array 1024 { 1 3 } 1 1 } {global 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "spk_sum_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_1_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_2_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_3_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_4_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_5_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_6_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_7_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_8_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_9_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_10_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_11_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_12_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_13_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_14_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_15_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_16_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_17_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_18_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_19_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_20_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_21_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_22_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_23_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_24_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_25_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_26_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_27_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_28_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_29_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_30_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_31_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_32_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_33_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_34_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_35_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_36_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_37_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_38_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_39_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_40_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_41_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_42_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_43_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_44_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_45_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_46_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_47_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_48_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_49_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_50_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_51_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_52_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_53_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_54_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_55_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_56_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_57_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_58_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_59_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_60_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_61_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_62_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "spk_sum_63_load_out", "interface" : "wire", "bitwidth" : 8, "direction" : "WRITEONLY"} , 
 	{ "Name" : "conv3", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 137
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ spk_sum_load_out sc_out sc_lv 8 signal 0 } 
	{ spk_sum_load_out_ap_vld sc_out sc_logic 1 outvld 0 } 
	{ spk_sum_1_load_out sc_out sc_lv 8 signal 1 } 
	{ spk_sum_1_load_out_ap_vld sc_out sc_logic 1 outvld 1 } 
	{ spk_sum_2_load_out sc_out sc_lv 8 signal 2 } 
	{ spk_sum_2_load_out_ap_vld sc_out sc_logic 1 outvld 2 } 
	{ spk_sum_3_load_out sc_out sc_lv 8 signal 3 } 
	{ spk_sum_3_load_out_ap_vld sc_out sc_logic 1 outvld 3 } 
	{ spk_sum_4_load_out sc_out sc_lv 8 signal 4 } 
	{ spk_sum_4_load_out_ap_vld sc_out sc_logic 1 outvld 4 } 
	{ spk_sum_5_load_out sc_out sc_lv 8 signal 5 } 
	{ spk_sum_5_load_out_ap_vld sc_out sc_logic 1 outvld 5 } 
	{ spk_sum_6_load_out sc_out sc_lv 8 signal 6 } 
	{ spk_sum_6_load_out_ap_vld sc_out sc_logic 1 outvld 6 } 
	{ spk_sum_7_load_out sc_out sc_lv 8 signal 7 } 
	{ spk_sum_7_load_out_ap_vld sc_out sc_logic 1 outvld 7 } 
	{ spk_sum_8_load_out sc_out sc_lv 8 signal 8 } 
	{ spk_sum_8_load_out_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ spk_sum_9_load_out sc_out sc_lv 8 signal 9 } 
	{ spk_sum_9_load_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ spk_sum_10_load_out sc_out sc_lv 8 signal 10 } 
	{ spk_sum_10_load_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ spk_sum_11_load_out sc_out sc_lv 8 signal 11 } 
	{ spk_sum_11_load_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ spk_sum_12_load_out sc_out sc_lv 8 signal 12 } 
	{ spk_sum_12_load_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ spk_sum_13_load_out sc_out sc_lv 8 signal 13 } 
	{ spk_sum_13_load_out_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ spk_sum_14_load_out sc_out sc_lv 8 signal 14 } 
	{ spk_sum_14_load_out_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ spk_sum_15_load_out sc_out sc_lv 8 signal 15 } 
	{ spk_sum_15_load_out_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ spk_sum_16_load_out sc_out sc_lv 8 signal 16 } 
	{ spk_sum_16_load_out_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ spk_sum_17_load_out sc_out sc_lv 8 signal 17 } 
	{ spk_sum_17_load_out_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ spk_sum_18_load_out sc_out sc_lv 8 signal 18 } 
	{ spk_sum_18_load_out_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ spk_sum_19_load_out sc_out sc_lv 8 signal 19 } 
	{ spk_sum_19_load_out_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ spk_sum_20_load_out sc_out sc_lv 8 signal 20 } 
	{ spk_sum_20_load_out_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ spk_sum_21_load_out sc_out sc_lv 8 signal 21 } 
	{ spk_sum_21_load_out_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ spk_sum_22_load_out sc_out sc_lv 8 signal 22 } 
	{ spk_sum_22_load_out_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ spk_sum_23_load_out sc_out sc_lv 8 signal 23 } 
	{ spk_sum_23_load_out_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ spk_sum_24_load_out sc_out sc_lv 8 signal 24 } 
	{ spk_sum_24_load_out_ap_vld sc_out sc_logic 1 outvld 24 } 
	{ spk_sum_25_load_out sc_out sc_lv 8 signal 25 } 
	{ spk_sum_25_load_out_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ spk_sum_26_load_out sc_out sc_lv 8 signal 26 } 
	{ spk_sum_26_load_out_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ spk_sum_27_load_out sc_out sc_lv 8 signal 27 } 
	{ spk_sum_27_load_out_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ spk_sum_28_load_out sc_out sc_lv 8 signal 28 } 
	{ spk_sum_28_load_out_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ spk_sum_29_load_out sc_out sc_lv 8 signal 29 } 
	{ spk_sum_29_load_out_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ spk_sum_30_load_out sc_out sc_lv 8 signal 30 } 
	{ spk_sum_30_load_out_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ spk_sum_31_load_out sc_out sc_lv 8 signal 31 } 
	{ spk_sum_31_load_out_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ spk_sum_32_load_out sc_out sc_lv 8 signal 32 } 
	{ spk_sum_32_load_out_ap_vld sc_out sc_logic 1 outvld 32 } 
	{ spk_sum_33_load_out sc_out sc_lv 8 signal 33 } 
	{ spk_sum_33_load_out_ap_vld sc_out sc_logic 1 outvld 33 } 
	{ spk_sum_34_load_out sc_out sc_lv 8 signal 34 } 
	{ spk_sum_34_load_out_ap_vld sc_out sc_logic 1 outvld 34 } 
	{ spk_sum_35_load_out sc_out sc_lv 8 signal 35 } 
	{ spk_sum_35_load_out_ap_vld sc_out sc_logic 1 outvld 35 } 
	{ spk_sum_36_load_out sc_out sc_lv 8 signal 36 } 
	{ spk_sum_36_load_out_ap_vld sc_out sc_logic 1 outvld 36 } 
	{ spk_sum_37_load_out sc_out sc_lv 8 signal 37 } 
	{ spk_sum_37_load_out_ap_vld sc_out sc_logic 1 outvld 37 } 
	{ spk_sum_38_load_out sc_out sc_lv 8 signal 38 } 
	{ spk_sum_38_load_out_ap_vld sc_out sc_logic 1 outvld 38 } 
	{ spk_sum_39_load_out sc_out sc_lv 8 signal 39 } 
	{ spk_sum_39_load_out_ap_vld sc_out sc_logic 1 outvld 39 } 
	{ spk_sum_40_load_out sc_out sc_lv 8 signal 40 } 
	{ spk_sum_40_load_out_ap_vld sc_out sc_logic 1 outvld 40 } 
	{ spk_sum_41_load_out sc_out sc_lv 8 signal 41 } 
	{ spk_sum_41_load_out_ap_vld sc_out sc_logic 1 outvld 41 } 
	{ spk_sum_42_load_out sc_out sc_lv 8 signal 42 } 
	{ spk_sum_42_load_out_ap_vld sc_out sc_logic 1 outvld 42 } 
	{ spk_sum_43_load_out sc_out sc_lv 8 signal 43 } 
	{ spk_sum_43_load_out_ap_vld sc_out sc_logic 1 outvld 43 } 
	{ spk_sum_44_load_out sc_out sc_lv 8 signal 44 } 
	{ spk_sum_44_load_out_ap_vld sc_out sc_logic 1 outvld 44 } 
	{ spk_sum_45_load_out sc_out sc_lv 8 signal 45 } 
	{ spk_sum_45_load_out_ap_vld sc_out sc_logic 1 outvld 45 } 
	{ spk_sum_46_load_out sc_out sc_lv 8 signal 46 } 
	{ spk_sum_46_load_out_ap_vld sc_out sc_logic 1 outvld 46 } 
	{ spk_sum_47_load_out sc_out sc_lv 8 signal 47 } 
	{ spk_sum_47_load_out_ap_vld sc_out sc_logic 1 outvld 47 } 
	{ spk_sum_48_load_out sc_out sc_lv 8 signal 48 } 
	{ spk_sum_48_load_out_ap_vld sc_out sc_logic 1 outvld 48 } 
	{ spk_sum_49_load_out sc_out sc_lv 8 signal 49 } 
	{ spk_sum_49_load_out_ap_vld sc_out sc_logic 1 outvld 49 } 
	{ spk_sum_50_load_out sc_out sc_lv 8 signal 50 } 
	{ spk_sum_50_load_out_ap_vld sc_out sc_logic 1 outvld 50 } 
	{ spk_sum_51_load_out sc_out sc_lv 8 signal 51 } 
	{ spk_sum_51_load_out_ap_vld sc_out sc_logic 1 outvld 51 } 
	{ spk_sum_52_load_out sc_out sc_lv 8 signal 52 } 
	{ spk_sum_52_load_out_ap_vld sc_out sc_logic 1 outvld 52 } 
	{ spk_sum_53_load_out sc_out sc_lv 8 signal 53 } 
	{ spk_sum_53_load_out_ap_vld sc_out sc_logic 1 outvld 53 } 
	{ spk_sum_54_load_out sc_out sc_lv 8 signal 54 } 
	{ spk_sum_54_load_out_ap_vld sc_out sc_logic 1 outvld 54 } 
	{ spk_sum_55_load_out sc_out sc_lv 8 signal 55 } 
	{ spk_sum_55_load_out_ap_vld sc_out sc_logic 1 outvld 55 } 
	{ spk_sum_56_load_out sc_out sc_lv 8 signal 56 } 
	{ spk_sum_56_load_out_ap_vld sc_out sc_logic 1 outvld 56 } 
	{ spk_sum_57_load_out sc_out sc_lv 8 signal 57 } 
	{ spk_sum_57_load_out_ap_vld sc_out sc_logic 1 outvld 57 } 
	{ spk_sum_58_load_out sc_out sc_lv 8 signal 58 } 
	{ spk_sum_58_load_out_ap_vld sc_out sc_logic 1 outvld 58 } 
	{ spk_sum_59_load_out sc_out sc_lv 8 signal 59 } 
	{ spk_sum_59_load_out_ap_vld sc_out sc_logic 1 outvld 59 } 
	{ spk_sum_60_load_out sc_out sc_lv 8 signal 60 } 
	{ spk_sum_60_load_out_ap_vld sc_out sc_logic 1 outvld 60 } 
	{ spk_sum_61_load_out sc_out sc_lv 8 signal 61 } 
	{ spk_sum_61_load_out_ap_vld sc_out sc_logic 1 outvld 61 } 
	{ spk_sum_62_load_out sc_out sc_lv 8 signal 62 } 
	{ spk_sum_62_load_out_ap_vld sc_out sc_logic 1 outvld 62 } 
	{ spk_sum_63_load_out sc_out sc_lv 8 signal 63 } 
	{ spk_sum_63_load_out_ap_vld sc_out sc_logic 1 outvld 63 } 
	{ conv3_address0 sc_out sc_lv 10 signal 64 } 
	{ conv3_ce0 sc_out sc_logic 1 signal 64 } 
	{ conv3_q0 sc_in sc_lv 1 signal 64 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "spk_sum_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_1_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_1_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_1_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_1_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_2_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_2_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_2_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_2_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_3_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_3_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_3_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_3_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_4_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_4_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_4_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_4_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_5_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_5_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_5_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_5_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_6_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_6_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_6_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_6_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_7_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_7_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_7_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_7_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_8_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_8_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_8_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_8_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_9_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_9_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_9_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_9_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_10_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_10_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_10_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_10_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_11_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_11_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_11_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_11_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_12_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_12_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_12_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_12_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_13_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_13_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_13_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_13_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_14_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_14_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_14_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_14_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_15_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_15_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_15_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_15_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_16_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_16_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_16_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_16_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_17_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_17_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_17_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_17_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_18_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_18_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_18_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_18_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_19_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_19_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_19_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_19_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_20_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_20_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_20_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_20_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_21_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_21_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_21_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_21_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_22_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_22_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_22_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_22_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_23_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_23_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_23_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_23_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_24_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_24_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_24_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_24_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_25_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_25_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_25_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_25_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_26_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_26_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_26_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_26_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_27_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_27_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_27_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_27_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_28_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_28_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_28_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_28_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_29_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_29_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_29_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_29_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_30_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_30_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_30_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_30_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_31_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_31_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_31_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_31_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_32_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_32_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_32_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_32_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_33_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_33_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_33_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_33_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_34_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_34_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_34_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_34_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_35_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_35_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_35_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_35_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_36_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_36_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_36_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_36_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_37_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_37_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_37_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_37_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_38_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_38_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_38_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_38_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_39_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_39_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_39_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_39_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_40_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_40_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_40_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_40_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_41_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_41_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_41_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_41_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_42_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_42_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_42_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_42_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_43_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_43_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_43_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_43_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_44_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_44_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_44_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_44_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_45_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_45_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_45_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_45_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_46_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_46_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_46_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_46_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_47_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_47_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_47_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_47_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_48_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_48_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_48_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_48_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_49_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_49_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_49_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_49_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_50_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_50_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_50_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_50_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_51_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_51_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_51_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_51_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_52_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_52_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_52_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_52_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_53_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_53_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_53_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_53_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_54_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_54_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_54_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_54_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_55_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_55_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_55_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_55_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_56_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_56_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_56_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_56_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_57_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_57_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_57_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_57_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_58_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_58_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_58_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_58_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_59_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_59_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_59_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_59_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_60_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_60_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_60_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_60_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_61_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_61_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_61_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_61_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_62_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_62_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_62_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_62_load_out", "role": "ap_vld" }} , 
 	{ "name": "spk_sum_63_load_out", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "spk_sum_63_load_out", "role": "default" }} , 
 	{ "name": "spk_sum_63_load_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "spk_sum_63_load_out", "role": "ap_vld" }} , 
 	{ "name": "conv3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "conv3", "role": "address0" }} , 
 	{ "name": "conv3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "ce0" }} , 
 	{ "name": "conv3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "q0" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3 {
		spk_sum_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_1_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_2_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_3_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_4_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_5_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_6_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_7_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_8_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_9_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_10_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_11_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_12_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_13_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_14_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_15_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_16_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_17_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_18_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_19_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_20_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_21_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_22_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_23_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_24_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_25_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_26_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_27_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_28_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_29_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_30_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_31_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_32_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_33_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_34_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_35_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_36_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_37_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_38_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_39_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_40_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_41_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_42_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_43_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_44_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_45_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_46_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_47_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_48_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_49_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_50_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_51_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_52_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_53_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_54_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_55_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_56_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_57_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_58_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_59_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_60_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_61_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_62_load_out {Type O LastRead -1 FirstWrite 3}
		spk_sum_63_load_out {Type O LastRead -1 FirstWrite 3}
		conv3 {Type I LastRead 2 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "1029", "Max" : "1029"}
	, {"Name" : "Interval", "Min" : "1025", "Max" : "1025"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	spk_sum_load_out { ap_vld {  { spk_sum_load_out out_data 1 8 }  { spk_sum_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_1_load_out { ap_vld {  { spk_sum_1_load_out out_data 1 8 }  { spk_sum_1_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_2_load_out { ap_vld {  { spk_sum_2_load_out out_data 1 8 }  { spk_sum_2_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_3_load_out { ap_vld {  { spk_sum_3_load_out out_data 1 8 }  { spk_sum_3_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_4_load_out { ap_vld {  { spk_sum_4_load_out out_data 1 8 }  { spk_sum_4_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_5_load_out { ap_vld {  { spk_sum_5_load_out out_data 1 8 }  { spk_sum_5_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_6_load_out { ap_vld {  { spk_sum_6_load_out out_data 1 8 }  { spk_sum_6_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_7_load_out { ap_vld {  { spk_sum_7_load_out out_data 1 8 }  { spk_sum_7_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_8_load_out { ap_vld {  { spk_sum_8_load_out out_data 1 8 }  { spk_sum_8_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_9_load_out { ap_vld {  { spk_sum_9_load_out out_data 1 8 }  { spk_sum_9_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_10_load_out { ap_vld {  { spk_sum_10_load_out out_data 1 8 }  { spk_sum_10_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_11_load_out { ap_vld {  { spk_sum_11_load_out out_data 1 8 }  { spk_sum_11_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_12_load_out { ap_vld {  { spk_sum_12_load_out out_data 1 8 }  { spk_sum_12_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_13_load_out { ap_vld {  { spk_sum_13_load_out out_data 1 8 }  { spk_sum_13_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_14_load_out { ap_vld {  { spk_sum_14_load_out out_data 1 8 }  { spk_sum_14_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_15_load_out { ap_vld {  { spk_sum_15_load_out out_data 1 8 }  { spk_sum_15_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_16_load_out { ap_vld {  { spk_sum_16_load_out out_data 1 8 }  { spk_sum_16_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_17_load_out { ap_vld {  { spk_sum_17_load_out out_data 1 8 }  { spk_sum_17_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_18_load_out { ap_vld {  { spk_sum_18_load_out out_data 1 8 }  { spk_sum_18_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_19_load_out { ap_vld {  { spk_sum_19_load_out out_data 1 8 }  { spk_sum_19_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_20_load_out { ap_vld {  { spk_sum_20_load_out out_data 1 8 }  { spk_sum_20_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_21_load_out { ap_vld {  { spk_sum_21_load_out out_data 1 8 }  { spk_sum_21_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_22_load_out { ap_vld {  { spk_sum_22_load_out out_data 1 8 }  { spk_sum_22_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_23_load_out { ap_vld {  { spk_sum_23_load_out out_data 1 8 }  { spk_sum_23_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_24_load_out { ap_vld {  { spk_sum_24_load_out out_data 1 8 }  { spk_sum_24_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_25_load_out { ap_vld {  { spk_sum_25_load_out out_data 1 8 }  { spk_sum_25_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_26_load_out { ap_vld {  { spk_sum_26_load_out out_data 1 8 }  { spk_sum_26_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_27_load_out { ap_vld {  { spk_sum_27_load_out out_data 1 8 }  { spk_sum_27_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_28_load_out { ap_vld {  { spk_sum_28_load_out out_data 1 8 }  { spk_sum_28_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_29_load_out { ap_vld {  { spk_sum_29_load_out out_data 1 8 }  { spk_sum_29_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_30_load_out { ap_vld {  { spk_sum_30_load_out out_data 1 8 }  { spk_sum_30_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_31_load_out { ap_vld {  { spk_sum_31_load_out out_data 1 8 }  { spk_sum_31_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_32_load_out { ap_vld {  { spk_sum_32_load_out out_data 1 8 }  { spk_sum_32_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_33_load_out { ap_vld {  { spk_sum_33_load_out out_data 1 8 }  { spk_sum_33_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_34_load_out { ap_vld {  { spk_sum_34_load_out out_data 1 8 }  { spk_sum_34_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_35_load_out { ap_vld {  { spk_sum_35_load_out out_data 1 8 }  { spk_sum_35_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_36_load_out { ap_vld {  { spk_sum_36_load_out out_data 1 8 }  { spk_sum_36_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_37_load_out { ap_vld {  { spk_sum_37_load_out out_data 1 8 }  { spk_sum_37_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_38_load_out { ap_vld {  { spk_sum_38_load_out out_data 1 8 }  { spk_sum_38_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_39_load_out { ap_vld {  { spk_sum_39_load_out out_data 1 8 }  { spk_sum_39_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_40_load_out { ap_vld {  { spk_sum_40_load_out out_data 1 8 }  { spk_sum_40_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_41_load_out { ap_vld {  { spk_sum_41_load_out out_data 1 8 }  { spk_sum_41_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_42_load_out { ap_vld {  { spk_sum_42_load_out out_data 1 8 }  { spk_sum_42_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_43_load_out { ap_vld {  { spk_sum_43_load_out out_data 1 8 }  { spk_sum_43_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_44_load_out { ap_vld {  { spk_sum_44_load_out out_data 1 8 }  { spk_sum_44_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_45_load_out { ap_vld {  { spk_sum_45_load_out out_data 1 8 }  { spk_sum_45_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_46_load_out { ap_vld {  { spk_sum_46_load_out out_data 1 8 }  { spk_sum_46_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_47_load_out { ap_vld {  { spk_sum_47_load_out out_data 1 8 }  { spk_sum_47_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_48_load_out { ap_vld {  { spk_sum_48_load_out out_data 1 8 }  { spk_sum_48_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_49_load_out { ap_vld {  { spk_sum_49_load_out out_data 1 8 }  { spk_sum_49_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_50_load_out { ap_vld {  { spk_sum_50_load_out out_data 1 8 }  { spk_sum_50_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_51_load_out { ap_vld {  { spk_sum_51_load_out out_data 1 8 }  { spk_sum_51_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_52_load_out { ap_vld {  { spk_sum_52_load_out out_data 1 8 }  { spk_sum_52_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_53_load_out { ap_vld {  { spk_sum_53_load_out out_data 1 8 }  { spk_sum_53_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_54_load_out { ap_vld {  { spk_sum_54_load_out out_data 1 8 }  { spk_sum_54_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_55_load_out { ap_vld {  { spk_sum_55_load_out out_data 1 8 }  { spk_sum_55_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_56_load_out { ap_vld {  { spk_sum_56_load_out out_data 1 8 }  { spk_sum_56_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_57_load_out { ap_vld {  { spk_sum_57_load_out out_data 1 8 }  { spk_sum_57_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_58_load_out { ap_vld {  { spk_sum_58_load_out out_data 1 8 }  { spk_sum_58_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_59_load_out { ap_vld {  { spk_sum_59_load_out out_data 1 8 }  { spk_sum_59_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_60_load_out { ap_vld {  { spk_sum_60_load_out out_data 1 8 }  { spk_sum_60_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_61_load_out { ap_vld {  { spk_sum_61_load_out out_data 1 8 }  { spk_sum_61_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_62_load_out { ap_vld {  { spk_sum_62_load_out out_data 1 8 }  { spk_sum_62_load_out_ap_vld out_vld 1 1 } } }
	spk_sum_63_load_out { ap_vld {  { spk_sum_63_load_out out_data 1 8 }  { spk_sum_63_load_out_ap_vld out_vld 1 1 } } }
	conv3 { ap_memory {  { conv3_address0 mem_address 1 10 }  { conv3_ce0 mem_ce 1 1 }  { conv3_q0 mem_dout 0 1 } } }
}
