set moduleName conv3_relu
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
set C_modelName {conv3_relu}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict conv3 { MEM_WIDTH 15 MEM_SIZE 2048 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 0 }
dict set ap_memory_interface_dict imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 { MEM_WIDTH 15 MEM_SIZE 384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 { MEM_WIDTH 15 MEM_SIZE 384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 { MEM_WIDTH 15 MEM_SIZE 384 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ conv3 int 15 regular {array 1024 { 3 0 } 0 1 } {global 1}  }
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 int 15 regular {array 192 { 1 1 } 1 1 } {global 0}  }
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 int 15 regular {array 192 { 1 1 } 1 1 } {global 0}  }
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 int 15 regular {array 192 { 1 1 } 1 1 } {global 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "conv3", "interface" : "memory", "bitwidth" : 15, "direction" : "WRITEONLY", "extern" : 0} , 
 	{ "Name" : "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "interface" : "memory", "bitwidth" : 15, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "interface" : "memory", "bitwidth" : 15, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "interface" : "memory", "bitwidth" : 15, "direction" : "READONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 32
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ conv3_address1 sc_out sc_lv 10 signal 0 } 
	{ conv3_ce1 sc_out sc_logic 1 signal 0 } 
	{ conv3_we1 sc_out sc_logic 1 signal 0 } 
	{ conv3_d1 sc_out sc_lv 15 signal 0 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address0 sc_out sc_lv 8 signal 1 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce0 sc_out sc_logic 1 signal 1 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q0 sc_in sc_lv 15 signal 1 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address1 sc_out sc_lv 8 signal 1 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce1 sc_out sc_logic 1 signal 1 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q1 sc_in sc_lv 15 signal 1 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address0 sc_out sc_lv 8 signal 2 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce0 sc_out sc_logic 1 signal 2 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_q0 sc_in sc_lv 15 signal 2 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address1 sc_out sc_lv 8 signal 2 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce1 sc_out sc_logic 1 signal 2 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_q1 sc_in sc_lv 15 signal 2 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address0 sc_out sc_lv 8 signal 3 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce0 sc_out sc_logic 1 signal 3 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_q0 sc_in sc_lv 15 signal 3 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address1 sc_out sc_lv 8 signal 3 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce1 sc_out sc_logic 1 signal 3 } 
	{ imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_q1 sc_in sc_lv 15 signal 3 } 
	{ grp_fu_309_p_din0 sc_out sc_lv 64 signal -1 } 
	{ grp_fu_309_p_din1 sc_out sc_lv 66 signal -1 } 
	{ grp_fu_309_p_dout0 sc_in sc_lv 129 signal -1 } 
	{ grp_fu_309_p_ce sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "conv3_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":10, "type": "signal", "bundle":{"name": "conv3", "role": "address1" }} , 
 	{ "name": "conv3_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "ce1" }} , 
 	{ "name": "conv3_we1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "conv3", "role": "we1" }} , 
 	{ "name": "conv3_d1", "direction": "out", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "conv3", "role": "d1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "role": "address0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "role": "ce0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "role": "q0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "role": "address1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "role": "ce1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2", "role": "q1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "role": "address0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "role": "ce0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "role": "q0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "role": "address1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "role": "ce1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7", "role": "q1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "role": "address0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "role": "ce0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "role": "q0" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "role": "address1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "role": "ce1" }} , 
 	{ "name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":15, "type": "signal", "bundle":{"name": "imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8", "role": "q1" }} , 
 	{ "name": "grp_fu_309_p_din0", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "grp_fu_309_p_din0", "role": "default" }} , 
 	{ "name": "grp_fu_309_p_din1", "direction": "out", "datatype": "sc_lv", "bitwidth":66, "type": "signal", "bundle":{"name": "grp_fu_309_p_din1", "role": "default" }} , 
 	{ "name": "grp_fu_309_p_dout0", "direction": "in", "datatype": "sc_lv", "bitwidth":129, "type": "signal", "bundle":{"name": "grp_fu_309_p_dout0", "role": "default" }} , 
 	{ "name": "grp_fu_309_p_ce", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "grp_fu_309_p_ce", "role": "default" }}  ]}

set ArgLastReadFirstWriteLatency {
	conv3_relu {
		conv3 {Type O LastRead -1 FirstWrite 17}
		weights_CONV3_B {Type I LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type I LastRead 11 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 {Type I LastRead 11 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 {Type I LastRead 11 FirstWrite -1}
		p_ZN7weights7CONV3_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_2 {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "98319", "Max" : "98319"}
	, {"Name" : "Interval", "Min" : "98307", "Max" : "98307"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	conv3 { ap_memory {  { conv3_address1 MemPortADDR2 1 10 }  { conv3_ce1 MemPortCE2 1 1 }  { conv3_we1 MemPortWE2 1 1 }  { conv3_d1 MemPortDIN2 1 15 } } }
	imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 { ap_memory {  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address0 mem_address 1 8 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce0 mem_ce 1 1 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q0 mem_dout 0 15 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address1 MemPortADDR2 1 8 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce1 MemPortCE2 1 1 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q1 MemPortDOUT2 0 15 } } }
	imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 { ap_memory {  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address0 mem_address 1 8 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce0 mem_ce 1 1 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_q0 mem_dout 0 15 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address1 MemPortADDR2 1 8 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce1 MemPortCE2 1 1 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_q1 MemPortDOUT2 0 15 } } }
	imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 { ap_memory {  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address0 mem_address 1 8 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce0 mem_ce 1 1 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_q0 mem_dout 0 15 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address1 MemPortADDR2 1 8 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce1 MemPortCE2 1 1 }  { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_q1 MemPortDOUT2 0 15 } } }
}
