set moduleName gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3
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
set cdfgNum 13
set C_modelName {gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict conv3 { MEM_WIDTH 15 MEM_SIZE 2048 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ gap int 24 regular {pointer 2}  }
	{ gap_1 int 24 regular {pointer 2}  }
	{ gap_2 int 24 regular {pointer 2}  }
	{ gap_3 int 24 regular {pointer 2}  }
	{ gap_4 int 24 regular {pointer 2}  }
	{ gap_5 int 24 regular {pointer 2}  }
	{ gap_6 int 24 regular {pointer 2}  }
	{ gap_7 int 24 regular {pointer 2}  }
	{ gap_8 int 24 regular {pointer 2}  }
	{ gap_9 int 24 regular {pointer 2}  }
	{ gap_10 int 24 regular {pointer 2}  }
	{ gap_11 int 24 regular {pointer 2}  }
	{ gap_12 int 24 regular {pointer 2}  }
	{ gap_13 int 24 regular {pointer 2}  }
	{ gap_14 int 24 regular {pointer 2}  }
	{ gap_15 int 24 regular {pointer 2}  }
	{ gap_16 int 24 regular {pointer 2}  }
	{ gap_17 int 24 regular {pointer 2}  }
	{ gap_18 int 24 regular {pointer 2}  }
	{ gap_19 int 24 regular {pointer 2}  }
	{ gap_20 int 24 regular {pointer 2}  }
	{ gap_21 int 24 regular {pointer 2}  }
	{ gap_22 int 24 regular {pointer 2}  }
	{ gap_23 int 24 regular {pointer 2}  }
	{ gap_24 int 24 regular {pointer 2}  }
	{ gap_25 int 24 regular {pointer 2}  }
	{ gap_26 int 24 regular {pointer 2}  }
	{ gap_27 int 24 regular {pointer 2}  }
	{ gap_28 int 24 regular {pointer 2}  }
	{ gap_29 int 24 regular {pointer 2}  }
	{ gap_30 int 24 regular {pointer 2}  }
	{ gap_31 int 24 regular {pointer 2}  }
	{ gap_32 int 24 regular {pointer 2}  }
	{ gap_33 int 24 regular {pointer 2}  }
	{ gap_34 int 24 regular {pointer 2}  }
	{ gap_35 int 24 regular {pointer 2}  }
	{ gap_36 int 24 regular {pointer 2}  }
	{ gap_37 int 24 regular {pointer 2}  }
	{ gap_38 int 24 regular {pointer 2}  }
	{ gap_39 int 24 regular {pointer 2}  }
	{ gap_40 int 24 regular {pointer 2}  }
	{ gap_41 int 24 regular {pointer 2}  }
	{ gap_42 int 24 regular {pointer 2}  }
	{ gap_43 int 24 regular {pointer 2}  }
	{ gap_44 int 24 regular {pointer 2}  }
	{ gap_45 int 24 regular {pointer 2}  }
	{ gap_46 int 24 regular {pointer 2}  }
	{ gap_47 int 24 regular {pointer 2}  }
	{ gap_48 int 24 regular {pointer 2}  }
	{ gap_49 int 24 regular {pointer 2}  }
	{ gap_50 int 24 regular {pointer 2}  }
	{ gap_51 int 24 regular {pointer 2}  }
	{ gap_52 int 24 regular {pointer 2}  }
	{ gap_53 int 24 regular {pointer 2}  }
	{ gap_54 int 24 regular {pointer 2}  }
	{ gap_55 int 24 regular {pointer 2}  }
	{ gap_56 int 24 regular {pointer 2}  }
	{ gap_57 int 24 regular {pointer 2}  }
	{ gap_58 int 24 regular {pointer 2}  }
	{ gap_59 int 24 regular {pointer 2}  }
	{ gap_60 int 24 regular {pointer 2}  }
	{ gap_61 int 24 regular {pointer 2}  }
	{ gap_62 int 24 regular {pointer 2}  }
	{ gap_63 int 24 regular {pointer 2}  }
	{ conv3 int 15 regular {array 1024 { 1 3 } 1 1 } {global 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gap", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_1", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_2", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_3", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_4", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_5", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_6", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_7", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_8", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_9", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_10", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_11", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_12", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_13", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_14", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_15", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_16", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_17", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_18", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_19", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_20", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_21", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_22", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_23", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_24", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_25", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_26", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_27", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_28", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_29", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_30", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_31", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_32", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_33", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_34", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_35", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_36", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_37", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_38", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_39", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_40", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_41", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_42", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_43", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_44", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_45", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_46", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_47", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_48", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_49", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_50", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_51", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_52", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_53", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_54", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_55", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_56", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_57", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_58", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_59", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_60", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_61", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_62", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "gap_63", "interface" : "wire", "bitwidth" : 24, "direction" : "READWRITE"} , 
 	{ "Name" : "conv3", "interface" : "memory", "bitwidth" : 15, "direction" : "READONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 201
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ gap_i sc_in sc_lv 24 signal 0 } 
	{ gap_o sc_out sc_lv 24 signal 0 } 
	{ gap_o_ap_vld sc_out sc_logic 1 outvld 0 } 
	{ gap_1_i sc_in sc_lv 24 signal 1 } 
	{ gap_1_o sc_out sc_lv 24 signal 1 } 
	{ gap_1_o_ap_vld sc_out sc_logic 1 outvld 1 } 
	{ gap_2_i sc_in sc_lv 24 signal 2 } 
	{ gap_2_o sc_out sc_lv 24 signal 2 } 
	{ gap_2_o_ap_vld sc_out sc_logic 1 outvld 2 } 
	{ gap_3_i sc_in sc_lv 24 signal 3 } 
	{ gap_3_o sc_out sc_lv 24 signal 3 } 
	{ gap_3_o_ap_vld sc_out sc_logic 1 outvld 3 } 
	{ gap_4_i sc_in sc_lv 24 signal 4 } 
	{ gap_4_o sc_out sc_lv 24 signal 4 } 
	{ gap_4_o_ap_vld sc_out sc_logic 1 outvld 4 } 
	{ gap_5_i sc_in sc_lv 24 signal 5 } 
	{ gap_5_o sc_out sc_lv 24 signal 5 } 
	{ gap_5_o_ap_vld sc_out sc_logic 1 outvld 5 } 
	{ gap_6_i sc_in sc_lv 24 signal 6 } 
	{ gap_6_o sc_out sc_lv 24 signal 6 } 
	{ gap_6_o_ap_vld sc_out sc_logic 1 outvld 6 } 
	{ gap_7_i sc_in sc_lv 24 signal 7 } 
	{ gap_7_o sc_out sc_lv 24 signal 7 } 
	{ gap_7_o_ap_vld sc_out sc_logic 1 outvld 7 } 
	{ gap_8_i sc_in sc_lv 24 signal 8 } 
	{ gap_8_o sc_out sc_lv 24 signal 8 } 
	{ gap_8_o_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ gap_9_i sc_in sc_lv 24 signal 9 } 
	{ gap_9_o sc_out sc_lv 24 signal 9 } 
	{ gap_9_o_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ gap_10_i sc_in sc_lv 24 signal 10 } 
	{ gap_10_o sc_out sc_lv 24 signal 10 } 
	{ gap_10_o_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ gap_11_i sc_in sc_lv 24 signal 11 } 
	{ gap_11_o sc_out sc_lv 24 signal 11 } 
	{ gap_11_o_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ gap_12_i sc_in sc_lv 24 signal 12 } 
	{ gap_12_o sc_out sc_lv 24 signal 12 } 
	{ gap_12_o_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ gap_13_i sc_in sc_lv 24 signal 13 } 
	{ gap_13_o sc_out sc_lv 24 signal 13 } 
	{ gap_13_o_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ gap_14_i sc_in sc_lv 24 signal 14 } 
	{ gap_14_o sc_out sc_lv 24 signal 14 } 
	{ gap_14_o_ap_vld sc_out sc_logic 1 outvld 14 } 
	{ gap_15_i sc_in sc_lv 24 signal 15 } 
	{ gap_15_o sc_out sc_lv 24 signal 15 } 
	{ gap_15_o_ap_vld sc_out sc_logic 1 outvld 15 } 
	{ gap_16_i sc_in sc_lv 24 signal 16 } 
	{ gap_16_o sc_out sc_lv 24 signal 16 } 
	{ gap_16_o_ap_vld sc_out sc_logic 1 outvld 16 } 
	{ gap_17_i sc_in sc_lv 24 signal 17 } 
	{ gap_17_o sc_out sc_lv 24 signal 17 } 
	{ gap_17_o_ap_vld sc_out sc_logic 1 outvld 17 } 
	{ gap_18_i sc_in sc_lv 24 signal 18 } 
	{ gap_18_o sc_out sc_lv 24 signal 18 } 
	{ gap_18_o_ap_vld sc_out sc_logic 1 outvld 18 } 
	{ gap_19_i sc_in sc_lv 24 signal 19 } 
	{ gap_19_o sc_out sc_lv 24 signal 19 } 
	{ gap_19_o_ap_vld sc_out sc_logic 1 outvld 19 } 
	{ gap_20_i sc_in sc_lv 24 signal 20 } 
	{ gap_20_o sc_out sc_lv 24 signal 20 } 
	{ gap_20_o_ap_vld sc_out sc_logic 1 outvld 20 } 
	{ gap_21_i sc_in sc_lv 24 signal 21 } 
	{ gap_21_o sc_out sc_lv 24 signal 21 } 
	{ gap_21_o_ap_vld sc_out sc_logic 1 outvld 21 } 
	{ gap_22_i sc_in sc_lv 24 signal 22 } 
	{ gap_22_o sc_out sc_lv 24 signal 22 } 
	{ gap_22_o_ap_vld sc_out sc_logic 1 outvld 22 } 
	{ gap_23_i sc_in sc_lv 24 signal 23 } 
	{ gap_23_o sc_out sc_lv 24 signal 23 } 
	{ gap_23_o_ap_vld sc_out sc_logic 1 outvld 23 } 
	{ gap_24_i sc_in sc_lv 24 signal 24 } 
	{ gap_24_o sc_out sc_lv 24 signal 24 } 
	{ gap_24_o_ap_vld sc_out sc_logic 1 outvld 24 } 
	{ gap_25_i sc_in sc_lv 24 signal 25 } 
	{ gap_25_o sc_out sc_lv 24 signal 25 } 
	{ gap_25_o_ap_vld sc_out sc_logic 1 outvld 25 } 
	{ gap_26_i sc_in sc_lv 24 signal 26 } 
	{ gap_26_o sc_out sc_lv 24 signal 26 } 
	{ gap_26_o_ap_vld sc_out sc_logic 1 outvld 26 } 
	{ gap_27_i sc_in sc_lv 24 signal 27 } 
	{ gap_27_o sc_out sc_lv 24 signal 27 } 
	{ gap_27_o_ap_vld sc_out sc_logic 1 outvld 27 } 
	{ gap_28_i sc_in sc_lv 24 signal 28 } 
	{ gap_28_o sc_out sc_lv 24 signal 28 } 
	{ gap_28_o_ap_vld sc_out sc_logic 1 outvld 28 } 
	{ gap_29_i sc_in sc_lv 24 signal 29 } 
	{ gap_29_o sc_out sc_lv 24 signal 29 } 
	{ gap_29_o_ap_vld sc_out sc_logic 1 outvld 29 } 
	{ gap_30_i sc_in sc_lv 24 signal 30 } 
	{ gap_30_o sc_out sc_lv 24 signal 30 } 
	{ gap_30_o_ap_vld sc_out sc_logic 1 outvld 30 } 
	{ gap_31_i sc_in sc_lv 24 signal 31 } 
	{ gap_31_o sc_out sc_lv 24 signal 31 } 
	{ gap_31_o_ap_vld sc_out sc_logic 1 outvld 31 } 
	{ gap_32_i sc_in sc_lv 24 signal 32 } 
	{ gap_32_o sc_out sc_lv 24 signal 32 } 
	{ gap_32_o_ap_vld sc_out sc_logic 1 outvld 32 } 
	{ gap_33_i sc_in sc_lv 24 signal 33 } 
	{ gap_33_o sc_out sc_lv 24 signal 33 } 
	{ gap_33_o_ap_vld sc_out sc_logic 1 outvld 33 } 
	{ gap_34_i sc_in sc_lv 24 signal 34 } 
	{ gap_34_o sc_out sc_lv 24 signal 34 } 
	{ gap_34_o_ap_vld sc_out sc_logic 1 outvld 34 } 
	{ gap_35_i sc_in sc_lv 24 signal 35 } 
	{ gap_35_o sc_out sc_lv 24 signal 35 } 
	{ gap_35_o_ap_vld sc_out sc_logic 1 outvld 35 } 
	{ gap_36_i sc_in sc_lv 24 signal 36 } 
	{ gap_36_o sc_out sc_lv 24 signal 36 } 
	{ gap_36_o_ap_vld sc_out sc_logic 1 outvld 36 } 
	{ gap_37_i sc_in sc_lv 24 signal 37 } 
	{ gap_37_o sc_out sc_lv 24 signal 37 } 
	{ gap_37_o_ap_vld sc_out sc_logic 1 outvld 37 } 
	{ gap_38_i sc_in sc_lv 24 signal 38 } 
	{ gap_38_o sc_out sc_lv 24 signal 38 } 
	{ gap_38_o_ap_vld sc_out sc_logic 1 outvld 38 } 
	{ gap_39_i sc_in sc_lv 24 signal 39 } 
	{ gap_39_o sc_out sc_lv 24 signal 39 } 
	{ gap_39_o_ap_vld sc_out sc_logic 1 outvld 39 } 
	{ gap_40_i sc_in sc_lv 24 signal 40 } 
	{ gap_40_o sc_out sc_lv 24 signal 40 } 
	{ gap_40_o_ap_vld sc_out sc_logic 1 outvld 40 } 
	{ gap_41_i sc_in sc_lv 24 signal 41 } 
	{ gap_41_o sc_out sc_lv 24 signal 41 } 
	{ gap_41_o_ap_vld sc_out sc_logic 1 outvld 41 } 
	{ gap_42_i sc_in sc_lv 24 signal 42 } 
	{ gap_42_o sc_out sc_lv 24 signal 42 } 
	{ gap_42_o_ap_vld sc_out sc_logic 1 outvld 42 } 
	{ gap_43_i sc_in sc_lv 24 signal 43 } 
	{ gap_43_o sc_out sc_lv 24 signal 43 } 
	{ gap_43_o_ap_vld sc_out sc_logic 1 outvld 43 } 
	{ gap_44_i sc_in sc_lv 24 signal 44 } 
	{ gap_44_o sc_out sc_lv 24 signal 44 } 
	{ gap_44_o_ap_vld sc_out sc_logic 1 outvld 44 } 
	{ gap_45_i sc_in sc_lv 24 signal 45 } 
	{ gap_45_o sc_out sc_lv 24 signal 45 } 
	{ gap_45_o_ap_vld sc_out sc_logic 1 outvld 45 } 
	{ gap_46_i sc_in sc_lv 24 signal 46 } 
	{ gap_46_o sc_out sc_lv 24 signal 46 } 
	{ gap_46_o_ap_vld sc_out sc_logic 1 outvld 46 } 
	{ gap_47_i sc_in sc_lv 24 signal 47 } 
	{ gap_47_o sc_out sc_lv 24 signal 47 } 
	{ gap_47_o_ap_vld sc_out sc_logic 1 outvld 47 } 
	{ gap_48_i sc_in sc_lv 24 signal 48 } 
	{ gap_48_o sc_out sc_lv 24 signal 48 } 
	{ gap_48_o_ap_vld sc_out sc_logic 1 outvld 48 } 
	{ gap_49_i sc_in sc_lv 24 signal 49 } 
	{ gap_49_o sc_out sc_lv 24 signal 49 } 
	{ gap_49_o_ap_vld sc_out sc_logic 1 outvld 49 } 
	{ gap_50_i sc_in sc_lv 24 signal 50 } 
	{ gap_50_o sc_out sc_lv 24 signal 50 } 
	{ gap_50_o_ap_vld sc_out sc_logic 1 outvld 50 } 
	{ gap_51_i sc_in sc_lv 24 signal 51 } 
	{ gap_51_o sc_out sc_lv 24 signal 51 } 
	{ gap_51_o_ap_vld sc_out sc_logic 1 outvld 51 } 
	{ gap_52_i sc_in sc_lv 24 signal 52 } 
	{ gap_52_o sc_out sc_lv 24 signal 52 } 
	{ gap_52_o_ap_vld sc_out sc_logic 1 outvld 52 } 
	{ gap_53_i sc_in sc_lv 24 signal 53 } 
	{ gap_53_o sc_out sc_lv 24 signal 53 } 
	{ gap_53_o_ap_vld sc_out sc_logic 1 outvld 53 } 
	{ gap_54_i sc_in sc_lv 24 signal 54 } 
	{ gap_54_o sc_out sc_lv 24 signal 54 } 
	{ gap_54_o_ap_vld sc_out sc_logic 1 outvld 54 } 
	{ gap_55_i sc_in sc_lv 24 signal 55 } 
	{ gap_55_o sc_out sc_lv 24 signal 55 } 
	{ gap_55_o_ap_vld sc_out sc_logic 1 outvld 55 } 
	{ gap_56_i sc_in sc_lv 24 signal 56 } 
	{ gap_56_o sc_out sc_lv 24 signal 56 } 
	{ gap_56_o_ap_vld sc_out sc_logic 1 outvld 56 } 
	{ gap_57_i sc_in sc_lv 24 signal 57 } 
	{ gap_57_o sc_out sc_lv 24 signal 57 } 
	{ gap_57_o_ap_vld sc_out sc_logic 1 outvld 57 } 
	{ gap_58_i sc_in sc_lv 24 signal 58 } 
	{ gap_58_o sc_out sc_lv 24 signal 58 } 
	{ gap_58_o_ap_vld sc_out sc_logic 1 outvld 58 } 
	{ gap_59_i sc_in sc_lv 24 signal 59 } 
	{ gap_59_o sc_out sc_lv 24 signal 59 } 
	{ gap_59_o_ap_vld sc_out sc_logic 1 outvld 59 } 
	{ gap_60_i sc_in sc_lv 24 signal 60 } 
	{ gap_60_o sc_out sc_lv 24 signal 60 } 
	{ gap_60_o_ap_vld sc_out sc_logic 1 outvld 60 } 
	{ gap_61_i sc_in sc_lv 24 signal 61 } 
	{ gap_61_o sc_out sc_lv 24 signal 61 } 
	{ gap_61_o_ap_vld sc_out sc_logic 1 outvld 61 } 
	{ gap_62_i sc_in sc_lv 24 signal 62 } 
	{ gap_62_o sc_out sc_lv 24 signal 62 } 
	{ gap_62_o_ap_vld sc_out sc_logic 1 outvld 62 } 
	{ gap_63_i sc_in sc_lv 24 signal 63 } 
	{ gap_63_o sc_out sc_lv 24 signal 63 } 
	{ gap_63_o_ap_vld sc_out sc_logic 1 outvld 63 } 
	{ conv3_address0 sc_out sc_lv 10 signal 64 } 
	{ conv3_ce0 sc_out sc_logic 1 signal 64 } 
	{ conv3_q0 sc_in sc_lv 15 signal 64 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "gap_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap", "role": "i" }} , 
 	{ "name": "gap_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap", "role": "o" }} , 
 	{ "name": "gap_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap", "role": "o_ap_vld" }} , 
 	{ "name": "gap_1_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_1", "role": "i" }} , 
 	{ "name": "gap_1_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_1", "role": "o" }} , 
 	{ "name": "gap_1_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_1", "role": "o_ap_vld" }} , 
 	{ "name": "gap_2_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_2", "role": "i" }} , 
 	{ "name": "gap_2_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_2", "role": "o" }} , 
 	{ "name": "gap_2_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_2", "role": "o_ap_vld" }} , 
 	{ "name": "gap_3_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_3", "role": "i" }} , 
 	{ "name": "gap_3_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_3", "role": "o" }} , 
 	{ "name": "gap_3_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_3", "role": "o_ap_vld" }} , 
 	{ "name": "gap_4_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_4", "role": "i" }} , 
 	{ "name": "gap_4_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_4", "role": "o" }} , 
 	{ "name": "gap_4_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_4", "role": "o_ap_vld" }} , 
 	{ "name": "gap_5_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_5", "role": "i" }} , 
 	{ "name": "gap_5_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_5", "role": "o" }} , 
 	{ "name": "gap_5_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_5", "role": "o_ap_vld" }} , 
 	{ "name": "gap_6_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_6", "role": "i" }} , 
 	{ "name": "gap_6_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_6", "role": "o" }} , 
 	{ "name": "gap_6_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_6", "role": "o_ap_vld" }} , 
 	{ "name": "gap_7_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_7", "role": "i" }} , 
 	{ "name": "gap_7_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_7", "role": "o" }} , 
 	{ "name": "gap_7_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_7", "role": "o_ap_vld" }} , 
 	{ "name": "gap_8_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_8", "role": "i" }} , 
 	{ "name": "gap_8_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_8", "role": "o" }} , 
 	{ "name": "gap_8_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_8", "role": "o_ap_vld" }} , 
 	{ "name": "gap_9_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_9", "role": "i" }} , 
 	{ "name": "gap_9_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_9", "role": "o" }} , 
 	{ "name": "gap_9_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_9", "role": "o_ap_vld" }} , 
 	{ "name": "gap_10_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_10", "role": "i" }} , 
 	{ "name": "gap_10_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_10", "role": "o" }} , 
 	{ "name": "gap_10_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_10", "role": "o_ap_vld" }} , 
 	{ "name": "gap_11_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_11", "role": "i" }} , 
 	{ "name": "gap_11_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_11", "role": "o" }} , 
 	{ "name": "gap_11_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_11", "role": "o_ap_vld" }} , 
 	{ "name": "gap_12_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_12", "role": "i" }} , 
 	{ "name": "gap_12_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_12", "role": "o" }} , 
 	{ "name": "gap_12_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_12", "role": "o_ap_vld" }} , 
 	{ "name": "gap_13_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_13", "role": "i" }} , 
 	{ "name": "gap_13_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_13", "role": "o" }} , 
 	{ "name": "gap_13_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_13", "role": "o_ap_vld" }} , 
 	{ "name": "gap_14_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_14", "role": "i" }} , 
 	{ "name": "gap_14_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_14", "role": "o" }} , 
 	{ "name": "gap_14_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_14", "role": "o_ap_vld" }} , 
 	{ "name": "gap_15_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_15", "role": "i" }} , 
 	{ "name": "gap_15_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_15", "role": "o" }} , 
 	{ "name": "gap_15_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_15", "role": "o_ap_vld" }} , 
 	{ "name": "gap_16_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_16", "role": "i" }} , 
 	{ "name": "gap_16_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_16", "role": "o" }} , 
 	{ "name": "gap_16_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_16", "role": "o_ap_vld" }} , 
 	{ "name": "gap_17_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_17", "role": "i" }} , 
 	{ "name": "gap_17_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_17", "role": "o" }} , 
 	{ "name": "gap_17_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_17", "role": "o_ap_vld" }} , 
 	{ "name": "gap_18_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_18", "role": "i" }} , 
 	{ "name": "gap_18_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_18", "role": "o" }} , 
 	{ "name": "gap_18_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_18", "role": "o_ap_vld" }} , 
 	{ "name": "gap_19_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_19", "role": "i" }} , 
 	{ "name": "gap_19_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_19", "role": "o" }} , 
 	{ "name": "gap_19_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_19", "role": "o_ap_vld" }} , 
 	{ "name": "gap_20_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_20", "role": "i" }} , 
 	{ "name": "gap_20_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_20", "role": "o" }} , 
 	{ "name": "gap_20_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_20", "role": "o_ap_vld" }} , 
 	{ "name": "gap_21_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_21", "role": "i" }} , 
 	{ "name": "gap_21_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_21", "role": "o" }} , 
 	{ "name": "gap_21_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_21", "role": "o_ap_vld" }} , 
 	{ "name": "gap_22_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_22", "role": "i" }} , 
 	{ "name": "gap_22_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_22", "role": "o" }} , 
 	{ "name": "gap_22_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_22", "role": "o_ap_vld" }} , 
 	{ "name": "gap_23_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_23", "role": "i" }} , 
 	{ "name": "gap_23_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_23", "role": "o" }} , 
 	{ "name": "gap_23_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_23", "role": "o_ap_vld" }} , 
 	{ "name": "gap_24_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_24", "role": "i" }} , 
 	{ "name": "gap_24_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_24", "role": "o" }} , 
 	{ "name": "gap_24_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_24", "role": "o_ap_vld" }} , 
 	{ "name": "gap_25_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_25", "role": "i" }} , 
 	{ "name": "gap_25_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_25", "role": "o" }} , 
 	{ "name": "gap_25_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_25", "role": "o_ap_vld" }} , 
 	{ "name": "gap_26_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_26", "role": "i" }} , 
 	{ "name": "gap_26_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_26", "role": "o" }} , 
 	{ "name": "gap_26_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_26", "role": "o_ap_vld" }} , 
 	{ "name": "gap_27_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_27", "role": "i" }} , 
 	{ "name": "gap_27_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_27", "role": "o" }} , 
 	{ "name": "gap_27_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_27", "role": "o_ap_vld" }} , 
 	{ "name": "gap_28_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_28", "role": "i" }} , 
 	{ "name": "gap_28_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_28", "role": "o" }} , 
 	{ "name": "gap_28_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_28", "role": "o_ap_vld" }} , 
 	{ "name": "gap_29_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_29", "role": "i" }} , 
 	{ "name": "gap_29_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_29", "role": "o" }} , 
 	{ "name": "gap_29_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_29", "role": "o_ap_vld" }} , 
 	{ "name": "gap_30_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_30", "role": "i" }} , 
 	{ "name": "gap_30_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_30", "role": "o" }} , 
 	{ "name": "gap_30_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_30", "role": "o_ap_vld" }} , 
 	{ "name": "gap_31_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_31", "role": "i" }} , 
 	{ "name": "gap_31_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_31", "role": "o" }} , 
 	{ "name": "gap_31_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_31", "role": "o_ap_vld" }} , 
 	{ "name": "gap_32_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_32", "role": "i" }} , 
 	{ "name": "gap_32_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_32", "role": "o" }} , 
 	{ "name": "gap_32_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_32", "role": "o_ap_vld" }} , 
 	{ "name": "gap_33_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_33", "role": "i" }} , 
 	{ "name": "gap_33_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_33", "role": "o" }} , 
 	{ "name": "gap_33_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_33", "role": "o_ap_vld" }} , 
 	{ "name": "gap_34_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_34", "role": "i" }} , 
 	{ "name": "gap_34_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_34", "role": "o" }} , 
 	{ "name": "gap_34_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_34", "role": "o_ap_vld" }} , 
 	{ "name": "gap_35_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_35", "role": "i" }} , 
 	{ "name": "gap_35_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_35", "role": "o" }} , 
 	{ "name": "gap_35_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_35", "role": "o_ap_vld" }} , 
 	{ "name": "gap_36_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_36", "role": "i" }} , 
 	{ "name": "gap_36_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_36", "role": "o" }} , 
 	{ "name": "gap_36_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_36", "role": "o_ap_vld" }} , 
 	{ "name": "gap_37_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_37", "role": "i" }} , 
 	{ "name": "gap_37_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_37", "role": "o" }} , 
 	{ "name": "gap_37_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_37", "role": "o_ap_vld" }} , 
 	{ "name": "gap_38_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_38", "role": "i" }} , 
 	{ "name": "gap_38_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_38", "role": "o" }} , 
 	{ "name": "gap_38_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_38", "role": "o_ap_vld" }} , 
 	{ "name": "gap_39_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_39", "role": "i" }} , 
 	{ "name": "gap_39_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_39", "role": "o" }} , 
 	{ "name": "gap_39_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_39", "role": "o_ap_vld" }} , 
 	{ "name": "gap_40_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_40", "role": "i" }} , 
 	{ "name": "gap_40_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_40", "role": "o" }} , 
 	{ "name": "gap_40_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_40", "role": "o_ap_vld" }} , 
 	{ "name": "gap_41_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_41", "role": "i" }} , 
 	{ "name": "gap_41_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_41", "role": "o" }} , 
 	{ "name": "gap_41_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_41", "role": "o_ap_vld" }} , 
 	{ "name": "gap_42_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_42", "role": "i" }} , 
 	{ "name": "gap_42_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_42", "role": "o" }} , 
 	{ "name": "gap_42_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_42", "role": "o_ap_vld" }} , 
 	{ "name": "gap_43_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_43", "role": "i" }} , 
 	{ "name": "gap_43_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_43", "role": "o" }} , 
 	{ "name": "gap_43_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_43", "role": "o_ap_vld" }} , 
 	{ "name": "gap_44_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_44", "role": "i" }} , 
 	{ "name": "gap_44_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_44", "role": "o" }} , 
 	{ "name": "gap_44_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_44", "role": "o_ap_vld" }} , 
 	{ "name": "gap_45_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_45", "role": "i" }} , 
 	{ "name": "gap_45_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_45", "role": "o" }} , 
 	{ "name": "gap_45_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_45", "role": "o_ap_vld" }} , 
 	{ "name": "gap_46_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_46", "role": "i" }} , 
 	{ "name": "gap_46_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_46", "role": "o" }} , 
 	{ "name": "gap_46_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_46", "role": "o_ap_vld" }} , 
 	{ "name": "gap_47_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_47", "role": "i" }} , 
 	{ "name": "gap_47_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_47", "role": "o" }} , 
 	{ "name": "gap_47_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_47", "role": "o_ap_vld" }} , 
 	{ "name": "gap_48_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_48", "role": "i" }} , 
 	{ "name": "gap_48_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_48", "role": "o" }} , 
 	{ "name": "gap_48_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_48", "role": "o_ap_vld" }} , 
 	{ "name": "gap_49_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_49", "role": "i" }} , 
 	{ "name": "gap_49_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_49", "role": "o" }} , 
 	{ "name": "gap_49_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_49", "role": "o_ap_vld" }} , 
 	{ "name": "gap_50_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_50", "role": "i" }} , 
 	{ "name": "gap_50_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_50", "role": "o" }} , 
 	{ "name": "gap_50_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_50", "role": "o_ap_vld" }} , 
 	{ "name": "gap_51_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_51", "role": "i" }} , 
 	{ "name": "gap_51_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_51", "role": "o" }} , 
 	{ "name": "gap_51_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_51", "role": "o_ap_vld" }} , 
 	{ "name": "gap_52_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_52", "role": "i" }} , 
 	{ "name": "gap_52_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_52", "role": "o" }} , 
 	{ "name": "gap_52_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_52", "role": "o_ap_vld" }} , 
 	{ "name": "gap_53_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_53", "role": "i" }} , 
 	{ "name": "gap_53_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_53", "role": "o" }} , 
 	{ "name": "gap_53_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_53", "role": "o_ap_vld" }} , 
 	{ "name": "gap_54_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_54", "role": "i" }} , 
 	{ "name": "gap_54_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_54", "role": "o" }} , 
 	{ "name": "gap_54_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_54", "role": "o_ap_vld" }} , 
 	{ "name": "gap_55_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_55", "role": "i" }} , 
 	{ "name": "gap_55_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_55", "role": "o" }} , 
 	{ "name": "gap_55_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_55", "role": "o_ap_vld" }} , 
 	{ "name": "gap_56_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_56", "role": "i" }} , 
 	{ "name": "gap_56_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_56", "role": "o" }} , 
 	{ "name": "gap_56_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_56", "role": "o_ap_vld" }} , 
 	{ "name": "gap_57_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_57", "role": "i" }} , 
 	{ "name": "gap_57_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_57", "role": "o" }} , 
 	{ "name": "gap_57_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_57", "role": "o_ap_vld" }} , 
 	{ "name": "gap_58_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_58", "role": "i" }} , 
 	{ "name": "gap_58_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_58", "role": "o" }} , 
 	{ "name": "gap_58_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_58", "role": "o_ap_vld" }} , 
 	{ "name": "gap_59_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_59", "role": "i" }} , 
 	{ "name": "gap_59_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_59", "role": "o" }} , 
 	{ "name": "gap_59_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_59", "role": "o_ap_vld" }} , 
 	{ "name": "gap_60_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_60", "role": "i" }} , 
 	{ "name": "gap_60_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_60", "role": "o" }} , 
 	{ "name": "gap_60_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_60", "role": "o_ap_vld" }} , 
 	{ "name": "gap_61_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_61", "role": "i" }} , 
 	{ "name": "gap_61_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_61", "role": "o" }} , 
 	{ "name": "gap_61_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_61", "role": "o_ap_vld" }} , 
 	{ "name": "gap_62_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_62", "role": "i" }} , 
 	{ "name": "gap_62_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_62", "role": "o" }} , 
 	{ "name": "gap_62_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_62", "role": "o_ap_vld" }} , 
 	{ "name": "gap_63_i", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_63", "role": "i" }} , 
 	{ "name": "gap_63_o", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_63", "role": "o" }} , 
 	{ "name": "gap_63_o_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "gap_63", "role": "o_ap_vld" }} , 
 	{ "name": "conv3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "conv3", "role": "address0" }} , 
 	{ "name": "conv3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "ce0" }} , 
 	{ "name": "conv3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "conv3", "role": "q0" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3 {
		gap {Type IO LastRead 3 FirstWrite 4}
		gap_1 {Type IO LastRead 3 FirstWrite 4}
		gap_2 {Type IO LastRead 3 FirstWrite 4}
		gap_3 {Type IO LastRead 3 FirstWrite 4}
		gap_4 {Type IO LastRead 3 FirstWrite 4}
		gap_5 {Type IO LastRead 3 FirstWrite 4}
		gap_6 {Type IO LastRead 3 FirstWrite 4}
		gap_7 {Type IO LastRead 3 FirstWrite 4}
		gap_8 {Type IO LastRead 3 FirstWrite 4}
		gap_9 {Type IO LastRead 3 FirstWrite 4}
		gap_10 {Type IO LastRead 3 FirstWrite 4}
		gap_11 {Type IO LastRead 3 FirstWrite 4}
		gap_12 {Type IO LastRead 3 FirstWrite 4}
		gap_13 {Type IO LastRead 3 FirstWrite 4}
		gap_14 {Type IO LastRead 3 FirstWrite 4}
		gap_15 {Type IO LastRead 3 FirstWrite 4}
		gap_16 {Type IO LastRead 3 FirstWrite 4}
		gap_17 {Type IO LastRead 3 FirstWrite 4}
		gap_18 {Type IO LastRead 3 FirstWrite 4}
		gap_19 {Type IO LastRead 3 FirstWrite 4}
		gap_20 {Type IO LastRead 3 FirstWrite 4}
		gap_21 {Type IO LastRead 3 FirstWrite 4}
		gap_22 {Type IO LastRead 3 FirstWrite 4}
		gap_23 {Type IO LastRead 3 FirstWrite 4}
		gap_24 {Type IO LastRead 3 FirstWrite 4}
		gap_25 {Type IO LastRead 3 FirstWrite 4}
		gap_26 {Type IO LastRead 3 FirstWrite 4}
		gap_27 {Type IO LastRead 3 FirstWrite 4}
		gap_28 {Type IO LastRead 3 FirstWrite 4}
		gap_29 {Type IO LastRead 3 FirstWrite 4}
		gap_30 {Type IO LastRead 3 FirstWrite 4}
		gap_31 {Type IO LastRead 3 FirstWrite 4}
		gap_32 {Type IO LastRead 3 FirstWrite 4}
		gap_33 {Type IO LastRead 3 FirstWrite 4}
		gap_34 {Type IO LastRead 3 FirstWrite 4}
		gap_35 {Type IO LastRead 3 FirstWrite 4}
		gap_36 {Type IO LastRead 3 FirstWrite 4}
		gap_37 {Type IO LastRead 3 FirstWrite 4}
		gap_38 {Type IO LastRead 3 FirstWrite 4}
		gap_39 {Type IO LastRead 3 FirstWrite 4}
		gap_40 {Type IO LastRead 3 FirstWrite 4}
		gap_41 {Type IO LastRead 3 FirstWrite 4}
		gap_42 {Type IO LastRead 3 FirstWrite 4}
		gap_43 {Type IO LastRead 3 FirstWrite 4}
		gap_44 {Type IO LastRead 3 FirstWrite 4}
		gap_45 {Type IO LastRead 3 FirstWrite 4}
		gap_46 {Type IO LastRead 3 FirstWrite 4}
		gap_47 {Type IO LastRead 3 FirstWrite 4}
		gap_48 {Type IO LastRead 3 FirstWrite 4}
		gap_49 {Type IO LastRead 3 FirstWrite 4}
		gap_50 {Type IO LastRead 3 FirstWrite 4}
		gap_51 {Type IO LastRead 3 FirstWrite 4}
		gap_52 {Type IO LastRead 3 FirstWrite 4}
		gap_53 {Type IO LastRead 3 FirstWrite 4}
		gap_54 {Type IO LastRead 3 FirstWrite 4}
		gap_55 {Type IO LastRead 3 FirstWrite 4}
		gap_56 {Type IO LastRead 3 FirstWrite 4}
		gap_57 {Type IO LastRead 3 FirstWrite 4}
		gap_58 {Type IO LastRead 3 FirstWrite 4}
		gap_59 {Type IO LastRead 3 FirstWrite 4}
		gap_60 {Type IO LastRead 3 FirstWrite 4}
		gap_61 {Type IO LastRead 3 FirstWrite 4}
		gap_62 {Type IO LastRead 3 FirstWrite 4}
		gap_63 {Type IO LastRead 3 FirstWrite 4}
		conv3 {Type I LastRead 2 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "1030", "Max" : "1030"}
	, {"Name" : "Interval", "Min" : "1025", "Max" : "1025"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	gap { ap_ovld {  { gap_i in_data 0 24 }  { gap_o out_data 1 24 }  { gap_o_ap_vld out_vld 1 1 } } }
	gap_1 { ap_ovld {  { gap_1_i in_data 0 24 }  { gap_1_o out_data 1 24 }  { gap_1_o_ap_vld out_vld 1 1 } } }
	gap_2 { ap_ovld {  { gap_2_i in_data 0 24 }  { gap_2_o out_data 1 24 }  { gap_2_o_ap_vld out_vld 1 1 } } }
	gap_3 { ap_ovld {  { gap_3_i in_data 0 24 }  { gap_3_o out_data 1 24 }  { gap_3_o_ap_vld out_vld 1 1 } } }
	gap_4 { ap_ovld {  { gap_4_i in_data 0 24 }  { gap_4_o out_data 1 24 }  { gap_4_o_ap_vld out_vld 1 1 } } }
	gap_5 { ap_ovld {  { gap_5_i in_data 0 24 }  { gap_5_o out_data 1 24 }  { gap_5_o_ap_vld out_vld 1 1 } } }
	gap_6 { ap_ovld {  { gap_6_i in_data 0 24 }  { gap_6_o out_data 1 24 }  { gap_6_o_ap_vld out_vld 1 1 } } }
	gap_7 { ap_ovld {  { gap_7_i in_data 0 24 }  { gap_7_o out_data 1 24 }  { gap_7_o_ap_vld out_vld 1 1 } } }
	gap_8 { ap_ovld {  { gap_8_i in_data 0 24 }  { gap_8_o out_data 1 24 }  { gap_8_o_ap_vld out_vld 1 1 } } }
	gap_9 { ap_ovld {  { gap_9_i in_data 0 24 }  { gap_9_o out_data 1 24 }  { gap_9_o_ap_vld out_vld 1 1 } } }
	gap_10 { ap_ovld {  { gap_10_i in_data 0 24 }  { gap_10_o out_data 1 24 }  { gap_10_o_ap_vld out_vld 1 1 } } }
	gap_11 { ap_ovld {  { gap_11_i in_data 0 24 }  { gap_11_o out_data 1 24 }  { gap_11_o_ap_vld out_vld 1 1 } } }
	gap_12 { ap_ovld {  { gap_12_i in_data 0 24 }  { gap_12_o out_data 1 24 }  { gap_12_o_ap_vld out_vld 1 1 } } }
	gap_13 { ap_ovld {  { gap_13_i in_data 0 24 }  { gap_13_o out_data 1 24 }  { gap_13_o_ap_vld out_vld 1 1 } } }
	gap_14 { ap_ovld {  { gap_14_i in_data 0 24 }  { gap_14_o out_data 1 24 }  { gap_14_o_ap_vld out_vld 1 1 } } }
	gap_15 { ap_ovld {  { gap_15_i in_data 0 24 }  { gap_15_o out_data 1 24 }  { gap_15_o_ap_vld out_vld 1 1 } } }
	gap_16 { ap_ovld {  { gap_16_i in_data 0 24 }  { gap_16_o out_data 1 24 }  { gap_16_o_ap_vld out_vld 1 1 } } }
	gap_17 { ap_ovld {  { gap_17_i in_data 0 24 }  { gap_17_o out_data 1 24 }  { gap_17_o_ap_vld out_vld 1 1 } } }
	gap_18 { ap_ovld {  { gap_18_i in_data 0 24 }  { gap_18_o out_data 1 24 }  { gap_18_o_ap_vld out_vld 1 1 } } }
	gap_19 { ap_ovld {  { gap_19_i in_data 0 24 }  { gap_19_o out_data 1 24 }  { gap_19_o_ap_vld out_vld 1 1 } } }
	gap_20 { ap_ovld {  { gap_20_i in_data 0 24 }  { gap_20_o out_data 1 24 }  { gap_20_o_ap_vld out_vld 1 1 } } }
	gap_21 { ap_ovld {  { gap_21_i in_data 0 24 }  { gap_21_o out_data 1 24 }  { gap_21_o_ap_vld out_vld 1 1 } } }
	gap_22 { ap_ovld {  { gap_22_i in_data 0 24 }  { gap_22_o out_data 1 24 }  { gap_22_o_ap_vld out_vld 1 1 } } }
	gap_23 { ap_ovld {  { gap_23_i in_data 0 24 }  { gap_23_o out_data 1 24 }  { gap_23_o_ap_vld out_vld 1 1 } } }
	gap_24 { ap_ovld {  { gap_24_i in_data 0 24 }  { gap_24_o out_data 1 24 }  { gap_24_o_ap_vld out_vld 1 1 } } }
	gap_25 { ap_ovld {  { gap_25_i in_data 0 24 }  { gap_25_o out_data 1 24 }  { gap_25_o_ap_vld out_vld 1 1 } } }
	gap_26 { ap_ovld {  { gap_26_i in_data 0 24 }  { gap_26_o out_data 1 24 }  { gap_26_o_ap_vld out_vld 1 1 } } }
	gap_27 { ap_ovld {  { gap_27_i in_data 0 24 }  { gap_27_o out_data 1 24 }  { gap_27_o_ap_vld out_vld 1 1 } } }
	gap_28 { ap_ovld {  { gap_28_i in_data 0 24 }  { gap_28_o out_data 1 24 }  { gap_28_o_ap_vld out_vld 1 1 } } }
	gap_29 { ap_ovld {  { gap_29_i in_data 0 24 }  { gap_29_o out_data 1 24 }  { gap_29_o_ap_vld out_vld 1 1 } } }
	gap_30 { ap_ovld {  { gap_30_i in_data 0 24 }  { gap_30_o out_data 1 24 }  { gap_30_o_ap_vld out_vld 1 1 } } }
	gap_31 { ap_ovld {  { gap_31_i in_data 0 24 }  { gap_31_o out_data 1 24 }  { gap_31_o_ap_vld out_vld 1 1 } } }
	gap_32 { ap_ovld {  { gap_32_i in_data 0 24 }  { gap_32_o out_data 1 24 }  { gap_32_o_ap_vld out_vld 1 1 } } }
	gap_33 { ap_ovld {  { gap_33_i in_data 0 24 }  { gap_33_o out_data 1 24 }  { gap_33_o_ap_vld out_vld 1 1 } } }
	gap_34 { ap_ovld {  { gap_34_i in_data 0 24 }  { gap_34_o out_data 1 24 }  { gap_34_o_ap_vld out_vld 1 1 } } }
	gap_35 { ap_ovld {  { gap_35_i in_data 0 24 }  { gap_35_o out_data 1 24 }  { gap_35_o_ap_vld out_vld 1 1 } } }
	gap_36 { ap_ovld {  { gap_36_i in_data 0 24 }  { gap_36_o out_data 1 24 }  { gap_36_o_ap_vld out_vld 1 1 } } }
	gap_37 { ap_ovld {  { gap_37_i in_data 0 24 }  { gap_37_o out_data 1 24 }  { gap_37_o_ap_vld out_vld 1 1 } } }
	gap_38 { ap_ovld {  { gap_38_i in_data 0 24 }  { gap_38_o out_data 1 24 }  { gap_38_o_ap_vld out_vld 1 1 } } }
	gap_39 { ap_ovld {  { gap_39_i in_data 0 24 }  { gap_39_o out_data 1 24 }  { gap_39_o_ap_vld out_vld 1 1 } } }
	gap_40 { ap_ovld {  { gap_40_i in_data 0 24 }  { gap_40_o out_data 1 24 }  { gap_40_o_ap_vld out_vld 1 1 } } }
	gap_41 { ap_ovld {  { gap_41_i in_data 0 24 }  { gap_41_o out_data 1 24 }  { gap_41_o_ap_vld out_vld 1 1 } } }
	gap_42 { ap_ovld {  { gap_42_i in_data 0 24 }  { gap_42_o out_data 1 24 }  { gap_42_o_ap_vld out_vld 1 1 } } }
	gap_43 { ap_ovld {  { gap_43_i in_data 0 24 }  { gap_43_o out_data 1 24 }  { gap_43_o_ap_vld out_vld 1 1 } } }
	gap_44 { ap_ovld {  { gap_44_i in_data 0 24 }  { gap_44_o out_data 1 24 }  { gap_44_o_ap_vld out_vld 1 1 } } }
	gap_45 { ap_ovld {  { gap_45_i in_data 0 24 }  { gap_45_o out_data 1 24 }  { gap_45_o_ap_vld out_vld 1 1 } } }
	gap_46 { ap_ovld {  { gap_46_i in_data 0 24 }  { gap_46_o out_data 1 24 }  { gap_46_o_ap_vld out_vld 1 1 } } }
	gap_47 { ap_ovld {  { gap_47_i in_data 0 24 }  { gap_47_o out_data 1 24 }  { gap_47_o_ap_vld out_vld 1 1 } } }
	gap_48 { ap_ovld {  { gap_48_i in_data 0 24 }  { gap_48_o out_data 1 24 }  { gap_48_o_ap_vld out_vld 1 1 } } }
	gap_49 { ap_ovld {  { gap_49_i in_data 0 24 }  { gap_49_o out_data 1 24 }  { gap_49_o_ap_vld out_vld 1 1 } } }
	gap_50 { ap_ovld {  { gap_50_i in_data 0 24 }  { gap_50_o out_data 1 24 }  { gap_50_o_ap_vld out_vld 1 1 } } }
	gap_51 { ap_ovld {  { gap_51_i in_data 0 24 }  { gap_51_o out_data 1 24 }  { gap_51_o_ap_vld out_vld 1 1 } } }
	gap_52 { ap_ovld {  { gap_52_i in_data 0 24 }  { gap_52_o out_data 1 24 }  { gap_52_o_ap_vld out_vld 1 1 } } }
	gap_53 { ap_ovld {  { gap_53_i in_data 0 24 }  { gap_53_o out_data 1 24 }  { gap_53_o_ap_vld out_vld 1 1 } } }
	gap_54 { ap_ovld {  { gap_54_i in_data 0 24 }  { gap_54_o out_data 1 24 }  { gap_54_o_ap_vld out_vld 1 1 } } }
	gap_55 { ap_ovld {  { gap_55_i in_data 0 24 }  { gap_55_o out_data 1 24 }  { gap_55_o_ap_vld out_vld 1 1 } } }
	gap_56 { ap_ovld {  { gap_56_i in_data 0 24 }  { gap_56_o out_data 1 24 }  { gap_56_o_ap_vld out_vld 1 1 } } }
	gap_57 { ap_ovld {  { gap_57_i in_data 0 24 }  { gap_57_o out_data 1 24 }  { gap_57_o_ap_vld out_vld 1 1 } } }
	gap_58 { ap_ovld {  { gap_58_i in_data 0 24 }  { gap_58_o out_data 1 24 }  { gap_58_o_ap_vld out_vld 1 1 } } }
	gap_59 { ap_ovld {  { gap_59_i in_data 0 24 }  { gap_59_o out_data 1 24 }  { gap_59_o_ap_vld out_vld 1 1 } } }
	gap_60 { ap_ovld {  { gap_60_i in_data 0 24 }  { gap_60_o out_data 1 24 }  { gap_60_o_ap_vld out_vld 1 1 } } }
	gap_61 { ap_ovld {  { gap_61_i in_data 0 24 }  { gap_61_o out_data 1 24 }  { gap_61_o_ap_vld out_vld 1 1 } } }
	gap_62 { ap_ovld {  { gap_62_i in_data 0 24 }  { gap_62_o out_data 1 24 }  { gap_62_o_ap_vld out_vld 1 1 } } }
	gap_63 { ap_ovld {  { gap_63_i in_data 0 24 }  { gap_63_o out_data 1 24 }  { gap_63_o_ap_vld out_vld 1 1 } } }
	conv3 { ap_memory {  { conv3_address0 mem_address 1 10 }  { conv3_ce0 mem_ce 1 1 }  { conv3_q0 mem_dout 0 15 } } }
}
