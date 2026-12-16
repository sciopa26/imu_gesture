set moduleName gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8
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
set C_modelName {gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ sext_ln170 int 10 regular  }
	{ zext_ln173 int 7 regular  }
	{ dense1_333_reload int 16 regular  }
	{ dense1_345_reload int 16 regular  }
	{ dense1_357_reload int 16 regular  }
	{ dense1_369_reload int 16 regular  }
	{ dense1_3711_reload int 16 regular  }
	{ dense1_3813_reload int 16 regular  }
	{ dense1_3915_reload int 16 regular  }
	{ dense1_4017_reload int 16 regular  }
	{ dense1_4119_reload int 16 regular  }
	{ dense1_4221_reload int 16 regular  }
	{ dense1_4323_reload int 16 regular  }
	{ dense1_4425_reload int 16 regular  }
	{ dense1_4527_reload int 16 regular  }
	{ dense1_4629_reload int 16 regular  }
	{ dense1_4731_reload int 16 regular  }
	{ dense1_4833_reload int 16 regular  }
	{ dense1_4935_reload int 16 regular  }
	{ dense1_5037_reload int 16 regular  }
	{ dense1_5139_reload int 16 regular  }
	{ dense1_5241_reload int 16 regular  }
	{ dense1_5343_reload int 16 regular  }
	{ dense1_5445_reload int 16 regular  }
	{ dense1_5547_reload int 16 regular  }
	{ dense1_5649_reload int 16 regular  }
	{ dense1_5751_reload int 16 regular  }
	{ dense1_5853_reload int 16 regular  }
	{ dense1_5955_reload int 16 regular  }
	{ dense1_6057_reload int 16 regular  }
	{ dense1_6159_reload int 16 regular  }
	{ dense1_6261_reload int 16 regular  }
	{ dense1_6363_reload int 16 regular  }
	{ dense1_6465_reload int 16 regular  }
	{ add_i_i_phi_out int 28 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sext_ln170", "interface" : "wire", "bitwidth" : 10, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln173", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_333_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_345_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_357_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_369_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_3711_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_3813_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_3915_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4017_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4119_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4221_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4323_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4425_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4527_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4629_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4731_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4833_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_4935_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5037_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5139_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5241_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5343_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5445_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5547_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5649_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5751_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5853_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_5955_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6057_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6159_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6261_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6363_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "dense1_6465_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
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
	{ sext_ln170 sc_in sc_lv 10 signal 0 } 
	{ zext_ln173 sc_in sc_lv 7 signal 1 } 
	{ dense1_333_reload sc_in sc_lv 16 signal 2 } 
	{ dense1_345_reload sc_in sc_lv 16 signal 3 } 
	{ dense1_357_reload sc_in sc_lv 16 signal 4 } 
	{ dense1_369_reload sc_in sc_lv 16 signal 5 } 
	{ dense1_3711_reload sc_in sc_lv 16 signal 6 } 
	{ dense1_3813_reload sc_in sc_lv 16 signal 7 } 
	{ dense1_3915_reload sc_in sc_lv 16 signal 8 } 
	{ dense1_4017_reload sc_in sc_lv 16 signal 9 } 
	{ dense1_4119_reload sc_in sc_lv 16 signal 10 } 
	{ dense1_4221_reload sc_in sc_lv 16 signal 11 } 
	{ dense1_4323_reload sc_in sc_lv 16 signal 12 } 
	{ dense1_4425_reload sc_in sc_lv 16 signal 13 } 
	{ dense1_4527_reload sc_in sc_lv 16 signal 14 } 
	{ dense1_4629_reload sc_in sc_lv 16 signal 15 } 
	{ dense1_4731_reload sc_in sc_lv 16 signal 16 } 
	{ dense1_4833_reload sc_in sc_lv 16 signal 17 } 
	{ dense1_4935_reload sc_in sc_lv 16 signal 18 } 
	{ dense1_5037_reload sc_in sc_lv 16 signal 19 } 
	{ dense1_5139_reload sc_in sc_lv 16 signal 20 } 
	{ dense1_5241_reload sc_in sc_lv 16 signal 21 } 
	{ dense1_5343_reload sc_in sc_lv 16 signal 22 } 
	{ dense1_5445_reload sc_in sc_lv 16 signal 23 } 
	{ dense1_5547_reload sc_in sc_lv 16 signal 24 } 
	{ dense1_5649_reload sc_in sc_lv 16 signal 25 } 
	{ dense1_5751_reload sc_in sc_lv 16 signal 26 } 
	{ dense1_5853_reload sc_in sc_lv 16 signal 27 } 
	{ dense1_5955_reload sc_in sc_lv 16 signal 28 } 
	{ dense1_6057_reload sc_in sc_lv 16 signal 29 } 
	{ dense1_6159_reload sc_in sc_lv 16 signal 30 } 
	{ dense1_6261_reload sc_in sc_lv 16 signal 31 } 
	{ dense1_6363_reload sc_in sc_lv 16 signal 32 } 
	{ dense1_6465_reload sc_in sc_lv 16 signal 33 } 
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
 	{ "name": "sext_ln170", "direction": "in", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "sext_ln170", "role": "default" }} , 
 	{ "name": "zext_ln173", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "zext_ln173", "role": "default" }} , 
 	{ "name": "dense1_333_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_333_reload", "role": "default" }} , 
 	{ "name": "dense1_345_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_345_reload", "role": "default" }} , 
 	{ "name": "dense1_357_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_357_reload", "role": "default" }} , 
 	{ "name": "dense1_369_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_369_reload", "role": "default" }} , 
 	{ "name": "dense1_3711_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3711_reload", "role": "default" }} , 
 	{ "name": "dense1_3813_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3813_reload", "role": "default" }} , 
 	{ "name": "dense1_3915_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_3915_reload", "role": "default" }} , 
 	{ "name": "dense1_4017_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4017_reload", "role": "default" }} , 
 	{ "name": "dense1_4119_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4119_reload", "role": "default" }} , 
 	{ "name": "dense1_4221_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4221_reload", "role": "default" }} , 
 	{ "name": "dense1_4323_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4323_reload", "role": "default" }} , 
 	{ "name": "dense1_4425_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4425_reload", "role": "default" }} , 
 	{ "name": "dense1_4527_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4527_reload", "role": "default" }} , 
 	{ "name": "dense1_4629_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4629_reload", "role": "default" }} , 
 	{ "name": "dense1_4731_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4731_reload", "role": "default" }} , 
 	{ "name": "dense1_4833_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4833_reload", "role": "default" }} , 
 	{ "name": "dense1_4935_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_4935_reload", "role": "default" }} , 
 	{ "name": "dense1_5037_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5037_reload", "role": "default" }} , 
 	{ "name": "dense1_5139_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5139_reload", "role": "default" }} , 
 	{ "name": "dense1_5241_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5241_reload", "role": "default" }} , 
 	{ "name": "dense1_5343_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5343_reload", "role": "default" }} , 
 	{ "name": "dense1_5445_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5445_reload", "role": "default" }} , 
 	{ "name": "dense1_5547_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5547_reload", "role": "default" }} , 
 	{ "name": "dense1_5649_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5649_reload", "role": "default" }} , 
 	{ "name": "dense1_5751_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5751_reload", "role": "default" }} , 
 	{ "name": "dense1_5853_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5853_reload", "role": "default" }} , 
 	{ "name": "dense1_5955_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_5955_reload", "role": "default" }} , 
 	{ "name": "dense1_6057_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6057_reload", "role": "default" }} , 
 	{ "name": "dense1_6159_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6159_reload", "role": "default" }} , 
 	{ "name": "dense1_6261_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6261_reload", "role": "default" }} , 
 	{ "name": "dense1_6363_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6363_reload", "role": "default" }} , 
 	{ "name": "dense1_6465_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "dense1_6465_reload", "role": "default" }} , 
 	{ "name": "add_i_i_phi_out", "direction": "out", "datatype": "sc_lv", "bitwidth":28, "type": "signal", "bundle":{"name": "add_i_i_phi_out", "role": "default" }} , 
 	{ "name": "add_i_i_phi_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "add_i_i_phi_out", "role": "ap_vld" }}  ]}

set ArgLastReadFirstWriteLatency {
	gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8 {
		sext_ln170 {Type I LastRead 0 FirstWrite -1}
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
	{"Name" : "Latency", "Min" : "38", "Max" : "38"}
	, {"Name" : "Interval", "Min" : "33", "Max" : "33"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sext_ln170 { ap_none {  { sext_ln170 in_data 0 10 } } }
	zext_ln173 { ap_none {  { zext_ln173 in_data 0 7 } } }
	dense1_333_reload { ap_none {  { dense1_333_reload in_data 0 16 } } }
	dense1_345_reload { ap_none {  { dense1_345_reload in_data 0 16 } } }
	dense1_357_reload { ap_none {  { dense1_357_reload in_data 0 16 } } }
	dense1_369_reload { ap_none {  { dense1_369_reload in_data 0 16 } } }
	dense1_3711_reload { ap_none {  { dense1_3711_reload in_data 0 16 } } }
	dense1_3813_reload { ap_none {  { dense1_3813_reload in_data 0 16 } } }
	dense1_3915_reload { ap_none {  { dense1_3915_reload in_data 0 16 } } }
	dense1_4017_reload { ap_none {  { dense1_4017_reload in_data 0 16 } } }
	dense1_4119_reload { ap_none {  { dense1_4119_reload in_data 0 16 } } }
	dense1_4221_reload { ap_none {  { dense1_4221_reload in_data 0 16 } } }
	dense1_4323_reload { ap_none {  { dense1_4323_reload in_data 0 16 } } }
	dense1_4425_reload { ap_none {  { dense1_4425_reload in_data 0 16 } } }
	dense1_4527_reload { ap_none {  { dense1_4527_reload in_data 0 16 } } }
	dense1_4629_reload { ap_none {  { dense1_4629_reload in_data 0 16 } } }
	dense1_4731_reload { ap_none {  { dense1_4731_reload in_data 0 16 } } }
	dense1_4833_reload { ap_none {  { dense1_4833_reload in_data 0 16 } } }
	dense1_4935_reload { ap_none {  { dense1_4935_reload in_data 0 16 } } }
	dense1_5037_reload { ap_none {  { dense1_5037_reload in_data 0 16 } } }
	dense1_5139_reload { ap_none {  { dense1_5139_reload in_data 0 16 } } }
	dense1_5241_reload { ap_none {  { dense1_5241_reload in_data 0 16 } } }
	dense1_5343_reload { ap_none {  { dense1_5343_reload in_data 0 16 } } }
	dense1_5445_reload { ap_none {  { dense1_5445_reload in_data 0 16 } } }
	dense1_5547_reload { ap_none {  { dense1_5547_reload in_data 0 16 } } }
	dense1_5649_reload { ap_none {  { dense1_5649_reload in_data 0 16 } } }
	dense1_5751_reload { ap_none {  { dense1_5751_reload in_data 0 16 } } }
	dense1_5853_reload { ap_none {  { dense1_5853_reload in_data 0 16 } } }
	dense1_5955_reload { ap_none {  { dense1_5955_reload in_data 0 16 } } }
	dense1_6057_reload { ap_none {  { dense1_6057_reload in_data 0 16 } } }
	dense1_6159_reload { ap_none {  { dense1_6159_reload in_data 0 16 } } }
	dense1_6261_reload { ap_none {  { dense1_6261_reload in_data 0 16 } } }
	dense1_6363_reload { ap_none {  { dense1_6363_reload in_data 0 16 } } }
	dense1_6465_reload { ap_none {  { dense1_6465_reload in_data 0 16 } } }
	add_i_i_phi_out { ap_vld {  { add_i_i_phi_out out_data 1 28 }  { add_i_i_phi_out_ap_vld out_vld 1 1 } } }
}
