set moduleName gap_fc_lif_logits_argmax
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set isPipelined_legacy 0
set pipeline_type none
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
set C_modelName {gap_fc_lif_logits_argmax}
set C_modelType { int 32 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict logits_out { MEM_WIDTH 16 MEM_SIZE 10 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict conv3 { MEM_WIDTH 1 MEM_SIZE 1024 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ logits_out int 16 regular {array 5 { 0 } 1 1 }  }
	{ conv3 int 1 regular {array 1024 { 1 3 } 1 1 } {global 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "logits_out", "interface" : "memory", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "conv3", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "ap_return", "interface" : "wire", "bitwidth" : 32} ]}
# RTL Port declarations: 
set portNum 14
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ logits_out_address0 sc_out sc_lv 3 signal 0 } 
	{ logits_out_ce0 sc_out sc_logic 1 signal 0 } 
	{ logits_out_we0 sc_out sc_logic 1 signal 0 } 
	{ logits_out_d0 sc_out sc_lv 16 signal 0 } 
	{ conv3_address0 sc_out sc_lv 10 signal 1 } 
	{ conv3_ce0 sc_out sc_logic 1 signal 1 } 
	{ conv3_q0 sc_in sc_lv 1 signal 1 } 
	{ ap_return sc_out sc_lv 32 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "logits_out_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "logits_out", "role": "address0" }} , 
 	{ "name": "logits_out_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "logits_out", "role": "ce0" }} , 
 	{ "name": "logits_out_we0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "logits_out", "role": "we0" }} , 
 	{ "name": "logits_out_d0", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "logits_out", "role": "d0" }} , 
 	{ "name": "conv3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "conv3", "role": "address0" }} , 
 	{ "name": "conv3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "ce0" }} , 
 	{ "name": "conv3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "q0" }} , 
 	{ "name": "ap_return", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ap_return", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_lif_logits_argmax {
		logits_out {Type O LastRead -1 FirstWrite 9}
		conv3 {Type I LastRead 2 FirstWrite -1}
		weights_FC1_B {Type I LastRead -1 FirstWrite -1}
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}
		weights_FC2_B {Type I LastRead -1 FirstWrite -1}
		weights_FC2_W {Type I LastRead -1 FirstWrite -1}}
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
		conv3 {Type I LastRead 2 FirstWrite -1}}
	gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4 {
		spk_sum_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_1_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_2_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_3_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_4_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_5_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_6_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_7_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_8_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_9_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_10_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_11_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_12_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_13_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_14_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_15_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_16_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_17_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_18_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_19_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_20_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_21_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_22_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_23_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_24_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_25_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_26_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_27_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_28_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_29_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_30_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_31_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_32_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_33_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_34_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_35_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_36_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_37_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_38_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_39_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_40_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_41_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_42_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_43_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_44_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_45_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_46_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_47_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_48_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_49_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_50_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_51_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_52_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_53_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_54_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_55_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_56_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_57_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_58_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_59_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_60_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_61_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_62_load_reload {Type I LastRead 0 FirstWrite -1}
		spk_sum_63_load_reload {Type I LastRead 0 FirstWrite -1}
		gap_63_out {Type O LastRead -1 FirstWrite 0}
		gap_62_out {Type O LastRead -1 FirstWrite 0}
		gap_61_out {Type O LastRead -1 FirstWrite 0}
		gap_60_out {Type O LastRead -1 FirstWrite 0}
		gap_59_out {Type O LastRead -1 FirstWrite 0}
		gap_58_out {Type O LastRead -1 FirstWrite 0}
		gap_57_out {Type O LastRead -1 FirstWrite 0}
		gap_56_out {Type O LastRead -1 FirstWrite 0}
		gap_55_out {Type O LastRead -1 FirstWrite 0}
		gap_54_out {Type O LastRead -1 FirstWrite 0}
		gap_53_out {Type O LastRead -1 FirstWrite 0}
		gap_52_out {Type O LastRead -1 FirstWrite 0}
		gap_51_out {Type O LastRead -1 FirstWrite 0}
		gap_50_out {Type O LastRead -1 FirstWrite 0}
		gap_49_out {Type O LastRead -1 FirstWrite 0}
		gap_48_out {Type O LastRead -1 FirstWrite 0}
		gap_47_out {Type O LastRead -1 FirstWrite 0}
		gap_46_out {Type O LastRead -1 FirstWrite 0}
		gap_45_out {Type O LastRead -1 FirstWrite 0}
		gap_44_out {Type O LastRead -1 FirstWrite 0}
		gap_43_out {Type O LastRead -1 FirstWrite 0}
		gap_42_out {Type O LastRead -1 FirstWrite 0}
		gap_41_out {Type O LastRead -1 FirstWrite 0}
		gap_40_out {Type O LastRead -1 FirstWrite 0}
		gap_39_out {Type O LastRead -1 FirstWrite 0}
		gap_38_out {Type O LastRead -1 FirstWrite 0}
		gap_37_out {Type O LastRead -1 FirstWrite 0}
		gap_36_out {Type O LastRead -1 FirstWrite 0}
		gap_35_out {Type O LastRead -1 FirstWrite 0}
		gap_34_out {Type O LastRead -1 FirstWrite 0}
		gap_33_out {Type O LastRead -1 FirstWrite 0}
		gap_32_out {Type O LastRead -1 FirstWrite 0}
		gap_31_out {Type O LastRead -1 FirstWrite 0}
		gap_30_out {Type O LastRead -1 FirstWrite 0}
		gap_29_out {Type O LastRead -1 FirstWrite 0}
		gap_28_out {Type O LastRead -1 FirstWrite 0}
		gap_27_out {Type O LastRead -1 FirstWrite 0}
		gap_26_out {Type O LastRead -1 FirstWrite 0}
		gap_25_out {Type O LastRead -1 FirstWrite 0}
		gap_24_out {Type O LastRead -1 FirstWrite 0}
		gap_23_out {Type O LastRead -1 FirstWrite 0}
		gap_22_out {Type O LastRead -1 FirstWrite 0}
		gap_21_out {Type O LastRead -1 FirstWrite 0}
		gap_20_out {Type O LastRead -1 FirstWrite 0}
		gap_19_out {Type O LastRead -1 FirstWrite 0}
		gap_18_out {Type O LastRead -1 FirstWrite 0}
		gap_17_out {Type O LastRead -1 FirstWrite 0}
		gap_16_out {Type O LastRead -1 FirstWrite 0}
		gap_15_out {Type O LastRead -1 FirstWrite 0}
		gap_14_out {Type O LastRead -1 FirstWrite 0}
		gap_13_out {Type O LastRead -1 FirstWrite 0}
		gap_12_out {Type O LastRead -1 FirstWrite 0}
		gap_11_out {Type O LastRead -1 FirstWrite 0}
		gap_10_out {Type O LastRead -1 FirstWrite 0}
		gap_9_out {Type O LastRead -1 FirstWrite 0}
		gap_8_out {Type O LastRead -1 FirstWrite 0}
		gap_7_out {Type O LastRead -1 FirstWrite 0}
		gap_6_out {Type O LastRead -1 FirstWrite 0}
		gap_5_out {Type O LastRead -1 FirstWrite 0}
		gap_4_out {Type O LastRead -1 FirstWrite 0}
		gap_3_out {Type O LastRead -1 FirstWrite 0}
		gap_2_out {Type O LastRead -1 FirstWrite 0}
		gap_1_out {Type O LastRead -1 FirstWrite 0}
		gap_out {Type O LastRead -1 FirstWrite 0}}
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
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}}
	gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7 {
		shl_ln {Type I LastRead 0 FirstWrite -1}
		lif_spikes_out {Type O LastRead -1 FirstWrite 0}}
	gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10 {
		maxv {Type I LastRead 0 FirstWrite -1}
		empty_66 {Type I LastRead 0 FirstWrite -1}
		empty_67 {Type I LastRead 0 FirstWrite -1}
		empty_68 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		argmax_out {Type O LastRead -1 FirstWrite 0}}
	gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9 {
		sext_ln237 {Type I LastRead 0 FirstWrite -1}
		zext_ln240 {Type I LastRead 0 FirstWrite -1}
		dense1 {Type I LastRead 0 FirstWrite -1}
		dense1_1 {Type I LastRead 0 FirstWrite -1}
		dense1_2 {Type I LastRead 0 FirstWrite -1}
		dense1_3 {Type I LastRead 0 FirstWrite -1}
		dense1_4 {Type I LastRead 0 FirstWrite -1}
		dense1_5 {Type I LastRead 0 FirstWrite -1}
		dense1_6 {Type I LastRead 0 FirstWrite -1}
		dense1_7 {Type I LastRead 0 FirstWrite -1}
		dense1_8 {Type I LastRead 0 FirstWrite -1}
		dense1_9 {Type I LastRead 0 FirstWrite -1}
		dense1_10 {Type I LastRead 0 FirstWrite -1}
		dense1_11 {Type I LastRead 0 FirstWrite -1}
		dense1_12 {Type I LastRead 0 FirstWrite -1}
		dense1_13 {Type I LastRead 0 FirstWrite -1}
		dense1_14 {Type I LastRead 0 FirstWrite -1}
		dense1_15 {Type I LastRead 0 FirstWrite -1}
		dense1_16 {Type I LastRead 0 FirstWrite -1}
		dense1_17 {Type I LastRead 0 FirstWrite -1}
		dense1_18 {Type I LastRead 0 FirstWrite -1}
		dense1_19 {Type I LastRead 0 FirstWrite -1}
		dense1_20 {Type I LastRead 0 FirstWrite -1}
		dense1_21 {Type I LastRead 0 FirstWrite -1}
		dense1_22 {Type I LastRead 0 FirstWrite -1}
		dense1_23 {Type I LastRead 0 FirstWrite -1}
		dense1_24 {Type I LastRead 0 FirstWrite -1}
		dense1_25 {Type I LastRead 0 FirstWrite -1}
		dense1_26 {Type I LastRead 0 FirstWrite -1}
		dense1_27 {Type I LastRead 0 FirstWrite -1}
		dense1_28 {Type I LastRead 0 FirstWrite -1}
		dense1_29 {Type I LastRead 0 FirstWrite -1}
		dense1_30 {Type I LastRead 0 FirstWrite -1}
		dense1_31 {Type I LastRead 0 FirstWrite -1}
		add_i_i_phi_out {Type O LastRead -1 FirstWrite 4}
		weights_FC2_W {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "4076", "Max" : "4076"}
	, {"Name" : "Interval", "Min" : "4076", "Max" : "4076"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	logits_out { ap_memory {  { logits_out_address0 mem_address 1 3 }  { logits_out_ce0 mem_ce 1 1 }  { logits_out_we0 mem_we 1 1 }  { logits_out_d0 mem_din 1 16 } } }
	conv3 { ap_memory {  { conv3_address0 mem_address 1 10 }  { conv3_ce0 mem_ce 1 1 }  { conv3_q0 mem_dout 0 1 } } }
}
