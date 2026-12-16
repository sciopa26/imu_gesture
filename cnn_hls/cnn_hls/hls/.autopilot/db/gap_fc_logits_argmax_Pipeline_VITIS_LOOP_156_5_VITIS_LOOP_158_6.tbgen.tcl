set moduleName gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6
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
set C_modelName {gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ gap_load int 24 regular  }
	{ gap_1_load int 24 regular  }
	{ gap_2_load int 24 regular  }
	{ gap_3_load int 24 regular  }
	{ gap_4_load int 24 regular  }
	{ gap_5_load int 24 regular  }
	{ gap_6_load int 24 regular  }
	{ gap_7_load int 24 regular  }
	{ gap_8_load int 24 regular  }
	{ gap_9_load int 24 regular  }
	{ gap_10_load int 24 regular  }
	{ gap_11_load int 24 regular  }
	{ gap_12_load int 24 regular  }
	{ gap_13_load int 24 regular  }
	{ gap_14_load int 24 regular  }
	{ gap_15_load int 24 regular  }
	{ gap_16_load int 24 regular  }
	{ gap_17_load int 24 regular  }
	{ gap_18_load int 24 regular  }
	{ gap_19_load int 24 regular  }
	{ gap_20_load int 24 regular  }
	{ gap_21_load int 24 regular  }
	{ gap_22_load int 24 regular  }
	{ gap_23_load int 24 regular  }
	{ gap_24_load int 24 regular  }
	{ gap_25_load int 24 regular  }
	{ gap_26_load int 24 regular  }
	{ gap_27_load int 24 regular  }
	{ gap_28_load int 24 regular  }
	{ gap_29_load int 24 regular  }
	{ gap_30_load int 24 regular  }
	{ gap_31_load int 24 regular  }
	{ gap_32_load int 24 regular  }
	{ gap_33_load int 24 regular  }
	{ gap_34_load int 24 regular  }
	{ gap_35_load int 24 regular  }
	{ gap_36_load int 24 regular  }
	{ gap_37_load int 24 regular  }
	{ gap_38_load int 24 regular  }
	{ gap_39_load int 24 regular  }
	{ gap_40_load int 24 regular  }
	{ gap_41_load int 24 regular  }
	{ gap_42_load int 24 regular  }
	{ gap_43_load int 24 regular  }
	{ gap_44_load int 24 regular  }
	{ gap_45_load int 24 regular  }
	{ gap_46_load int 24 regular  }
	{ gap_47_load int 24 regular  }
	{ gap_48_load int 24 regular  }
	{ gap_49_load int 24 regular  }
	{ gap_50_load int 24 regular  }
	{ gap_51_load int 24 regular  }
	{ gap_52_load int 24 regular  }
	{ gap_53_load int 24 regular  }
	{ gap_54_load int 24 regular  }
	{ gap_55_load int 24 regular  }
	{ gap_56_load int 24 regular  }
	{ gap_57_load int 24 regular  }
	{ gap_58_load int 24 regular  }
	{ gap_59_load int 24 regular  }
	{ gap_60_load int 24 regular  }
	{ gap_61_load int 24 regular  }
	{ gap_62_load int 24 regular  }
	{ gap_63_load int 24 regular  }
	{ dense1_6465_out int 16 regular {pointer 1}  }
	{ dense1_6363_out int 16 regular {pointer 1}  }
	{ dense1_6261_out int 16 regular {pointer 1}  }
	{ dense1_6159_out int 16 regular {pointer 1}  }
	{ dense1_6057_out int 16 regular {pointer 1}  }
	{ dense1_5955_out int 16 regular {pointer 1}  }
	{ dense1_5853_out int 16 regular {pointer 1}  }
	{ dense1_5751_out int 16 regular {pointer 1}  }
	{ dense1_5649_out int 16 regular {pointer 1}  }
	{ dense1_5547_out int 16 regular {pointer 1}  }
	{ dense1_5445_out int 16 regular {pointer 1}  }
	{ dense1_5343_out int 16 regular {pointer 1}  }
	{ dense1_5241_out int 16 regular {pointer 1}  }
	{ dense1_5139_out int 16 regular {pointer 1}  }
	{ dense1_5037_out int 16 regular {pointer 1}  }
	{ dense1_4935_out int 16 regular {pointer 1}  }
	{ dense1_4833_out int 16 regular {pointer 1}  }
	{ dense1_4731_out int 16 regular {pointer 1}  }
	{ dense1_4629_out int 16 regular {pointer 1}  }
	{ dense1_4527_out int 16 regular {pointer 1}  }
	{ dense1_4425_out int 16 regular {pointer 1}  }
	{ dense1_4323_out int 16 regular {pointer 1}  }
	{ dense1_4221_out int 16 regular {pointer 1}  }
	{ dense1_4119_out int 16 regular {pointer 1}  }
	{ dense1_4017_out int 16 regular {pointer 1}  }
	{ dense1_3915_out int 16 regular {pointer 1}  }
	{ dense1_3813_out int 16 regular {pointer 1}  }
	{ dense1_3711_out int 16 regular {pointer 1}  }
	{ dense1_369_out int 16 regular {pointer 1}  }
	{ dense1_357_out int 16 regular {pointer 1}  }
	{ dense1_345_out int 16 regular {pointer 1}  }
	{ dense1_333_out int 16 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gap_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_1_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_2_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_3_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_4_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_5_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_6_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_7_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_8_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_9_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_10_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_11_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_12_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_13_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_14_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_15_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_16_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_17_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_18_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_19_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_20_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_21_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_22_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_23_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_24_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_25_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_26_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_27_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_28_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_29_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_30_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_31_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_32_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_33_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_34_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_35_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_36_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_37_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_38_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_39_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_40_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_41_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_42_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_43_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_44_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_45_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_46_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_47_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_48_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_49_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_50_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_51_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_52_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_53_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_54_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_55_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_56_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_57_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_58_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_59_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_60_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_61_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_62_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "gap_63_load", "interface" : "wire", "bitwidth" : 24, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6465_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_6363_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_6261_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_6159_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_6057_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5955_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5853_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5751_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5649_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5547_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5445_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5343_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5241_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5139_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_5037_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4935_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4833_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4731_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4629_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4527_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4425_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4323_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4221_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4119_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_4017_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_3915_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_3813_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_3711_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_369_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_357_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_345_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "dense1_333_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 134
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ gap_load sc_in sc_lv 24 signal 0 } 
	{ gap_1_load sc_in sc_lv 24 signal 1 } 
	{ gap_2_load sc_in sc_lv 24 signal 2 } 
	{ gap_3_load sc_in sc_lv 24 signal 3 } 
	{ gap_4_load sc_in sc_lv 24 signal 4 } 
	{ gap_5_load sc_in sc_lv 24 signal 5 } 
	{ gap_6_load sc_in sc_lv 24 signal 6 } 
	{ gap_7_load sc_in sc_lv 24 signal 7 } 
	{ gap_8_load sc_in sc_lv 24 signal 8 } 
	{ gap_9_load sc_in sc_lv 24 signal 9 } 
	{ gap_10_load sc_in sc_lv 24 signal 10 } 
	{ gap_11_load sc_in sc_lv 24 signal 11 } 
	{ gap_12_load sc_in sc_lv 24 signal 12 } 
	{ gap_13_load sc_in sc_lv 24 signal 13 } 
	{ gap_14_load sc_in sc_lv 24 signal 14 } 
	{ gap_15_load sc_in sc_lv 24 signal 15 } 
	{ gap_16_load sc_in sc_lv 24 signal 16 } 
	{ gap_17_load sc_in sc_lv 24 signal 17 } 
	{ gap_18_load sc_in sc_lv 24 signal 18 } 
	{ gap_19_load sc_in sc_lv 24 signal 19 } 
	{ gap_20_load sc_in sc_lv 24 signal 20 } 
	{ gap_21_load sc_in sc_lv 24 signal 21 } 
	{ gap_22_load sc_in sc_lv 24 signal 22 } 
	{ gap_23_load sc_in sc_lv 24 signal 23 } 
	{ gap_24_load sc_in sc_lv 24 signal 24 } 
	{ gap_25_load sc_in sc_lv 24 signal 25 } 
	{ gap_26_load sc_in sc_lv 24 signal 26 } 
	{ gap_27_load sc_in sc_lv 24 signal 27 } 
	{ gap_28_load sc_in sc_lv 24 signal 28 } 
	{ gap_29_load sc_in sc_lv 24 signal 29 } 
	{ gap_30_load sc_in sc_lv 24 signal 30 } 
	{ gap_31_load sc_in sc_lv 24 signal 31 } 
	{ gap_32_load sc_in sc_lv 24 signal 32 } 
	{ gap_33_load sc_in sc_lv 24 signal 33 } 
	{ gap_34_load sc_in sc_lv 24 signal 34 } 
	{ gap_35_load sc_in sc_lv 24 signal 35 } 
	{ gap_36_load sc_in sc_lv 24 signal 36 } 
	{ gap_37_load sc_in sc_lv 24 signal 37 } 
	{ gap_38_load sc_in sc_lv 24 signal 38 } 
	{ gap_39_load sc_in sc_lv 24 signal 39 } 
	{ gap_40_load sc_in sc_lv 24 signal 40 } 
	{ gap_41_load sc_in sc_lv 24 signal 41 } 
	{ gap_42_load sc_in sc_lv 24 signal 42 } 
	{ gap_43_load sc_in sc_lv 24 signal 43 } 
	{ gap_44_load sc_in sc_lv 24 signal 44 } 
	{ gap_45_load sc_in sc_lv 24 signal 45 } 
	{ gap_46_load sc_in sc_lv 24 signal 46 } 
	{ gap_47_load sc_in sc_lv 24 signal 47 } 
	{ gap_48_load sc_in sc_lv 24 signal 48 } 
	{ gap_49_load sc_in sc_lv 24 signal 49 } 
	{ gap_50_load sc_in sc_lv 24 signal 50 } 
	{ gap_51_load sc_in sc_lv 24 signal 51 } 
	{ gap_52_load sc_in sc_lv 24 signal 52 } 
	{ gap_53_load sc_in sc_lv 24 signal 53 } 
	{ gap_54_load sc_in sc_lv 24 signal 54 } 
	{ gap_55_load sc_in sc_lv 24 signal 55 } 
	{ gap_56_load sc_in sc_lv 24 signal 56 } 
	{ gap_57_load sc_in sc_lv 24 signal 57 } 
	{ gap_58_load sc_in sc_lv 24 signal 58 } 
	{ gap_59_load sc_in sc_lv 24 signal 59 } 
	{ gap_60_load sc_in sc_lv 24 signal 60 } 
	{ gap_61_load sc_in sc_lv 24 signal 61 } 
	{ gap_62_load sc_in sc_lv 24 signal 62 } 
	{ gap_63_load sc_in sc_lv 24 signal 63 } 
	{ dense1_6465_out sc_out sc_lv 16 signal 64 } 
	{ dense1_6465_out_ap_vld sc_out sc_logic 1 outvld 64 } 
	{ dense1_6363_out sc_out sc_lv 16 signal 65 } 
	{ dense1_6363_out_ap_vld sc_out sc_logic 1 outvld 65 } 
	{ dense1_6261_out sc_out sc_lv 16 signal 66 } 
	{ dense1_6261_out_ap_vld sc_out sc_logic 1 outvld 66 } 
	{ dense1_6159_out sc_out sc_lv 16 signal 67 } 
	{ dense1_6159_out_ap_vld sc_out sc_logic 1 outvld 67 } 
	{ dense1_6057_out sc_out sc_lv 16 signal 68 } 
	{ dense1_6057_out_ap_vld sc_out sc_logic 1 outvld 68 } 
	{ dense1_5955_out sc_out sc_lv 16 signal 69 } 
	{ dense1_5955_out_ap_vld sc_out sc_logic 1 outvld 69 } 
	{ dense1_5853_out sc_out sc_lv 16 signal 70 } 
	{ dense1_5853_out_ap_vld sc_out sc_logic 1 outvld 70 } 
	{ dense1_5751_out sc_out sc_lv 16 signal 71 } 
	{ dense1_5751_out_ap_vld sc_out sc_logic 1 outvld 71 } 
	{ dense1_5649_out sc_out sc_lv 16 signal 72 } 
	{ dense1_5649_out_ap_vld sc_out sc_logic 1 outvld 72 } 
	{ dense1_5547_out sc_out sc_lv 16 signal 73 } 
	{ dense1_5547_out_ap_vld sc_out sc_logic 1 outvld 73 } 
	{ dense1_5445_out sc_out sc_lv 16 signal 74 } 
	{ dense1_5445_out_ap_vld sc_out sc_logic 1 outvld 74 } 
	{ dense1_5343_out sc_out sc_lv 16 signal 75 } 
	{ dense1_5343_out_ap_vld sc_out sc_logic 1 outvld 75 } 
	{ dense1_5241_out sc_out sc_lv 16 signal 76 } 
	{ dense1_5241_out_ap_vld sc_out sc_logic 1 outvld 76 } 
	{ dense1_5139_out sc_out sc_lv 16 signal 77 } 
	{ dense1_5139_out_ap_vld sc_out sc_logic 1 outvld 77 } 
	{ dense1_5037_out sc_out sc_lv 16 signal 78 } 
	{ dense1_5037_out_ap_vld sc_out sc_logic 1 outvld 78 } 
	{ dense1_4935_out sc_out sc_lv 16 signal 79 } 
	{ dense1_4935_out_ap_vld sc_out sc_logic 1 outvld 79 } 
	{ dense1_4833_out sc_out sc_lv 16 signal 80 } 
	{ dense1_4833_out_ap_vld sc_out sc_logic 1 outvld 80 } 
	{ dense1_4731_out sc_out sc_lv 16 signal 81 } 
	{ dense1_4731_out_ap_vld sc_out sc_logic 1 outvld 81 } 
	{ dense1_4629_out sc_out sc_lv 16 signal 82 } 
	{ dense1_4629_out_ap_vld sc_out sc_logic 1 outvld 82 } 
	{ dense1_4527_out sc_out sc_lv 16 signal 83 } 
	{ dense1_4527_out_ap_vld sc_out sc_logic 1 outvld 83 } 
	{ dense1_4425_out sc_out sc_lv 16 signal 84 } 
	{ dense1_4425_out_ap_vld sc_out sc_logic 1 outvld 84 } 
	{ dense1_4323_out sc_out sc_lv 16 signal 85 } 
	{ dense1_4323_out_ap_vld sc_out sc_logic 1 outvld 85 } 
	{ dense1_4221_out sc_out sc_lv 16 signal 86 } 
	{ dense1_4221_out_ap_vld sc_out sc_logic 1 outvld 86 } 
	{ dense1_4119_out sc_out sc_lv 16 signal 87 } 
	{ dense1_4119_out_ap_vld sc_out sc_logic 1 outvld 87 } 
	{ dense1_4017_out sc_out sc_lv 16 signal 88 } 
	{ dense1_4017_out_ap_vld sc_out sc_logic 1 outvld 88 } 
	{ dense1_3915_out sc_out sc_lv 16 signal 89 } 
	{ dense1_3915_out_ap_vld sc_out sc_logic 1 outvld 89 } 
	{ dense1_3813_out sc_out sc_lv 16 signal 90 } 
	{ dense1_3813_out_ap_vld sc_out sc_logic 1 outvld 90 } 
	{ dense1_3711_out sc_out sc_lv 16 signal 91 } 
	{ dense1_3711_out_ap_vld sc_out sc_logic 1 outvld 91 } 
	{ dense1_369_out sc_out sc_lv 16 signal 92 } 
	{ dense1_369_out_ap_vld sc_out sc_logic 1 outvld 92 } 
	{ dense1_357_out sc_out sc_lv 16 signal 93 } 
	{ dense1_357_out_ap_vld sc_out sc_logic 1 outvld 93 } 
	{ dense1_345_out sc_out sc_lv 16 signal 94 } 
	{ dense1_345_out_ap_vld sc_out sc_logic 1 outvld 94 } 
	{ dense1_333_out sc_out sc_lv 16 signal 95 } 
	{ dense1_333_out_ap_vld sc_out sc_logic 1 outvld 95 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "gap_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_load", "role": "default" }} , 
 	{ "name": "gap_1_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_1_load", "role": "default" }} , 
 	{ "name": "gap_2_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_2_load", "role": "default" }} , 
 	{ "name": "gap_3_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_3_load", "role": "default" }} , 
 	{ "name": "gap_4_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_4_load", "role": "default" }} , 
 	{ "name": "gap_5_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_5_load", "role": "default" }} , 
 	{ "name": "gap_6_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_6_load", "role": "default" }} , 
 	{ "name": "gap_7_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_7_load", "role": "default" }} , 
 	{ "name": "gap_8_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_8_load", "role": "default" }} , 
 	{ "name": "gap_9_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_9_load", "role": "default" }} , 
 	{ "name": "gap_10_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_10_load", "role": "default" }} , 
 	{ "name": "gap_11_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_11_load", "role": "default" }} , 
 	{ "name": "gap_12_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_12_load", "role": "default" }} , 
 	{ "name": "gap_13_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_13_load", "role": "default" }} , 
 	{ "name": "gap_14_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_14_load", "role": "default" }} , 
 	{ "name": "gap_15_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_15_load", "role": "default" }} , 
 	{ "name": "gap_16_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_16_load", "role": "default" }} , 
 	{ "name": "gap_17_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_17_load", "role": "default" }} , 
 	{ "name": "gap_18_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_18_load", "role": "default" }} , 
 	{ "name": "gap_19_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_19_load", "role": "default" }} , 
 	{ "name": "gap_20_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_20_load", "role": "default" }} , 
 	{ "name": "gap_21_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_21_load", "role": "default" }} , 
 	{ "name": "gap_22_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_22_load", "role": "default" }} , 
 	{ "name": "gap_23_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_23_load", "role": "default" }} , 
 	{ "name": "gap_24_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_24_load", "role": "default" }} , 
 	{ "name": "gap_25_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_25_load", "role": "default" }} , 
 	{ "name": "gap_26_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_26_load", "role": "default" }} , 
 	{ "name": "gap_27_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_27_load", "role": "default" }} , 
 	{ "name": "gap_28_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_28_load", "role": "default" }} , 
 	{ "name": "gap_29_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_29_load", "role": "default" }} , 
 	{ "name": "gap_30_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_30_load", "role": "default" }} , 
 	{ "name": "gap_31_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_31_load", "role": "default" }} , 
 	{ "name": "gap_32_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_32_load", "role": "default" }} , 
 	{ "name": "gap_33_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_33_load", "role": "default" }} , 
 	{ "name": "gap_34_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_34_load", "role": "default" }} , 
 	{ "name": "gap_35_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_35_load", "role": "default" }} , 
 	{ "name": "gap_36_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_36_load", "role": "default" }} , 
 	{ "name": "gap_37_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_37_load", "role": "default" }} , 
 	{ "name": "gap_38_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_38_load", "role": "default" }} , 
 	{ "name": "gap_39_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_39_load", "role": "default" }} , 
 	{ "name": "gap_40_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_40_load", "role": "default" }} , 
 	{ "name": "gap_41_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_41_load", "role": "default" }} , 
 	{ "name": "gap_42_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_42_load", "role": "default" }} , 
 	{ "name": "gap_43_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_43_load", "role": "default" }} , 
 	{ "name": "gap_44_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_44_load", "role": "default" }} , 
 	{ "name": "gap_45_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_45_load", "role": "default" }} , 
 	{ "name": "gap_46_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_46_load", "role": "default" }} , 
 	{ "name": "gap_47_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_47_load", "role": "default" }} , 
 	{ "name": "gap_48_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_48_load", "role": "default" }} , 
 	{ "name": "gap_49_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_49_load", "role": "default" }} , 
 	{ "name": "gap_50_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_50_load", "role": "default" }} , 
 	{ "name": "gap_51_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_51_load", "role": "default" }} , 
 	{ "name": "gap_52_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_52_load", "role": "default" }} , 
 	{ "name": "gap_53_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_53_load", "role": "default" }} , 
 	{ "name": "gap_54_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_54_load", "role": "default" }} , 
 	{ "name": "gap_55_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_55_load", "role": "default" }} , 
 	{ "name": "gap_56_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_56_load", "role": "default" }} , 
 	{ "name": "gap_57_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_57_load", "role": "default" }} , 
 	{ "name": "gap_58_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_58_load", "role": "default" }} , 
 	{ "name": "gap_59_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_59_load", "role": "default" }} , 
 	{ "name": "gap_60_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_60_load", "role": "default" }} , 
 	{ "name": "gap_61_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_61_load", "role": "default" }} , 
 	{ "name": "gap_62_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_62_load", "role": "default" }} , 
 	{ "name": "gap_63_load", "direction": "in", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "gap_63_load", "role": "default" }} , 
 	{ "name": "dense1_6465_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6465_out", "role": "default" }} , 
 	{ "name": "dense1_6465_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_6465_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_6363_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6363_out", "role": "default" }} , 
 	{ "name": "dense1_6363_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_6363_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_6261_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6261_out", "role": "default" }} , 
 	{ "name": "dense1_6261_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_6261_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_6159_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6159_out", "role": "default" }} , 
 	{ "name": "dense1_6159_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_6159_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_6057_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6057_out", "role": "default" }} , 
 	{ "name": "dense1_6057_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_6057_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5955_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5955_out", "role": "default" }} , 
 	{ "name": "dense1_5955_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5955_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5853_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5853_out", "role": "default" }} , 
 	{ "name": "dense1_5853_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5853_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5751_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5751_out", "role": "default" }} , 
 	{ "name": "dense1_5751_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5751_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5649_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5649_out", "role": "default" }} , 
 	{ "name": "dense1_5649_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5649_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5547_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5547_out", "role": "default" }} , 
 	{ "name": "dense1_5547_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5547_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5445_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5445_out", "role": "default" }} , 
 	{ "name": "dense1_5445_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5445_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5343_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5343_out", "role": "default" }} , 
 	{ "name": "dense1_5343_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5343_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5241_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5241_out", "role": "default" }} , 
 	{ "name": "dense1_5241_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5241_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5139_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5139_out", "role": "default" }} , 
 	{ "name": "dense1_5139_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5139_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_5037_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5037_out", "role": "default" }} , 
 	{ "name": "dense1_5037_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_5037_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4935_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4935_out", "role": "default" }} , 
 	{ "name": "dense1_4935_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4935_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4833_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4833_out", "role": "default" }} , 
 	{ "name": "dense1_4833_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4833_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4731_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4731_out", "role": "default" }} , 
 	{ "name": "dense1_4731_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4731_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4629_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4629_out", "role": "default" }} , 
 	{ "name": "dense1_4629_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4629_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4527_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4527_out", "role": "default" }} , 
 	{ "name": "dense1_4527_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4527_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4425_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4425_out", "role": "default" }} , 
 	{ "name": "dense1_4425_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4425_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4323_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4323_out", "role": "default" }} , 
 	{ "name": "dense1_4323_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4323_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4221_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4221_out", "role": "default" }} , 
 	{ "name": "dense1_4221_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4221_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4119_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4119_out", "role": "default" }} , 
 	{ "name": "dense1_4119_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4119_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_4017_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4017_out", "role": "default" }} , 
 	{ "name": "dense1_4017_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_4017_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_3915_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3915_out", "role": "default" }} , 
 	{ "name": "dense1_3915_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_3915_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_3813_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3813_out", "role": "default" }} , 
 	{ "name": "dense1_3813_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_3813_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_3711_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3711_out", "role": "default" }} , 
 	{ "name": "dense1_3711_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_3711_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_369_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_369_out", "role": "default" }} , 
 	{ "name": "dense1_369_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_369_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_357_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_357_out", "role": "default" }} , 
 	{ "name": "dense1_357_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_357_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_345_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_345_out", "role": "default" }} , 
 	{ "name": "dense1_345_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_345_out", "role": "ap_vld" }} , 
 	{ "name": "dense1_333_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_333_out", "role": "default" }} , 
 	{ "name": "dense1_333_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "dense1_333_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6 {
		gap_load {Type I LastRead 0 FirstWrite -1}
		gap_1_load {Type I LastRead 0 FirstWrite -1}
		gap_2_load {Type I LastRead 0 FirstWrite -1}
		gap_3_load {Type I LastRead 0 FirstWrite -1}
		gap_4_load {Type I LastRead 0 FirstWrite -1}
		gap_5_load {Type I LastRead 0 FirstWrite -1}
		gap_6_load {Type I LastRead 0 FirstWrite -1}
		gap_7_load {Type I LastRead 0 FirstWrite -1}
		gap_8_load {Type I LastRead 0 FirstWrite -1}
		gap_9_load {Type I LastRead 0 FirstWrite -1}
		gap_10_load {Type I LastRead 0 FirstWrite -1}
		gap_11_load {Type I LastRead 0 FirstWrite -1}
		gap_12_load {Type I LastRead 0 FirstWrite -1}
		gap_13_load {Type I LastRead 0 FirstWrite -1}
		gap_14_load {Type I LastRead 0 FirstWrite -1}
		gap_15_load {Type I LastRead 0 FirstWrite -1}
		gap_16_load {Type I LastRead 0 FirstWrite -1}
		gap_17_load {Type I LastRead 0 FirstWrite -1}
		gap_18_load {Type I LastRead 0 FirstWrite -1}
		gap_19_load {Type I LastRead 0 FirstWrite -1}
		gap_20_load {Type I LastRead 0 FirstWrite -1}
		gap_21_load {Type I LastRead 0 FirstWrite -1}
		gap_22_load {Type I LastRead 0 FirstWrite -1}
		gap_23_load {Type I LastRead 0 FirstWrite -1}
		gap_24_load {Type I LastRead 0 FirstWrite -1}
		gap_25_load {Type I LastRead 0 FirstWrite -1}
		gap_26_load {Type I LastRead 0 FirstWrite -1}
		gap_27_load {Type I LastRead 0 FirstWrite -1}
		gap_28_load {Type I LastRead 0 FirstWrite -1}
		gap_29_load {Type I LastRead 0 FirstWrite -1}
		gap_30_load {Type I LastRead 0 FirstWrite -1}
		gap_31_load {Type I LastRead 0 FirstWrite -1}
		gap_32_load {Type I LastRead 0 FirstWrite -1}
		gap_33_load {Type I LastRead 0 FirstWrite -1}
		gap_34_load {Type I LastRead 0 FirstWrite -1}
		gap_35_load {Type I LastRead 0 FirstWrite -1}
		gap_36_load {Type I LastRead 0 FirstWrite -1}
		gap_37_load {Type I LastRead 0 FirstWrite -1}
		gap_38_load {Type I LastRead 0 FirstWrite -1}
		gap_39_load {Type I LastRead 0 FirstWrite -1}
		gap_40_load {Type I LastRead 0 FirstWrite -1}
		gap_41_load {Type I LastRead 0 FirstWrite -1}
		gap_42_load {Type I LastRead 0 FirstWrite -1}
		gap_43_load {Type I LastRead 0 FirstWrite -1}
		gap_44_load {Type I LastRead 0 FirstWrite -1}
		gap_45_load {Type I LastRead 0 FirstWrite -1}
		gap_46_load {Type I LastRead 0 FirstWrite -1}
		gap_47_load {Type I LastRead 0 FirstWrite -1}
		gap_48_load {Type I LastRead 0 FirstWrite -1}
		gap_49_load {Type I LastRead 0 FirstWrite -1}
		gap_50_load {Type I LastRead 0 FirstWrite -1}
		gap_51_load {Type I LastRead 0 FirstWrite -1}
		gap_52_load {Type I LastRead 0 FirstWrite -1}
		gap_53_load {Type I LastRead 0 FirstWrite -1}
		gap_54_load {Type I LastRead 0 FirstWrite -1}
		gap_55_load {Type I LastRead 0 FirstWrite -1}
		gap_56_load {Type I LastRead 0 FirstWrite -1}
		gap_57_load {Type I LastRead 0 FirstWrite -1}
		gap_58_load {Type I LastRead 0 FirstWrite -1}
		gap_59_load {Type I LastRead 0 FirstWrite -1}
		gap_60_load {Type I LastRead 0 FirstWrite -1}
		gap_61_load {Type I LastRead 0 FirstWrite -1}
		gap_62_load {Type I LastRead 0 FirstWrite -1}
		gap_63_load {Type I LastRead 0 FirstWrite -1}
		dense1_6465_out {Type O LastRead -1 FirstWrite 6}
		dense1_6363_out {Type O LastRead -1 FirstWrite 6}
		dense1_6261_out {Type O LastRead -1 FirstWrite 6}
		dense1_6159_out {Type O LastRead -1 FirstWrite 6}
		dense1_6057_out {Type O LastRead -1 FirstWrite 6}
		dense1_5955_out {Type O LastRead -1 FirstWrite 6}
		dense1_5853_out {Type O LastRead -1 FirstWrite 6}
		dense1_5751_out {Type O LastRead -1 FirstWrite 6}
		dense1_5649_out {Type O LastRead -1 FirstWrite 6}
		dense1_5547_out {Type O LastRead -1 FirstWrite 6}
		dense1_5445_out {Type O LastRead -1 FirstWrite 6}
		dense1_5343_out {Type O LastRead -1 FirstWrite 6}
		dense1_5241_out {Type O LastRead -1 FirstWrite 6}
		dense1_5139_out {Type O LastRead -1 FirstWrite 6}
		dense1_5037_out {Type O LastRead -1 FirstWrite 6}
		dense1_4935_out {Type O LastRead -1 FirstWrite 6}
		dense1_4833_out {Type O LastRead -1 FirstWrite 6}
		dense1_4731_out {Type O LastRead -1 FirstWrite 6}
		dense1_4629_out {Type O LastRead -1 FirstWrite 6}
		dense1_4527_out {Type O LastRead -1 FirstWrite 6}
		dense1_4425_out {Type O LastRead -1 FirstWrite 6}
		dense1_4323_out {Type O LastRead -1 FirstWrite 6}
		dense1_4221_out {Type O LastRead -1 FirstWrite 6}
		dense1_4119_out {Type O LastRead -1 FirstWrite 6}
		dense1_4017_out {Type O LastRead -1 FirstWrite 6}
		dense1_3915_out {Type O LastRead -1 FirstWrite 6}
		dense1_3813_out {Type O LastRead -1 FirstWrite 6}
		dense1_3711_out {Type O LastRead -1 FirstWrite 6}
		dense1_369_out {Type O LastRead -1 FirstWrite 6}
		dense1_357_out {Type O LastRead -1 FirstWrite 6}
		dense1_345_out {Type O LastRead -1 FirstWrite 6}
		dense1_333_out {Type O LastRead -1 FirstWrite 6}
		weights_FC1_B {Type I LastRead -1 FirstWrite -1}
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "2056", "Max" : "2056"}
	, {"Name" : "Interval", "Min" : "2049", "Max" : "2049"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	gap_load { ap_none {  { gap_load in_data 0 24 } } }
	gap_1_load { ap_none {  { gap_1_load in_data 0 24 } } }
	gap_2_load { ap_none {  { gap_2_load in_data 0 24 } } }
	gap_3_load { ap_none {  { gap_3_load in_data 0 24 } } }
	gap_4_load { ap_none {  { gap_4_load in_data 0 24 } } }
	gap_5_load { ap_none {  { gap_5_load in_data 0 24 } } }
	gap_6_load { ap_none {  { gap_6_load in_data 0 24 } } }
	gap_7_load { ap_none {  { gap_7_load in_data 0 24 } } }
	gap_8_load { ap_none {  { gap_8_load in_data 0 24 } } }
	gap_9_load { ap_none {  { gap_9_load in_data 0 24 } } }
	gap_10_load { ap_none {  { gap_10_load in_data 0 24 } } }
	gap_11_load { ap_none {  { gap_11_load in_data 0 24 } } }
	gap_12_load { ap_none {  { gap_12_load in_data 0 24 } } }
	gap_13_load { ap_none {  { gap_13_load in_data 0 24 } } }
	gap_14_load { ap_none {  { gap_14_load in_data 0 24 } } }
	gap_15_load { ap_none {  { gap_15_load in_data 0 24 } } }
	gap_16_load { ap_none {  { gap_16_load in_data 0 24 } } }
	gap_17_load { ap_none {  { gap_17_load in_data 0 24 } } }
	gap_18_load { ap_none {  { gap_18_load in_data 0 24 } } }
	gap_19_load { ap_none {  { gap_19_load in_data 0 24 } } }
	gap_20_load { ap_none {  { gap_20_load in_data 0 24 } } }
	gap_21_load { ap_none {  { gap_21_load in_data 0 24 } } }
	gap_22_load { ap_none {  { gap_22_load in_data 0 24 } } }
	gap_23_load { ap_none {  { gap_23_load in_data 0 24 } } }
	gap_24_load { ap_none {  { gap_24_load in_data 0 24 } } }
	gap_25_load { ap_none {  { gap_25_load in_data 0 24 } } }
	gap_26_load { ap_none {  { gap_26_load in_data 0 24 } } }
	gap_27_load { ap_none {  { gap_27_load in_data 0 24 } } }
	gap_28_load { ap_none {  { gap_28_load in_data 0 24 } } }
	gap_29_load { ap_none {  { gap_29_load in_data 0 24 } } }
	gap_30_load { ap_none {  { gap_30_load in_data 0 24 } } }
	gap_31_load { ap_none {  { gap_31_load in_data 0 24 } } }
	gap_32_load { ap_none {  { gap_32_load in_data 0 24 } } }
	gap_33_load { ap_none {  { gap_33_load in_data 0 24 } } }
	gap_34_load { ap_none {  { gap_34_load in_data 0 24 } } }
	gap_35_load { ap_none {  { gap_35_load in_data 0 24 } } }
	gap_36_load { ap_none {  { gap_36_load in_data 0 24 } } }
	gap_37_load { ap_none {  { gap_37_load in_data 0 24 } } }
	gap_38_load { ap_none {  { gap_38_load in_data 0 24 } } }
	gap_39_load { ap_none {  { gap_39_load in_data 0 24 } } }
	gap_40_load { ap_none {  { gap_40_load in_data 0 24 } } }
	gap_41_load { ap_none {  { gap_41_load in_data 0 24 } } }
	gap_42_load { ap_none {  { gap_42_load in_data 0 24 } } }
	gap_43_load { ap_none {  { gap_43_load in_data 0 24 } } }
	gap_44_load { ap_none {  { gap_44_load in_data 0 24 } } }
	gap_45_load { ap_none {  { gap_45_load in_data 0 24 } } }
	gap_46_load { ap_none {  { gap_46_load in_data 0 24 } } }
	gap_47_load { ap_none {  { gap_47_load in_data 0 24 } } }
	gap_48_load { ap_none {  { gap_48_load in_data 0 24 } } }
	gap_49_load { ap_none {  { gap_49_load in_data 0 24 } } }
	gap_50_load { ap_none {  { gap_50_load in_data 0 24 } } }
	gap_51_load { ap_none {  { gap_51_load in_data 0 24 } } }
	gap_52_load { ap_none {  { gap_52_load in_data 0 24 } } }
	gap_53_load { ap_none {  { gap_53_load in_data 0 24 } } }
	gap_54_load { ap_none {  { gap_54_load in_data 0 24 } } }
	gap_55_load { ap_none {  { gap_55_load in_data 0 24 } } }
	gap_56_load { ap_none {  { gap_56_load in_data 0 24 } } }
	gap_57_load { ap_none {  { gap_57_load in_data 0 24 } } }
	gap_58_load { ap_none {  { gap_58_load in_data 0 24 } } }
	gap_59_load { ap_none {  { gap_59_load in_data 0 24 } } }
	gap_60_load { ap_none {  { gap_60_load in_data 0 24 } } }
	gap_61_load { ap_none {  { gap_61_load in_data 0 24 } } }
	gap_62_load { ap_none {  { gap_62_load in_data 0 24 } } }
	gap_63_load { ap_none {  { gap_63_load in_data 0 24 } } }
	dense1_6465_out { ap_vld {  { dense1_6465_out out_data 1 16 }  { dense1_6465_out_ap_vld out_vld 1 1 } } }
	dense1_6363_out { ap_vld {  { dense1_6363_out out_data 1 16 }  { dense1_6363_out_ap_vld out_vld 1 1 } } }
	dense1_6261_out { ap_vld {  { dense1_6261_out out_data 1 16 }  { dense1_6261_out_ap_vld out_vld 1 1 } } }
	dense1_6159_out { ap_vld {  { dense1_6159_out out_data 1 16 }  { dense1_6159_out_ap_vld out_vld 1 1 } } }
	dense1_6057_out { ap_vld {  { dense1_6057_out out_data 1 16 }  { dense1_6057_out_ap_vld out_vld 1 1 } } }
	dense1_5955_out { ap_vld {  { dense1_5955_out out_data 1 16 }  { dense1_5955_out_ap_vld out_vld 1 1 } } }
	dense1_5853_out { ap_vld {  { dense1_5853_out out_data 1 16 }  { dense1_5853_out_ap_vld out_vld 1 1 } } }
	dense1_5751_out { ap_vld {  { dense1_5751_out out_data 1 16 }  { dense1_5751_out_ap_vld out_vld 1 1 } } }
	dense1_5649_out { ap_vld {  { dense1_5649_out out_data 1 16 }  { dense1_5649_out_ap_vld out_vld 1 1 } } }
	dense1_5547_out { ap_vld {  { dense1_5547_out out_data 1 16 }  { dense1_5547_out_ap_vld out_vld 1 1 } } }
	dense1_5445_out { ap_vld {  { dense1_5445_out out_data 1 16 }  { dense1_5445_out_ap_vld out_vld 1 1 } } }
	dense1_5343_out { ap_vld {  { dense1_5343_out out_data 1 16 }  { dense1_5343_out_ap_vld out_vld 1 1 } } }
	dense1_5241_out { ap_vld {  { dense1_5241_out out_data 1 16 }  { dense1_5241_out_ap_vld out_vld 1 1 } } }
	dense1_5139_out { ap_vld {  { dense1_5139_out out_data 1 16 }  { dense1_5139_out_ap_vld out_vld 1 1 } } }
	dense1_5037_out { ap_vld {  { dense1_5037_out out_data 1 16 }  { dense1_5037_out_ap_vld out_vld 1 1 } } }
	dense1_4935_out { ap_vld {  { dense1_4935_out out_data 1 16 }  { dense1_4935_out_ap_vld out_vld 1 1 } } }
	dense1_4833_out { ap_vld {  { dense1_4833_out out_data 1 16 }  { dense1_4833_out_ap_vld out_vld 1 1 } } }
	dense1_4731_out { ap_vld {  { dense1_4731_out out_data 1 16 }  { dense1_4731_out_ap_vld out_vld 1 1 } } }
	dense1_4629_out { ap_vld {  { dense1_4629_out out_data 1 16 }  { dense1_4629_out_ap_vld out_vld 1 1 } } }
	dense1_4527_out { ap_vld {  { dense1_4527_out out_data 1 16 }  { dense1_4527_out_ap_vld out_vld 1 1 } } }
	dense1_4425_out { ap_vld {  { dense1_4425_out out_data 1 16 }  { dense1_4425_out_ap_vld out_vld 1 1 } } }
	dense1_4323_out { ap_vld {  { dense1_4323_out out_data 1 16 }  { dense1_4323_out_ap_vld out_vld 1 1 } } }
	dense1_4221_out { ap_vld {  { dense1_4221_out out_data 1 16 }  { dense1_4221_out_ap_vld out_vld 1 1 } } }
	dense1_4119_out { ap_vld {  { dense1_4119_out out_data 1 16 }  { dense1_4119_out_ap_vld out_vld 1 1 } } }
	dense1_4017_out { ap_vld {  { dense1_4017_out out_data 1 16 }  { dense1_4017_out_ap_vld out_vld 1 1 } } }
	dense1_3915_out { ap_vld {  { dense1_3915_out out_data 1 16 }  { dense1_3915_out_ap_vld out_vld 1 1 } } }
	dense1_3813_out { ap_vld {  { dense1_3813_out out_data 1 16 }  { dense1_3813_out_ap_vld out_vld 1 1 } } }
	dense1_3711_out { ap_vld {  { dense1_3711_out out_data 1 16 }  { dense1_3711_out_ap_vld out_vld 1 1 } } }
	dense1_369_out { ap_vld {  { dense1_369_out out_data 1 16 }  { dense1_369_out_ap_vld out_vld 1 1 } } }
	dense1_357_out { ap_vld {  { dense1_357_out out_data 1 16 }  { dense1_357_out_ap_vld out_vld 1 1 } } }
	dense1_345_out { ap_vld {  { dense1_345_out out_data 1 16 }  { dense1_345_out_ap_vld out_vld 1 1 } } }
	dense1_333_out { ap_vld {  { dense1_333_out out_data 1 16 }  { dense1_333_out_ap_vld out_vld 1 1 } } }
}
