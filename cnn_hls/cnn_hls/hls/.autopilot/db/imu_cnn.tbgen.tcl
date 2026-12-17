set moduleName imu_cnn
set isTopModule 1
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
set C_modelName {imu_cnn}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict logits_out { MEM_WIDTH 16 MEM_SIZE 10 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ gmem int 16 regular {axi_master 0}  }
	{ input_seq int 64 regular {axi_slave 0}  }
	{ pred_out int 32 regular {axi_slave 1}  }
	{ logits_out int 16 regular {axi_slave 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gmem", "interface" : "axi_master", "bitwidth" : 16, "direction" : "READONLY", "id_num" : 1, "bitSlice":[ {"cElement": [{"cName": "input_seq","offset": { "type": "dynamic","port_name": "input_seq","bundle": "control"},"direction": "READONLY"}]}]} , 
 	{ "Name" : "input_seq", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":27}} , 
 	{ "Name" : "pred_out", "interface" : "axi_slave", "bundle":"control","type":"ap_vld","bitwidth" : 32, "direction" : "WRITEONLY", "offset" : {"out":28}, "offset_end" : {"out":35}} , 
 	{ "Name" : "logits_out", "interface" : "axi_slave", "bundle":"control","type":"ap_memory","bitwidth" : 16, "direction" : "WRITEONLY", "offset" : {"out":48}, "offset_end" : {"out":63}} ]}
# RTL Port declarations: 
set portNum 65
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ m_axi_gmem_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_gmem_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem_BUSER sc_in sc_lv 1 signal 0 } 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 6 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
	{ interrupt sc_out sc_logic 1 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"imu_cnn","role":"start","value":"0","valid_bit":"0"},{"name":"imu_cnn","role":"continue","value":"0","valid_bit":"4"},{"name":"imu_cnn","role":"auto_start","value":"0","valid_bit":"7"},{"name":"input_seq","role":"data","value":"16"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"imu_cnn","role":"start","value":"0","valid_bit":"0"},{"name":"imu_cnn","role":"done","value":"0","valid_bit":"1"},{"name":"imu_cnn","role":"idle","value":"0","valid_bit":"2"},{"name":"imu_cnn","role":"ready","value":"0","valid_bit":"3"},{"name":"imu_cnn","role":"auto_start","value":"0","valid_bit":"7"},{"name":"pred_out","role":"data","value":"28"}, {"name":"pred_out","role":"valid","value":"32","valid_bit":"0"},{"name":"logits_out","role":"data","value":"48"}] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } },
	{ "name": "interrupt", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "interrupt" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "m_axi_gmem_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WID" }} , 
 	{ "name": "m_axi_gmem_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RID" }} , 
 	{ "name": "m_axi_gmem_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BID" }} , 
 	{ "name": "m_axi_gmem_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem", "role": "BUSER" }}  ]}

set ArgLastReadFirstWriteLatency {
	imu_cnn {
		gmem {Type I LastRead 11 FirstWrite -1}
		input_seq {Type I LastRead 0 FirstWrite -1}
		pred_out {Type O LastRead -1 FirstWrite 18}
		logits_out {Type O LastRead -1 FirstWrite 11}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_1 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_2 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_3 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_4 {Type IO LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_2 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_3 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_4 {Type I LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6 {Type IO LastRead -1 FirstWrite -1}
		weights_CONV1_B {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_2 {Type I LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type IO LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 {Type IO LastRead -1 FirstWrite -1}
		weights_CONV2_B {Type I LastRead -1 FirstWrite -1}
		conv3 {Type IO LastRead -1 FirstWrite -1}
		weights_CONV3_B {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_2 {Type I LastRead -1 FirstWrite -1}
		weights_FC1_B {Type I LastRead -1 FirstWrite -1}
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}
		weights_FC2_B {Type I LastRead -1 FirstWrite -1}
		weights_FC2_W {Type I LastRead -1 FirstWrite -1}}
	imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2 {
		gmem {Type I LastRead 11 FirstWrite -1}
		sext_ln216 {Type I LastRead 0 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq {Type O LastRead -1 FirstWrite 12}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_1 {Type O LastRead -1 FirstWrite 12}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_2 {Type O LastRead -1 FirstWrite 12}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_3 {Type O LastRead -1 FirstWrite 12}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_4 {Type O LastRead -1 FirstWrite 12}}
	conv1_relu_maxpool {
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq {Type I LastRead 16 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_1 {Type I LastRead 16 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_2 {Type I LastRead 16 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_3 {Type I LastRead 16 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_4 {Type I LastRead 16 FirstWrite -1}
		p_ZN7weights7CONV1_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_2 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_3 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_4 {Type I LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5 {Type O LastRead -1 FirstWrite 21}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type O LastRead -1 FirstWrite 21}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6 {Type O LastRead -1 FirstWrite 21}
		weights_CONV1_B {Type I LastRead -1 FirstWrite -1}}
	conv2_relu_maxpool {
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type I LastRead 11 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5 {Type I LastRead 11 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6 {Type I LastRead 11 FirstWrite -1}
		p_ZN7weights7CONV2_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_2 {Type I LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 {Type O LastRead -1 FirstWrite 17}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type O LastRead -1 FirstWrite 17}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 {Type O LastRead -1 FirstWrite 17}
		weights_CONV2_B {Type I LastRead -1 FirstWrite -1}}
	conv3_relu {
		conv3 {Type O LastRead -1 FirstWrite 17}
		weights_CONV3_B {Type I LastRead -1 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type I LastRead 11 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 {Type I LastRead 11 FirstWrite -1}
		imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 {Type I LastRead 11 FirstWrite -1}
		p_ZN7weights7CONV3_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_2 {Type I LastRead -1 FirstWrite -1}}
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
	{"Name" : "Latency", "Min" : "182022", "Max" : "182022"}
	, {"Name" : "Interval", "Min" : "182023", "Max" : "182023"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	gmem { m_axi {  { m_axi_gmem_AWVALID VALID 1 1 }  { m_axi_gmem_AWREADY READY 0 1 }  { m_axi_gmem_AWADDR ADDR 1 64 }  { m_axi_gmem_AWID ID 1 1 }  { m_axi_gmem_AWLEN SIZE 1 8 }  { m_axi_gmem_AWSIZE BURST 1 3 }  { m_axi_gmem_AWBURST LOCK 1 2 }  { m_axi_gmem_AWLOCK CACHE 1 2 }  { m_axi_gmem_AWCACHE PROT 1 4 }  { m_axi_gmem_AWPROT QOS 1 3 }  { m_axi_gmem_AWQOS REGION 1 4 }  { m_axi_gmem_AWREGION USER 1 4 }  { m_axi_gmem_AWUSER DATA 1 1 }  { m_axi_gmem_WVALID VALID 1 1 }  { m_axi_gmem_WREADY READY 0 1 }  { m_axi_gmem_WDATA FIFONUM 1 32 }  { m_axi_gmem_WSTRB STRB 1 4 }  { m_axi_gmem_WLAST LAST 1 1 }  { m_axi_gmem_WID ID 1 1 }  { m_axi_gmem_WUSER DATA 1 1 }  { m_axi_gmem_ARVALID VALID 1 1 }  { m_axi_gmem_ARREADY READY 0 1 }  { m_axi_gmem_ARADDR ADDR 1 64 }  { m_axi_gmem_ARID ID 1 1 }  { m_axi_gmem_ARLEN SIZE 1 8 }  { m_axi_gmem_ARSIZE BURST 1 3 }  { m_axi_gmem_ARBURST LOCK 1 2 }  { m_axi_gmem_ARLOCK CACHE 1 2 }  { m_axi_gmem_ARCACHE PROT 1 4 }  { m_axi_gmem_ARPROT QOS 1 3 }  { m_axi_gmem_ARQOS REGION 1 4 }  { m_axi_gmem_ARREGION USER 1 4 }  { m_axi_gmem_ARUSER DATA 1 1 }  { m_axi_gmem_RVALID VALID 0 1 }  { m_axi_gmem_RREADY READY 1 1 }  { m_axi_gmem_RDATA FIFONUM 0 32 }  { m_axi_gmem_RLAST LAST 0 1 }  { m_axi_gmem_RID ID 0 1 }  { m_axi_gmem_RUSER DATA 0 1 }  { m_axi_gmem_RRESP RESP 0 2 }  { m_axi_gmem_BVALID VALID 0 1 }  { m_axi_gmem_BREADY READY 1 1 }  { m_axi_gmem_BRESP RESP 0 2 }  { m_axi_gmem_BID ID 0 1 }  { m_axi_gmem_BUSER DATA 0 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict gmem { CHANNEL_NUM 0 BUNDLE gmem NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_ONLY}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ gmem 1 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ gmem 1 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
