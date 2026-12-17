set moduleName conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4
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
set C_modelName {conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
dict set ap_memory_interface_dict imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 { MEM_WIDTH 1 MEM_SIZE 78 MASTER_TYPE BRAM_CTRL MEM_ADDRESS_MODE WORD_ADDRESS PACKAGE_IO port READ_LATENCY 1 }
set C_modelArgList {
	{ sext_ln55 int 13 regular  }
	{ mul_ln68 int 8 regular  }
	{ udiv_ln2 int 7 regular  }
	{ udiv_ln67_1 int 7 regular  }
	{ zext_ln61_2 int 4 regular  }
	{ zext_ln67 int 4 regular  }
	{ zext_ln67_1 int 4 regular  }
	{ empty int 3 regular  }
	{ rev int 1 regular  }
	{ icmp_ln67_1 int 1 regular  }
	{ rev18 int 1 regular  }
	{ rev21 int 1 regular  }
	{ acc_03_out int 24 regular {pointer 1}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 int 1 regular {array 78 { 1 1 } 1 1 } {global 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "sext_ln55", "interface" : "wire", "bitwidth" : 13, "direction" : "READONLY"} , 
 	{ "Name" : "mul_ln68", "interface" : "wire", "bitwidth" : 8, "direction" : "READONLY"} , 
 	{ "Name" : "udiv_ln2", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "udiv_ln67_1", "interface" : "wire", "bitwidth" : 7, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln61_2", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln67", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln67_1", "interface" : "wire", "bitwidth" : 4, "direction" : "READONLY"} , 
 	{ "Name" : "empty", "interface" : "wire", "bitwidth" : 3, "direction" : "READONLY"} , 
 	{ "Name" : "rev", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "icmp_ln67_1", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "rev18", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "rev21", "interface" : "wire", "bitwidth" : 1, "direction" : "READONLY"} , 
 	{ "Name" : "acc_03_out", "interface" : "wire", "bitwidth" : 24, "direction" : "WRITEONLY"} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} , 
 	{ "Name" : "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "interface" : "memory", "bitwidth" : 1, "direction" : "READONLY", "extern" : 0} ]}
# RTL Port declarations: 
set portNum 80
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ sext_ln55 sc_in sc_lv 13 signal 0 } 
	{ mul_ln68 sc_in sc_lv 8 signal 1 } 
	{ udiv_ln2 sc_in sc_lv 7 signal 2 } 
	{ udiv_ln67_1 sc_in sc_lv 7 signal 3 } 
	{ zext_ln61_2 sc_in sc_lv 4 signal 4 } 
	{ zext_ln67 sc_in sc_lv 4 signal 5 } 
	{ zext_ln67_1 sc_in sc_lv 4 signal 6 } 
	{ empty sc_in sc_lv 3 signal 7 } 
	{ rev sc_in sc_lv 1 signal 8 } 
	{ icmp_ln67_1 sc_in sc_lv 1 signal 9 } 
	{ rev18 sc_in sc_lv 1 signal 10 } 
	{ rev21 sc_in sc_lv 1 signal 11 } 
	{ acc_03_out sc_out sc_lv 24 signal 12 } 
	{ acc_03_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address0 sc_out sc_lv 7 signal 13 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce0 sc_out sc_logic 1 signal 13 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q0 sc_in sc_lv 1 signal 13 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address1 sc_out sc_lv 7 signal 13 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce1 sc_out sc_logic 1 signal 13 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q1 sc_in sc_lv 1 signal 13 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address0 sc_out sc_lv 7 signal 14 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce0 sc_out sc_logic 1 signal 14 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q0 sc_in sc_lv 1 signal 14 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address1 sc_out sc_lv 7 signal 14 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce1 sc_out sc_logic 1 signal 14 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q1 sc_in sc_lv 1 signal 14 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address0 sc_out sc_lv 7 signal 15 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce0 sc_out sc_logic 1 signal 15 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q0 sc_in sc_lv 1 signal 15 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address1 sc_out sc_lv 7 signal 15 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce1 sc_out sc_logic 1 signal 15 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q1 sc_in sc_lv 1 signal 15 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address0 sc_out sc_lv 7 signal 16 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce0 sc_out sc_logic 1 signal 16 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q0 sc_in sc_lv 1 signal 16 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address1 sc_out sc_lv 7 signal 16 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce1 sc_out sc_logic 1 signal 16 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q1 sc_in sc_lv 1 signal 16 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address0 sc_out sc_lv 7 signal 17 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce0 sc_out sc_logic 1 signal 17 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q0 sc_in sc_lv 1 signal 17 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address1 sc_out sc_lv 7 signal 17 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce1 sc_out sc_logic 1 signal 17 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q1 sc_in sc_lv 1 signal 17 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address0 sc_out sc_lv 7 signal 18 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce0 sc_out sc_logic 1 signal 18 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q0 sc_in sc_lv 1 signal 18 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address1 sc_out sc_lv 7 signal 18 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce1 sc_out sc_logic 1 signal 18 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q1 sc_in sc_lv 1 signal 18 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address0 sc_out sc_lv 7 signal 19 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce0 sc_out sc_logic 1 signal 19 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q0 sc_in sc_lv 1 signal 19 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address1 sc_out sc_lv 7 signal 19 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce1 sc_out sc_logic 1 signal 19 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q1 sc_in sc_lv 1 signal 19 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address0 sc_out sc_lv 7 signal 20 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce0 sc_out sc_logic 1 signal 20 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q0 sc_in sc_lv 1 signal 20 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address1 sc_out sc_lv 7 signal 20 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce1 sc_out sc_logic 1 signal 20 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q1 sc_in sc_lv 1 signal 20 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address0 sc_out sc_lv 7 signal 21 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce0 sc_out sc_logic 1 signal 21 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q0 sc_in sc_lv 1 signal 21 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address1 sc_out sc_lv 7 signal 21 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce1 sc_out sc_logic 1 signal 21 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q1 sc_in sc_lv 1 signal 21 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address0 sc_out sc_lv 7 signal 22 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce0 sc_out sc_logic 1 signal 22 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q0 sc_in sc_lv 1 signal 22 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address1 sc_out sc_lv 7 signal 22 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce1 sc_out sc_logic 1 signal 22 } 
	{ imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q1 sc_in sc_lv 1 signal 22 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "sext_ln55", "direction": "in", "datatype": "sc_lv", "bitwidth":13, "type": "signal", "bundle":{"name": "sext_ln55", "role": "default" }} , 
 	{ "name": "mul_ln68", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "mul_ln68", "role": "default" }} , 
 	{ "name": "udiv_ln2", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "udiv_ln2", "role": "default" }} , 
 	{ "name": "udiv_ln67_1", "direction": "in", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "udiv_ln67_1", "role": "default" }} , 
 	{ "name": "zext_ln61_2", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "zext_ln61_2", "role": "default" }} , 
 	{ "name": "zext_ln67", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "zext_ln67", "role": "default" }} , 
 	{ "name": "zext_ln67_1", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "zext_ln67_1", "role": "default" }} , 
 	{ "name": "empty", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "empty", "role": "default" }} , 
 	{ "name": "rev", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "rev", "role": "default" }} , 
 	{ "name": "icmp_ln67_1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "icmp_ln67_1", "role": "default" }} , 
 	{ "name": "rev18", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "rev18", "role": "default" }} , 
 	{ "name": "rev21", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "rev21", "role": "default" }} , 
 	{ "name": "acc_03_out", "direction": "out", "datatype": "sc_lv", "bitwidth":24, "type": "signal", "bundle":{"name": "acc_03_out", "role": "default" }} , 
 	{ "name": "acc_03_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "acc_03_out", "role": "ap_vld" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7", "role": "q1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address0", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "role": "address0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce0", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "role": "ce0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q0", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "role": "q0" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address1", "direction": "out", "datatype": "sc_lv", "bitwidth":7, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "role": "address1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce1", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "role": "ce1" }} , 
 	{ "name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q1", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8", "role": "q1" }}  ]}

set ArgLastReadFirstWriteLatency {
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
		p_ZN7weights7CONV1_WE_4 {Type I LastRead -1 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "18", "Max" : "18"}
	, {"Name" : "Interval", "Min" : "13", "Max" : "13"}
]}

set PipelineEnableSignalInfo {[
	{"Pipeline" : "0", "EnableSignal" : "ap_enable_pp0"}
]}

set Spec2ImplPortList { 
	sext_ln55 { ap_none {  { sext_ln55 in_data 0 13 } } }
	mul_ln68 { ap_none {  { mul_ln68 in_data 0 8 } } }
	udiv_ln2 { ap_none {  { udiv_ln2 in_data 0 7 } } }
	udiv_ln67_1 { ap_none {  { udiv_ln67_1 in_data 0 7 } } }
	zext_ln61_2 { ap_none {  { zext_ln61_2 in_data 0 4 } } }
	zext_ln67 { ap_none {  { zext_ln67 in_data 0 4 } } }
	zext_ln67_1 { ap_none {  { zext_ln67_1 in_data 0 4 } } }
	empty { ap_none {  { empty in_data 0 3 } } }
	rev { ap_none {  { rev in_data 0 1 } } }
	icmp_ln67_1 { ap_none {  { icmp_ln67_1 in_data 0 1 } } }
	rev18 { ap_none {  { rev18 in_data 0 1 } } }
	rev21 { ap_none {  { rev21 in_data 0 1 } } }
	acc_03_out { ap_vld {  { acc_03_out out_data 1 24 }  { acc_03_out_ap_vld out_vld 1 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q1 MemPortDOUT2 0 1 } } }
	imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 { ap_memory {  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address0 mem_address 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce0 mem_ce 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q0 mem_dout 0 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address1 MemPortADDR2 1 7 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce1 MemPortCE2 1 1 }  { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q1 MemPortDOUT2 0 1 } } }
}
