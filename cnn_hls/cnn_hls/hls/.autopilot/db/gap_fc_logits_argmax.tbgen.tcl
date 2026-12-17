set moduleName gap_fc_logits_argmax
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
set cdfgNum 13
set C_modelName {gap_fc_logits_argmax}
set C_modelType { int 32 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict logits_out { MEM_WIDTH 16 MEM_SIZE 10 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict conv3 { MEM_WIDTH 15 MEM_SIZE 2048 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ logits_out int 16 regular {array 5 { 0 } 1 1 }  }
	{ conv3 int 15 regular {array 1024 { 1 3 } 1 1 } {global 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "logits_out", "interface" : "memory", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "conv3", "interface" : "memory", "bitwidth" : 15, "direction" : "READONLY", "extern" : 0} , 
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
	{ conv3_q0 sc_in sc_lv 15 signal 1 } 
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
 	{ "name": "conv3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "conv3", "role": "q0" }} , 
 	{ "name": "ap_return", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "ap_return", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_logits_argmax {
		logits_out {Type O LastRead -1 FirstWrite 11}
		conv3 {Type I LastRead 2 FirstWrite -1}
		weights_FC1_B {Type I LastRead -1 FirstWrite -1}
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}
		weights_FC2_B {Type I LastRead -1 FirstWrite -1}
		weights_FC2_W {Type I LastRead -1 FirstWrite -1}}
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
		conv3 {Type I LastRead 2 FirstWrite -1}}
	gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4 {
		gap {Type IO LastRead 1 FirstWrite 1}
		gap_63 {Type IO LastRead 1 FirstWrite 1}
		gap_62 {Type IO LastRead 1 FirstWrite 1}
		gap_61 {Type IO LastRead 1 FirstWrite 1}
		gap_60 {Type IO LastRead 1 FirstWrite 1}
		gap_59 {Type IO LastRead 1 FirstWrite 1}
		gap_58 {Type IO LastRead 1 FirstWrite 1}
		gap_57 {Type IO LastRead 1 FirstWrite 1}
		gap_56 {Type IO LastRead 1 FirstWrite 1}
		gap_55 {Type IO LastRead 1 FirstWrite 1}
		gap_54 {Type IO LastRead 1 FirstWrite 1}
		gap_53 {Type IO LastRead 1 FirstWrite 1}
		gap_52 {Type IO LastRead 1 FirstWrite 1}
		gap_51 {Type IO LastRead 1 FirstWrite 1}
		gap_50 {Type IO LastRead 1 FirstWrite 1}
		gap_49 {Type IO LastRead 1 FirstWrite 1}
		gap_48 {Type IO LastRead 1 FirstWrite 1}
		gap_47 {Type IO LastRead 1 FirstWrite 1}
		gap_46 {Type IO LastRead 1 FirstWrite 1}
		gap_45 {Type IO LastRead 1 FirstWrite 1}
		gap_44 {Type IO LastRead 1 FirstWrite 1}
		gap_43 {Type IO LastRead 1 FirstWrite 1}
		gap_42 {Type IO LastRead 1 FirstWrite 1}
		gap_41 {Type IO LastRead 1 FirstWrite 1}
		gap_40 {Type IO LastRead 1 FirstWrite 1}
		gap_39 {Type IO LastRead 1 FirstWrite 1}
		gap_38 {Type IO LastRead 1 FirstWrite 1}
		gap_37 {Type IO LastRead 1 FirstWrite 1}
		gap_36 {Type IO LastRead 1 FirstWrite 1}
		gap_35 {Type IO LastRead 1 FirstWrite 1}
		gap_34 {Type IO LastRead 1 FirstWrite 1}
		gap_33 {Type IO LastRead 1 FirstWrite 1}
		gap_32 {Type IO LastRead 1 FirstWrite 1}
		gap_31 {Type IO LastRead 1 FirstWrite 1}
		gap_30 {Type IO LastRead 1 FirstWrite 1}
		gap_29 {Type IO LastRead 1 FirstWrite 1}
		gap_28 {Type IO LastRead 1 FirstWrite 1}
		gap_27 {Type IO LastRead 1 FirstWrite 1}
		gap_26 {Type IO LastRead 1 FirstWrite 1}
		gap_25 {Type IO LastRead 1 FirstWrite 1}
		gap_24 {Type IO LastRead 1 FirstWrite 1}
		gap_23 {Type IO LastRead 1 FirstWrite 1}
		gap_22 {Type IO LastRead 1 FirstWrite 1}
		gap_21 {Type IO LastRead 1 FirstWrite 1}
		gap_20 {Type IO LastRead 1 FirstWrite 1}
		gap_19 {Type IO LastRead 1 FirstWrite 1}
		gap_18 {Type IO LastRead 1 FirstWrite 1}
		gap_17 {Type IO LastRead 1 FirstWrite 1}
		gap_16 {Type IO LastRead 1 FirstWrite 1}
		gap_15 {Type IO LastRead 1 FirstWrite 1}
		gap_14 {Type IO LastRead 1 FirstWrite 1}
		gap_13 {Type IO LastRead 1 FirstWrite 1}
		gap_12 {Type IO LastRead 1 FirstWrite 1}
		gap_11 {Type IO LastRead 1 FirstWrite 1}
		gap_10 {Type IO LastRead 1 FirstWrite 1}
		gap_9 {Type IO LastRead 1 FirstWrite 1}
		gap_8 {Type IO LastRead 1 FirstWrite 1}
		gap_7 {Type IO LastRead 1 FirstWrite 1}
		gap_6 {Type IO LastRead 1 FirstWrite 1}
		gap_5 {Type IO LastRead 1 FirstWrite 1}
		gap_4 {Type IO LastRead 1 FirstWrite 1}
		gap_3 {Type IO LastRead 1 FirstWrite 1}
		gap_2 {Type IO LastRead 1 FirstWrite 1}
		gap_1 {Type IO LastRead 1 FirstWrite 1}}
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
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}}
	gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9 {
		maxv {Type I LastRead 0 FirstWrite -1}
		empty_37 {Type I LastRead 0 FirstWrite -1}
		empty_38 {Type I LastRead 0 FirstWrite -1}
		empty_39 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		argmax_out {Type O LastRead -1 FirstWrite 0}}
	gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8 {
		zext_ln170 {Type I LastRead 0 FirstWrite -1}
		zext_ln173 {Type I LastRead 0 FirstWrite -1}
		dense1_333_reload {Type I LastRead 0 FirstWrite -1}
		dense1_345_reload {Type I LastRead 0 FirstWrite -1}
		dense1_357_reload {Type I LastRead 0 FirstWrite -1}
		dense1_369_reload {Type I LastRead 0 FirstWrite -1}
		dense1_3711_reload {Type I LastRead 0 FirstWrite -1}
		dense1_3813_reload {Type I LastRead 0 FirstWrite -1}
		dense1_3915_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4017_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4119_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4221_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4323_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4425_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4527_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4629_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4731_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4833_reload {Type I LastRead 0 FirstWrite -1}
		dense1_4935_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5037_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5139_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5241_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5343_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5445_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5547_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5649_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5751_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5853_reload {Type I LastRead 0 FirstWrite -1}
		dense1_5955_reload {Type I LastRead 0 FirstWrite -1}
		dense1_6057_reload {Type I LastRead 0 FirstWrite -1}
		dense1_6159_reload {Type I LastRead 0 FirstWrite -1}
		dense1_6261_reload {Type I LastRead 0 FirstWrite -1}
		dense1_6363_reload {Type I LastRead 0 FirstWrite -1}
		dense1_6465_reload {Type I LastRead 0 FirstWrite -1}
		add_i_i_phi_out {Type O LastRead -1 FirstWrite 4}
		weights_FC2_W {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "3384", "Max" : "3384"}
	, {"Name" : "Interval", "Min" : "3384", "Max" : "3384"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	logits_out { ap_memory {  { logits_out_address0 mem_address 1 3 }  { logits_out_ce0 mem_ce 1 1 }  { logits_out_we0 mem_we 1 1 }  { logits_out_d0 mem_din 1 16 } } }
	conv3 { ap_memory {  { conv3_address0 mem_address 1 10 }  { conv3_ce0 mem_ce 1 1 }  { conv3_q0 mem_dout 0 15 } } }
}
