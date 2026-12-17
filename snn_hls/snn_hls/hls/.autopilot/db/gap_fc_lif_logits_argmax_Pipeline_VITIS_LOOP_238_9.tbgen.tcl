set moduleName gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9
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
set C_modelName {gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ sext_ln237 int 11 regular  }
	{ zext_ln240 int 8 regular  }
	{ dense1 int 16 regular  }
	{ dense1_1 int 16 regular  }
	{ dense1_2 int 16 regular  }
	{ dense1_3 int 16 regular  }
	{ dense1_4 int 16 regular  }
	{ dense1_5 int 16 regular  }
	{ dense1_6 int 16 regular  }
	{ dense1_7 int 16 regular  }
	{ dense1_8 int 16 regular  }
	{ dense1_9 int 16 regular  }
	{ dense1_10 int 16 regular  }
	{ dense1_11 int 16 regular  }
	{ dense1_12 int 16 regular  }
	{ dense1_13 int 16 regular  }
	{ dense1_14 int 16 regular  }
	{ dense1_15 int 16 regular  }
	{ dense1_16 int 16 regular  }
	{ dense1_17 int 16 regular  }
	{ dense1_18 int 16 regular  }
	{ dense1_19 int 16 regular  }
	{ dense1_20 int 16 regular  }
	{ dense1_21 int 16 regular  }
	{ dense1_22 int 16 regular  }
	{ dense1_23 int 16 regular  }
	{ dense1_24 int 16 regular  }
	{ dense1_25 int 16 regular  }
	{ dense1_26 int 16 regular  }
	{ dense1_27 int 16 regular  }
	{ dense1_28 int 16 regular  }
	{ dense1_29 int 16 regular  }
	{ dense1_30 int 16 regular  }
	{ dense1_31 int 16 regular  }
	{ add_i_i_phi_out int 28 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sext_ln237", "interface" : "wire", "bitwidth" : 11, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln240", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "dense1", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_1", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_2", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_3", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_7", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_8", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_9", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_10", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_11", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_12", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_13", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_14", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_15", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_16", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_17", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_18", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_19", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_20", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_21", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_22", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_23", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_24", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_25", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_26", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_27", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_28", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_29", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_30", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_31", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "add_i_i_phi_out", "interface" : "wire", "bitwidth" : 28, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 42
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ sext_ln237 sc_in sc_lv 11 signal 0 } 
	{ zext_ln240 sc_in sc_lv 8 signal 1 } 
	{ dense1 sc_in sc_lv 16 signal 2 } 
	{ dense1_1 sc_in sc_lv 16 signal 3 } 
	{ dense1_2 sc_in sc_lv 16 signal 4 } 
	{ dense1_3 sc_in sc_lv 16 signal 5 } 
	{ dense1_4 sc_in sc_lv 16 signal 6 } 
	{ dense1_5 sc_in sc_lv 16 signal 7 } 
	{ dense1_6 sc_in sc_lv 16 signal 8 } 
	{ dense1_7 sc_in sc_lv 16 signal 9 } 
	{ dense1_8 sc_in sc_lv 16 signal 10 } 
	{ dense1_9 sc_in sc_lv 16 signal 11 } 
	{ dense1_10 sc_in sc_lv 16 signal 12 } 
	{ dense1_11 sc_in sc_lv 16 signal 13 } 
	{ dense1_12 sc_in sc_lv 16 signal 14 } 
	{ dense1_13 sc_in sc_lv 16 signal 15 } 
	{ dense1_14 sc_in sc_lv 16 signal 16 } 
	{ dense1_15 sc_in sc_lv 16 signal 17 } 
	{ dense1_16 sc_in sc_lv 16 signal 18 } 
	{ dense1_17 sc_in sc_lv 16 signal 19 } 
	{ dense1_18 sc_in sc_lv 16 signal 20 } 
	{ dense1_19 sc_in sc_lv 16 signal 21 } 
	{ dense1_20 sc_in sc_lv 16 signal 22 } 
	{ dense1_21 sc_in sc_lv 16 signal 23 } 
	{ dense1_22 sc_in sc_lv 16 signal 24 } 
	{ dense1_23 sc_in sc_lv 16 signal 25 } 
	{ dense1_24 sc_in sc_lv 16 signal 26 } 
	{ dense1_25 sc_in sc_lv 16 signal 27 } 
	{ dense1_26 sc_in sc_lv 16 signal 28 } 
	{ dense1_27 sc_in sc_lv 16 signal 29 } 
	{ dense1_28 sc_in sc_lv 16 signal 30 } 
	{ dense1_29 sc_in sc_lv 16 signal 31 } 
	{ dense1_30 sc_in sc_lv 16 signal 32 } 
	{ dense1_31 sc_in sc_lv 16 signal 33 } 
	{ add_i_i_phi_out sc_out sc_lv 28 signal 34 } 
	{ add_i_i_phi_out_ap_vld sc_out sc_logic 1 outvld 34 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "sext_ln237", "direction": "in", "datatype": "sc_lv", "bitwidth":11, "type": "signal", "bundle":{"name": "sext_ln237", "role": "default" }} , 
 	{ "name": "zext_ln240", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "zext_ln240", "role": "default" }} , 
 	{ "name": "dense1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1", "role": "default" }} , 
 	{ "name": "dense1_1", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_1", "role": "default" }} , 
 	{ "name": "dense1_2", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_2", "role": "default" }} , 
 	{ "name": "dense1_3", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3", "role": "default" }} , 
 	{ "name": "dense1_4", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4", "role": "default" }} , 
 	{ "name": "dense1_5", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5", "role": "default" }} , 
 	{ "name": "dense1_6", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6", "role": "default" }} , 
 	{ "name": "dense1_7", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_7", "role": "default" }} , 
 	{ "name": "dense1_8", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_8", "role": "default" }} , 
 	{ "name": "dense1_9", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_9", "role": "default" }} , 
 	{ "name": "dense1_10", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_10", "role": "default" }} , 
 	{ "name": "dense1_11", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_11", "role": "default" }} , 
 	{ "name": "dense1_12", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_12", "role": "default" }} , 
 	{ "name": "dense1_13", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_13", "role": "default" }} , 
 	{ "name": "dense1_14", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_14", "role": "default" }} , 
 	{ "name": "dense1_15", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_15", "role": "default" }} , 
 	{ "name": "dense1_16", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_16", "role": "default" }} , 
 	{ "name": "dense1_17", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_17", "role": "default" }} , 
 	{ "name": "dense1_18", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_18", "role": "default" }} , 
 	{ "name": "dense1_19", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_19", "role": "default" }} , 
 	{ "name": "dense1_20", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_20", "role": "default" }} , 
 	{ "name": "dense1_21", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_21", "role": "default" }} , 
 	{ "name": "dense1_22", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_22", "role": "default" }} , 
 	{ "name": "dense1_23", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_23", "role": "default" }} , 
 	{ "name": "dense1_24", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_24", "role": "default" }} , 
 	{ "name": "dense1_25", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_25", "role": "default" }} , 
 	{ "name": "dense1_26", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_26", "role": "default" }} , 
 	{ "name": "dense1_27", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_27", "role": "default" }} , 
 	{ "name": "dense1_28", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_28", "role": "default" }} , 
 	{ "name": "dense1_29", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_29", "role": "default" }} , 
 	{ "name": "dense1_30", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_30", "role": "default" }} , 
 	{ "name": "dense1_31", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_31", "role": "default" }} , 
 	{ "name": "add_i_i_phi_out", "direction": "out", "datatype": "sc_lv", "bitwidth":28, "type": "signal", "bundle":{"name": "add_i_i_phi_out", "role": "default" }} , 
 	{ "name": "add_i_i_phi_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_i_i_phi_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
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
	{"Name" : "Latency", "Min" : "38", "Max" : "38"}
	, {"Name" : "Interval", "Min" : "33", "Max" : "33"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sext_ln237 { ap_none {  { sext_ln237 in_data 0 11 } } }
	zext_ln240 { ap_none {  { zext_ln240 in_data 0 8 } } }
	dense1 { ap_none {  { dense1 in_data 0 16 } } }
	dense1_1 { ap_none {  { dense1_1 in_data 0 16 } } }
	dense1_2 { ap_none {  { dense1_2 in_data 0 16 } } }
	dense1_3 { ap_none {  { dense1_3 in_data 0 16 } } }
	dense1_4 { ap_none {  { dense1_4 in_data 0 16 } } }
	dense1_5 { ap_none {  { dense1_5 in_data 0 16 } } }
	dense1_6 { ap_none {  { dense1_6 in_data 0 16 } } }
	dense1_7 { ap_none {  { dense1_7 in_data 0 16 } } }
	dense1_8 { ap_none {  { dense1_8 in_data 0 16 } } }
	dense1_9 { ap_none {  { dense1_9 in_data 0 16 } } }
	dense1_10 { ap_none {  { dense1_10 in_data 0 16 } } }
	dense1_11 { ap_none {  { dense1_11 in_data 0 16 } } }
	dense1_12 { ap_none {  { dense1_12 in_data 0 16 } } }
	dense1_13 { ap_none {  { dense1_13 in_data 0 16 } } }
	dense1_14 { ap_none {  { dense1_14 in_data 0 16 } } }
	dense1_15 { ap_none {  { dense1_15 in_data 0 16 } } }
	dense1_16 { ap_none {  { dense1_16 in_data 0 16 } } }
	dense1_17 { ap_none {  { dense1_17 in_data 0 16 } } }
	dense1_18 { ap_none {  { dense1_18 in_data 0 16 } } }
	dense1_19 { ap_none {  { dense1_19 in_data 0 16 } } }
	dense1_20 { ap_none {  { dense1_20 in_data 0 16 } } }
	dense1_21 { ap_none {  { dense1_21 in_data 0 16 } } }
	dense1_22 { ap_none {  { dense1_22 in_data 0 16 } } }
	dense1_23 { ap_none {  { dense1_23 in_data 0 16 } } }
	dense1_24 { ap_none {  { dense1_24 in_data 0 16 } } }
	dense1_25 { ap_none {  { dense1_25 in_data 0 16 } } }
	dense1_26 { ap_none {  { dense1_26 in_data 0 16 } } }
	dense1_27 { ap_none {  { dense1_27 in_data 0 16 } } }
	dense1_28 { ap_none {  { dense1_28 in_data 0 16 } } }
	dense1_29 { ap_none {  { dense1_29 in_data 0 16 } } }
	dense1_30 { ap_none {  { dense1_30 in_data 0 16 } } }
	dense1_31 { ap_none {  { dense1_31 in_data 0 16 } } }
	add_i_i_phi_out { ap_vld {  { add_i_i_phi_out out_data 1 28 }  { add_i_i_phi_out_ap_vld out_vld 1 1 } } }
}
