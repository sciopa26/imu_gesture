set moduleName gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6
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
set C_modelName {gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ sext_ln213 int 11 regular  }
	{ zext_ln216 int 11 regular  }
	{ gap_reload int 16 regular  }
	{ gap_1_reload int 16 regular  }
	{ gap_2_reload int 16 regular  }
	{ gap_3_reload int 16 regular  }
	{ gap_4_reload int 16 regular  }
	{ gap_5_reload int 16 regular  }
	{ gap_6_reload int 16 regular  }
	{ gap_7_reload int 16 regular  }
	{ gap_8_reload int 16 regular  }
	{ gap_9_reload int 16 regular  }
	{ gap_10_reload int 16 regular  }
	{ gap_11_reload int 16 regular  }
	{ gap_12_reload int 16 regular  }
	{ gap_13_reload int 16 regular  }
	{ gap_14_reload int 16 regular  }
	{ gap_15_reload int 16 regular  }
	{ gap_16_reload int 16 regular  }
	{ gap_17_reload int 16 regular  }
	{ gap_18_reload int 16 regular  }
	{ gap_19_reload int 16 regular  }
	{ gap_20_reload int 16 regular  }
	{ gap_21_reload int 16 regular  }
	{ gap_22_reload int 16 regular  }
	{ gap_23_reload int 16 regular  }
	{ gap_24_reload int 16 regular  }
	{ gap_25_reload int 16 regular  }
	{ gap_26_reload int 16 regular  }
	{ gap_27_reload int 16 regular  }
	{ gap_28_reload int 16 regular  }
	{ gap_29_reload int 16 regular  }
	{ gap_30_reload int 16 regular  }
	{ gap_31_reload int 16 regular  }
	{ gap_32_reload int 16 regular  }
	{ gap_33_reload int 16 regular  }
	{ gap_34_reload int 16 regular  }
	{ gap_35_reload int 16 regular  }
	{ gap_36_reload int 16 regular  }
	{ gap_37_reload int 16 regular  }
	{ gap_38_reload int 16 regular  }
	{ gap_39_reload int 16 regular  }
	{ gap_40_reload int 16 regular  }
	{ gap_41_reload int 16 regular  }
	{ gap_42_reload int 16 regular  }
	{ gap_43_reload int 16 regular  }
	{ gap_44_reload int 16 regular  }
	{ gap_45_reload int 16 regular  }
	{ gap_46_reload int 16 regular  }
	{ gap_47_reload int 16 regular  }
	{ gap_48_reload int 16 regular  }
	{ gap_49_reload int 16 regular  }
	{ gap_50_reload int 16 regular  }
	{ gap_51_reload int 16 regular  }
	{ gap_52_reload int 16 regular  }
	{ gap_53_reload int 16 regular  }
	{ gap_54_reload int 16 regular  }
	{ gap_55_reload int 16 regular  }
	{ gap_56_reload int 16 regular  }
	{ gap_57_reload int 16 regular  }
	{ gap_58_reload int 16 regular  }
	{ gap_59_reload int 16 regular  }
	{ gap_60_reload int 16 regular  }
	{ gap_61_reload int 16 regular  }
	{ gap_62_reload int 16 regular  }
	{ gap_63_reload int 16 regular  }
	{ phi_ln216_out int 24 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sext_ln213", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln216", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "gap_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_1_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_2_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_3_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_4_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_5_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_6_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_7_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_8_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_9_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_10_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_11_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_12_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_13_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_14_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_15_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_16_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_17_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_18_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_19_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_20_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_21_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_22_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_23_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_24_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_25_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_26_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_27_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_28_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_29_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_30_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_31_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_32_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_33_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_34_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_35_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_36_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_37_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_38_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_39_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_40_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_41_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_42_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_43_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_44_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_45_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_46_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_47_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_48_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_49_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_50_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_51_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_52_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_53_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_54_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_55_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_56_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_57_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_58_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_59_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_60_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_61_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_62_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "gap_63_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "phi_ln216_out", "interface" : "wire", "bitwidth" : 24, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 74
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ sext_ln213 sc_in sc_lv 11 signal 0 } 
	{ zext_ln216 sc_in sc_lv 11 signal 1 } 
	{ gap_reload sc_in sc_lv 16 signal 2 } 
	{ gap_1_reload sc_in sc_lv 16 signal 3 } 
	{ gap_2_reload sc_in sc_lv 16 signal 4 } 
	{ gap_3_reload sc_in sc_lv 16 signal 5 } 
	{ gap_4_reload sc_in sc_lv 16 signal 6 } 
	{ gap_5_reload sc_in sc_lv 16 signal 7 } 
	{ gap_6_reload sc_in sc_lv 16 signal 8 } 
	{ gap_7_reload sc_in sc_lv 16 signal 9 } 
	{ gap_8_reload sc_in sc_lv 16 signal 10 } 
	{ gap_9_reload sc_in sc_lv 16 signal 11 } 
	{ gap_10_reload sc_in sc_lv 16 signal 12 } 
	{ gap_11_reload sc_in sc_lv 16 signal 13 } 
	{ gap_12_reload sc_in sc_lv 16 signal 14 } 
	{ gap_13_reload sc_in sc_lv 16 signal 15 } 
	{ gap_14_reload sc_in sc_lv 16 signal 16 } 
	{ gap_15_reload sc_in sc_lv 16 signal 17 } 
	{ gap_16_reload sc_in sc_lv 16 signal 18 } 
	{ gap_17_reload sc_in sc_lv 16 signal 19 } 
	{ gap_18_reload sc_in sc_lv 16 signal 20 } 
	{ gap_19_reload sc_in sc_lv 16 signal 21 } 
	{ gap_20_reload sc_in sc_lv 16 signal 22 } 
	{ gap_21_reload sc_in sc_lv 16 signal 23 } 
	{ gap_22_reload sc_in sc_lv 16 signal 24 } 
	{ gap_23_reload sc_in sc_lv 16 signal 25 } 
	{ gap_24_reload sc_in sc_lv 16 signal 26 } 
	{ gap_25_reload sc_in sc_lv 16 signal 27 } 
	{ gap_26_reload sc_in sc_lv 16 signal 28 } 
	{ gap_27_reload sc_in sc_lv 16 signal 29 } 
	{ gap_28_reload sc_in sc_lv 16 signal 30 } 
	{ gap_29_reload sc_in sc_lv 16 signal 31 } 
	{ gap_30_reload sc_in sc_lv 16 signal 32 } 
	{ gap_31_reload sc_in sc_lv 16 signal 33 } 
	{ gap_32_reload sc_in sc_lv 16 signal 34 } 
	{ gap_33_reload sc_in sc_lv 16 signal 35 } 
	{ gap_34_reload sc_in sc_lv 16 signal 36 } 
	{ gap_35_reload sc_in sc_lv 16 signal 37 } 
	{ gap_36_reload sc_in sc_lv 16 signal 38 } 
	{ gap_37_reload sc_in sc_lv 16 signal 39 } 
	{ gap_38_reload sc_in sc_lv 16 signal 40 } 
	{ gap_39_reload sc_in sc_lv 16 signal 41 } 
	{ gap_40_reload sc_in sc_lv 16 signal 42 } 
	{ gap_41_reload sc_in sc_lv 16 signal 43 } 
	{ gap_42_reload sc_in sc_lv 16 signal 44 } 
	{ gap_43_reload sc_in sc_lv 16 signal 45 } 
	{ gap_44_reload sc_in sc_lv 16 signal 46 } 
	{ gap_45_reload sc_in sc_lv 16 signal 47 } 
	{ gap_46_reload sc_in sc_lv 16 signal 48 } 
	{ gap_47_reload sc_in sc_lv 16 signal 49 } 
	{ gap_48_reload sc_in sc_lv 16 signal 50 } 
	{ gap_49_reload sc_in sc_lv 16 signal 51 } 
	{ gap_50_reload sc_in sc_lv 16 signal 52 } 
	{ gap_51_reload sc_in sc_lv 16 signal 53 } 
	{ gap_52_reload sc_in sc_lv 16 signal 54 } 
	{ gap_53_reload sc_in sc_lv 16 signal 55 } 
	{ gap_54_reload sc_in sc_lv 16 signal 56 } 
	{ gap_55_reload sc_in sc_lv 16 signal 57 } 
	{ gap_56_reload sc_in sc_lv 16 signal 58 } 
	{ gap_57_reload sc_in sc_lv 16 signal 59 } 
	{ gap_58_reload sc_in sc_lv 16 signal 60 } 
	{ gap_59_reload sc_in sc_lv 16 signal 61 } 
	{ gap_60_reload sc_in sc_lv 16 signal 62 } 
	{ gap_61_reload sc_in sc_lv 16 signal 63 } 
	{ gap_62_reload sc_in sc_lv 16 signal 64 } 
	{ gap_63_reload sc_in sc_lv 16 signal 65 } 
	{ phi_ln216_out sc_out sc_lv 24 signal 66 } 
	{ phi_ln216_out_ap_vld sc_out sc_logic 1 outvld 66 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "sext_ln213", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "sext_ln213", "role": "default" }} , 
 	{ "name": "zext_ln216", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "zext_ln216", "role": "default" }} , 
 	{ "name": "gap_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_reload", "role": "default" }} , 
 	{ "name": "gap_1_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_1_reload", "role": "default" }} , 
 	{ "name": "gap_2_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_2_reload", "role": "default" }} , 
 	{ "name": "gap_3_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_3_reload", "role": "default" }} , 
 	{ "name": "gap_4_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_4_reload", "role": "default" }} , 
 	{ "name": "gap_5_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_5_reload", "role": "default" }} , 
 	{ "name": "gap_6_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_6_reload", "role": "default" }} , 
 	{ "name": "gap_7_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_7_reload", "role": "default" }} , 
 	{ "name": "gap_8_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_8_reload", "role": "default" }} , 
 	{ "name": "gap_9_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_9_reload", "role": "default" }} , 
 	{ "name": "gap_10_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_10_reload", "role": "default" }} , 
 	{ "name": "gap_11_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_11_reload", "role": "default" }} , 
 	{ "name": "gap_12_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_12_reload", "role": "default" }} , 
 	{ "name": "gap_13_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_13_reload", "role": "default" }} , 
 	{ "name": "gap_14_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_14_reload", "role": "default" }} , 
 	{ "name": "gap_15_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_15_reload", "role": "default" }} , 
 	{ "name": "gap_16_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_16_reload", "role": "default" }} , 
 	{ "name": "gap_17_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_17_reload", "role": "default" }} , 
 	{ "name": "gap_18_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_18_reload", "role": "default" }} , 
 	{ "name": "gap_19_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_19_reload", "role": "default" }} , 
 	{ "name": "gap_20_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_20_reload", "role": "default" }} , 
 	{ "name": "gap_21_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_21_reload", "role": "default" }} , 
 	{ "name": "gap_22_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_22_reload", "role": "default" }} , 
 	{ "name": "gap_23_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_23_reload", "role": "default" }} , 
 	{ "name": "gap_24_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_24_reload", "role": "default" }} , 
 	{ "name": "gap_25_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_25_reload", "role": "default" }} , 
 	{ "name": "gap_26_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_26_reload", "role": "default" }} , 
 	{ "name": "gap_27_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_27_reload", "role": "default" }} , 
 	{ "name": "gap_28_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_28_reload", "role": "default" }} , 
 	{ "name": "gap_29_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_29_reload", "role": "default" }} , 
 	{ "name": "gap_30_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_30_reload", "role": "default" }} , 
 	{ "name": "gap_31_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_31_reload", "role": "default" }} , 
 	{ "name": "gap_32_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_32_reload", "role": "default" }} , 
 	{ "name": "gap_33_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_33_reload", "role": "default" }} , 
 	{ "name": "gap_34_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_34_reload", "role": "default" }} , 
 	{ "name": "gap_35_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_35_reload", "role": "default" }} , 
 	{ "name": "gap_36_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_36_reload", "role": "default" }} , 
 	{ "name": "gap_37_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_37_reload", "role": "default" }} , 
 	{ "name": "gap_38_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_38_reload", "role": "default" }} , 
 	{ "name": "gap_39_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_39_reload", "role": "default" }} , 
 	{ "name": "gap_40_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_40_reload", "role": "default" }} , 
 	{ "name": "gap_41_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_41_reload", "role": "default" }} , 
 	{ "name": "gap_42_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_42_reload", "role": "default" }} , 
 	{ "name": "gap_43_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_43_reload", "role": "default" }} , 
 	{ "name": "gap_44_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_44_reload", "role": "default" }} , 
 	{ "name": "gap_45_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_45_reload", "role": "default" }} , 
 	{ "name": "gap_46_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_46_reload", "role": "default" }} , 
 	{ "name": "gap_47_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_47_reload", "role": "default" }} , 
 	{ "name": "gap_48_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_48_reload", "role": "default" }} , 
 	{ "name": "gap_49_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_49_reload", "role": "default" }} , 
 	{ "name": "gap_50_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_50_reload", "role": "default" }} , 
 	{ "name": "gap_51_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_51_reload", "role": "default" }} , 
 	{ "name": "gap_52_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_52_reload", "role": "default" }} , 
 	{ "name": "gap_53_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_53_reload", "role": "default" }} , 
 	{ "name": "gap_54_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_54_reload", "role": "default" }} , 
 	{ "name": "gap_55_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_55_reload", "role": "default" }} , 
 	{ "name": "gap_56_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_56_reload", "role": "default" }} , 
 	{ "name": "gap_57_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_57_reload", "role": "default" }} , 
 	{ "name": "gap_58_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_58_reload", "role": "default" }} , 
 	{ "name": "gap_59_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_59_reload", "role": "default" }} , 
 	{ "name": "gap_60_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_60_reload", "role": "default" }} , 
 	{ "name": "gap_61_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_61_reload", "role": "default" }} , 
 	{ "name": "gap_62_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_62_reload", "role": "default" }} , 
 	{ "name": "gap_63_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gap_63_reload", "role": "default" }} , 
 	{ "name": "phi_ln216_out", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "phi_ln216_out", "role": "default" }} , 
 	{ "name": "phi_ln216_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "phi_ln216_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6 {
		sext_ln213 {Type I LastRead 0 FirstWrite -1}
		zext_ln216 {Type I LastRead 0 FirstWrite -1}
		gap_reload {Type I LastRead 0 FirstWrite -1}
		gap_1_reload {Type I LastRead 0 FirstWrite -1}
		gap_2_reload {Type I LastRead 0 FirstWrite -1}
		gap_3_reload {Type I LastRead 0 FirstWrite -1}
		gap_4_reload {Type I LastRead 0 FirstWrite -1}
		gap_5_reload {Type I LastRead 0 FirstWrite -1}
		gap_6_reload {Type I LastRead 0 FirstWrite -1}
		gap_7_reload {Type I LastRead 0 FirstWrite -1}
		gap_8_reload {Type I LastRead 0 FirstWrite -1}
		gap_9_reload {Type I LastRead 0 FirstWrite -1}
		gap_10_reload {Type I LastRead 0 FirstWrite -1}
		gap_11_reload {Type I LastRead 0 FirstWrite -1}
		gap_12_reload {Type I LastRead 0 FirstWrite -1}
		gap_13_reload {Type I LastRead 0 FirstWrite -1}
		gap_14_reload {Type I LastRead 0 FirstWrite -1}
		gap_15_reload {Type I LastRead 0 FirstWrite -1}
		gap_16_reload {Type I LastRead 0 FirstWrite -1}
		gap_17_reload {Type I LastRead 0 FirstWrite -1}
		gap_18_reload {Type I LastRead 0 FirstWrite -1}
		gap_19_reload {Type I LastRead 0 FirstWrite -1}
		gap_20_reload {Type I LastRead 0 FirstWrite -1}
		gap_21_reload {Type I LastRead 0 FirstWrite -1}
		gap_22_reload {Type I LastRead 0 FirstWrite -1}
		gap_23_reload {Type I LastRead 0 FirstWrite -1}
		gap_24_reload {Type I LastRead 0 FirstWrite -1}
		gap_25_reload {Type I LastRead 0 FirstWrite -1}
		gap_26_reload {Type I LastRead 0 FirstWrite -1}
		gap_27_reload {Type I LastRead 0 FirstWrite -1}
		gap_28_reload {Type I LastRead 0 FirstWrite -1}
		gap_29_reload {Type I LastRead 0 FirstWrite -1}
		gap_30_reload {Type I LastRead 0 FirstWrite -1}
		gap_31_reload {Type I LastRead 0 FirstWrite -1}
		gap_32_reload {Type I LastRead 0 FirstWrite -1}
		gap_33_reload {Type I LastRead 0 FirstWrite -1}
		gap_34_reload {Type I LastRead 0 FirstWrite -1}
		gap_35_reload {Type I LastRead 0 FirstWrite -1}
		gap_36_reload {Type I LastRead 0 FirstWrite -1}
		gap_37_reload {Type I LastRead 0 FirstWrite -1}
		gap_38_reload {Type I LastRead 0 FirstWrite -1}
		gap_39_reload {Type I LastRead 0 FirstWrite -1}
		gap_40_reload {Type I LastRead 0 FirstWrite -1}
		gap_41_reload {Type I LastRead 0 FirstWrite -1}
		gap_42_reload {Type I LastRead 0 FirstWrite -1}
		gap_43_reload {Type I LastRead 0 FirstWrite -1}
		gap_44_reload {Type I LastRead 0 FirstWrite -1}
		gap_45_reload {Type I LastRead 0 FirstWrite -1}
		gap_46_reload {Type I LastRead 0 FirstWrite -1}
		gap_47_reload {Type I LastRead 0 FirstWrite -1}
		gap_48_reload {Type I LastRead 0 FirstWrite -1}
		gap_49_reload {Type I LastRead 0 FirstWrite -1}
		gap_50_reload {Type I LastRead 0 FirstWrite -1}
		gap_51_reload {Type I LastRead 0 FirstWrite -1}
		gap_52_reload {Type I LastRead 0 FirstWrite -1}
		gap_53_reload {Type I LastRead 0 FirstWrite -1}
		gap_54_reload {Type I LastRead 0 FirstWrite -1}
		gap_55_reload {Type I LastRead 0 FirstWrite -1}
		gap_56_reload {Type I LastRead 0 FirstWrite -1}
		gap_57_reload {Type I LastRead 0 FirstWrite -1}
		gap_58_reload {Type I LastRead 0 FirstWrite -1}
		gap_59_reload {Type I LastRead 0 FirstWrite -1}
		gap_60_reload {Type I LastRead 0 FirstWrite -1}
		gap_61_reload {Type I LastRead 0 FirstWrite -1}
		gap_62_reload {Type I LastRead 0 FirstWrite -1}
		gap_63_reload {Type I LastRead 0 FirstWrite -1}
		phi_ln216_out {Type O LastRead -1 FirstWrite 4}
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "70", "Max" : "70"}
	, {"Name" : "Interval", "Min" : "65", "Max" : "65"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sext_ln213 { ap_none {  { sext_ln213 in_data 0 11 } } }
	zext_ln216 { ap_none {  { zext_ln216 in_data 0 11 } } }
	gap_reload { ap_none {  { gap_reload in_data 0 16 } } }
	gap_1_reload { ap_none {  { gap_1_reload in_data 0 16 } } }
	gap_2_reload { ap_none {  { gap_2_reload in_data 0 16 } } }
	gap_3_reload { ap_none {  { gap_3_reload in_data 0 16 } } }
	gap_4_reload { ap_none {  { gap_4_reload in_data 0 16 } } }
	gap_5_reload { ap_none {  { gap_5_reload in_data 0 16 } } }
	gap_6_reload { ap_none {  { gap_6_reload in_data 0 16 } } }
	gap_7_reload { ap_none {  { gap_7_reload in_data 0 16 } } }
	gap_8_reload { ap_none {  { gap_8_reload in_data 0 16 } } }
	gap_9_reload { ap_none {  { gap_9_reload in_data 0 16 } } }
	gap_10_reload { ap_none {  { gap_10_reload in_data 0 16 } } }
	gap_11_reload { ap_none {  { gap_11_reload in_data 0 16 } } }
	gap_12_reload { ap_none {  { gap_12_reload in_data 0 16 } } }
	gap_13_reload { ap_none {  { gap_13_reload in_data 0 16 } } }
	gap_14_reload { ap_none {  { gap_14_reload in_data 0 16 } } }
	gap_15_reload { ap_none {  { gap_15_reload in_data 0 16 } } }
	gap_16_reload { ap_none {  { gap_16_reload in_data 0 16 } } }
	gap_17_reload { ap_none {  { gap_17_reload in_data 0 16 } } }
	gap_18_reload { ap_none {  { gap_18_reload in_data 0 16 } } }
	gap_19_reload { ap_none {  { gap_19_reload in_data 0 16 } } }
	gap_20_reload { ap_none {  { gap_20_reload in_data 0 16 } } }
	gap_21_reload { ap_none {  { gap_21_reload in_data 0 16 } } }
	gap_22_reload { ap_none {  { gap_22_reload in_data 0 16 } } }
	gap_23_reload { ap_none {  { gap_23_reload in_data 0 16 } } }
	gap_24_reload { ap_none {  { gap_24_reload in_data 0 16 } } }
	gap_25_reload { ap_none {  { gap_25_reload in_data 0 16 } } }
	gap_26_reload { ap_none {  { gap_26_reload in_data 0 16 } } }
	gap_27_reload { ap_none {  { gap_27_reload in_data 0 16 } } }
	gap_28_reload { ap_none {  { gap_28_reload in_data 0 16 } } }
	gap_29_reload { ap_none {  { gap_29_reload in_data 0 16 } } }
	gap_30_reload { ap_none {  { gap_30_reload in_data 0 16 } } }
	gap_31_reload { ap_none {  { gap_31_reload in_data 0 16 } } }
	gap_32_reload { ap_none {  { gap_32_reload in_data 0 16 } } }
	gap_33_reload { ap_none {  { gap_33_reload in_data 0 16 } } }
	gap_34_reload { ap_none {  { gap_34_reload in_data 0 16 } } }
	gap_35_reload { ap_none {  { gap_35_reload in_data 0 16 } } }
	gap_36_reload { ap_none {  { gap_36_reload in_data 0 16 } } }
	gap_37_reload { ap_none {  { gap_37_reload in_data 0 16 } } }
	gap_38_reload { ap_none {  { gap_38_reload in_data 0 16 } } }
	gap_39_reload { ap_none {  { gap_39_reload in_data 0 16 } } }
	gap_40_reload { ap_none {  { gap_40_reload in_data 0 16 } } }
	gap_41_reload { ap_none {  { gap_41_reload in_data 0 16 } } }
	gap_42_reload { ap_none {  { gap_42_reload in_data 0 16 } } }
	gap_43_reload { ap_none {  { gap_43_reload in_data 0 16 } } }
	gap_44_reload { ap_none {  { gap_44_reload in_data 0 16 } } }
	gap_45_reload { ap_none {  { gap_45_reload in_data 0 16 } } }
	gap_46_reload { ap_none {  { gap_46_reload in_data 0 16 } } }
	gap_47_reload { ap_none {  { gap_47_reload in_data 0 16 } } }
	gap_48_reload { ap_none {  { gap_48_reload in_data 0 16 } } }
	gap_49_reload { ap_none {  { gap_49_reload in_data 0 16 } } }
	gap_50_reload { ap_none {  { gap_50_reload in_data 0 16 } } }
	gap_51_reload { ap_none {  { gap_51_reload in_data 0 16 } } }
	gap_52_reload { ap_none {  { gap_52_reload in_data 0 16 } } }
	gap_53_reload { ap_none {  { gap_53_reload in_data 0 16 } } }
	gap_54_reload { ap_none {  { gap_54_reload in_data 0 16 } } }
	gap_55_reload { ap_none {  { gap_55_reload in_data 0 16 } } }
	gap_56_reload { ap_none {  { gap_56_reload in_data 0 16 } } }
	gap_57_reload { ap_none {  { gap_57_reload in_data 0 16 } } }
	gap_58_reload { ap_none {  { gap_58_reload in_data 0 16 } } }
	gap_59_reload { ap_none {  { gap_59_reload in_data 0 16 } } }
	gap_60_reload { ap_none {  { gap_60_reload in_data 0 16 } } }
	gap_61_reload { ap_none {  { gap_61_reload in_data 0 16 } } }
	gap_62_reload { ap_none {  { gap_62_reload in_data 0 16 } } }
	gap_63_reload { ap_none {  { gap_63_reload in_data 0 16 } } }
	phi_ln216_out { ap_vld {  { phi_ln216_out out_data 1 24 }  { phi_ln216_out_ap_vld out_vld 1 1 } } }
}
