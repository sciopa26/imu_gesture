set moduleName imu_snn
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
set cdfgNum 19
set C_modelName {imu_snn}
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
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"imu_snn","role":"start","value":"0","valid_bit":"0"},{"name":"imu_snn","role":"continue","value":"0","valid_bit":"4"},{"name":"imu_snn","role":"auto_start","value":"0","valid_bit":"7"},{"name":"input_seq","role":"data","value":"16"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":6, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[{"name":"imu_snn","role":"start","value":"0","valid_bit":"0"},{"name":"imu_snn","role":"done","value":"0","valid_bit":"1"},{"name":"imu_snn","role":"idle","value":"0","valid_bit":"2"},{"name":"imu_snn","role":"ready","value":"0","valid_bit":"3"},{"name":"imu_snn","role":"auto_start","value":"0","valid_bit":"7"},{"name":"pred_out","role":"data","value":"28"}, {"name":"pred_out","role":"valid","value":"32","valid_bit":"0"},{"name":"logits_out","role":"data","value":"48"}] },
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
	imu_snn {
		gmem {Type I LastRead 1 FirstWrite -1}
		input_seq {Type I LastRead 0 FirstWrite -1}
		pred_out {Type O LastRead -1 FirstWrite 20}
		logits_out {Type O LastRead -1 FirstWrite 9}
		seq {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 {Type IO LastRead -1 FirstWrite -1}
		weights_CONV1_B {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_2 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_3 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_4 {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 {Type IO LastRead -1 FirstWrite -1}
		weights_CONV2_B {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_2 {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 {Type IO LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 {Type IO LastRead -1 FirstWrite -1}
		weights_CONV3_B {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_2 {Type I LastRead -1 FirstWrite -1}
		conv3 {Type IO LastRead -1 FirstWrite -1}
		weights_FC1_B {Type I LastRead -1 FirstWrite -1}
		weights_FC1_W {Type I LastRead -1 FirstWrite -1}
		weights_FC2_B {Type I LastRead -1 FirstWrite -1}
		weights_FC2_W {Type I LastRead -1 FirstWrite -1}}
	imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2 {
		gmem {Type I LastRead 1 FirstWrite -1}
		sext_ln285 {Type I LastRead 0 FirstWrite -1}
		seq {Type O LastRead -1 FirstWrite 2}}
	delta_encode {
		seq {Type I LastRead 9 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in {Type O LastRead -1 FirstWrite 1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 {Type O LastRead -1 FirstWrite 1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 {Type O LastRead -1 FirstWrite 11}}
	delta_encode_Pipeline_VITIS_LOOP_21_2 {
		ref_r {Type I LastRead 0 FirstWrite -1}
		zext_ln17_1 {Type I LastRead 0 FirstWrite -1}
		phi_mul {Type I LastRead 0 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 {Type O LastRead -1 FirstWrite 11}
		seq {Type I LastRead 9 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 {Type O LastRead -1 FirstWrite 11}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 {Type O LastRead -1 FirstWrite 11}}
	conv1_lif_maxpool {
		weights_CONV1_B {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 {Type I LastRead 3 FirstWrite -1}
		p_ZN7weights7CONV1_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_2 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_3 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_4 {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type O LastRead -1 FirstWrite 5}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 {Type O LastRead -1 FirstWrite 5}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 {Type O LastRead -1 FirstWrite 5}}
	conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4 {
		sext_ln55 {Type I LastRead 0 FirstWrite -1}
		mul_ln68 {Type I LastRead 0 FirstWrite -1}
		udiv_ln2 {Type I LastRead 0 FirstWrite -1}
		udiv_ln67_1 {Type I LastRead 0 FirstWrite -1}
		zext_ln61_2 {Type I LastRead 0 FirstWrite -1}
		zext_ln67 {Type I LastRead 0 FirstWrite -1}
		zext_ln67_1 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		rev {Type I LastRead 0 FirstWrite -1}
		icmp_ln67_1 {Type I LastRead 0 FirstWrite -1}
		rev18 {Type I LastRead 0 FirstWrite -1}
		rev21 {Type I LastRead 0 FirstWrite -1}
		acc_03_out {Type O LastRead -1 FirstWrite 4}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 {Type I LastRead 3 FirstWrite -1}
		imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 {Type I LastRead 3 FirstWrite -1}
		p_ZN7weights7CONV1_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_2 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_3 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV1_WE_4 {Type I LastRead -1 FirstWrite -1}}
	conv2_lif_maxpool {
		weights_CONV2_B {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 {Type I LastRead 2 FirstWrite -1}
		p_ZN7weights7CONV2_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_2 {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type O LastRead -1 FirstWrite 5}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 {Type O LastRead -1 FirstWrite 5}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 {Type O LastRead -1 FirstWrite 5}}
	conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4 {
		sext_ln100 {Type I LastRead 0 FirstWrite -1}
		zext_ln113 {Type I LastRead 0 FirstWrite -1}
		udiv_ln1 {Type I LastRead 0 FirstWrite -1}
		zext_ln106_2 {Type I LastRead 0 FirstWrite -1}
		zext_ln112 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		icmp_ln112 {Type I LastRead 0 FirstWrite -1}
		rev {Type I LastRead 0 FirstWrite -1}
		acc_03_out {Type O LastRead -1 FirstWrite 3}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 {Type I LastRead 2 FirstWrite -1}
		p_ZN7weights7CONV2_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV2_WE_2 {Type I LastRead -1 FirstWrite -1}}
	conv3_lif {
		weights_CONV3_B {Type I LastRead -1 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 {Type I LastRead 2 FirstWrite -1}
		p_ZN7weights7CONV3_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_2 {Type I LastRead -1 FirstWrite -1}
		conv3 {Type O LastRead -1 FirstWrite 13}}
	conv3_lif_Pipeline_VITIS_LOOP_148_3 {
		sext_ln145 {Type I LastRead 0 FirstWrite -1}
		zext_ln153 {Type I LastRead 0 FirstWrite -1}
		udiv_ln {Type I LastRead 0 FirstWrite -1}
		zext_ln143 {Type I LastRead 0 FirstWrite -1}
		zext_ln152 {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		rev {Type I LastRead 0 FirstWrite -1}
		rev10 {Type I LastRead 0 FirstWrite -1}
		acc_03_out {Type O LastRead -1 FirstWrite 3}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 {Type I LastRead 2 FirstWrite -1}
		imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 {Type I LastRead 2 FirstWrite -1}
		p_ZN7weights7CONV3_WE_0 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_1 {Type I LastRead -1 FirstWrite -1}
		p_ZN7weights7CONV3_WE_2 {Type I LastRead -1 FirstWrite -1}}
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
	{"Name" : "Latency", "Min" : "123057", "Max" : "123057"}
	, {"Name" : "Interval", "Min" : "123058", "Max" : "123058"}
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
