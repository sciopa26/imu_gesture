transcript off
onbreak {quit -force}
onerror {quit -force}
transcript on

vlib work
vlib riviera/xilinx_vip
vlib riviera/xpm
vlib riviera/xil_defaultlib
vlib riviera/proc_sys_reset_v5_0_17

vmap xilinx_vip riviera/xilinx_vip
vmap xpm riviera/xpm
vmap xil_defaultlib riviera/xil_defaultlib
vmap proc_sys_reset_v5_0_17 riviera/proc_sys_reset_v5_0_17

vlog -work xilinx_vip  -incr -l axi_vip_v1_1_23 -l smartconnect_v1_0 -l processing_system7_vip_v1_0_25 "+incdir+/home/daniele/vivado/2026.1/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l proc_sys_reset_v5_0_17 \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/axi_vip_if.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/clk_vip_if.sv" \
"/home/daniele/vivado/2026.1/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -l axi_vip_v1_1_23 -l smartconnect_v1_0 -l processing_system7_vip_v1_0_25 "+incdir+../../../../../../../../vivado/2026.1/data/rsb/busdef" "+incdir+../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/df05/hdl" "+incdir+../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../imu_snn.gen/sources_1/bd/design_1/ip/design_1_imu_snn_0_0/drivers/imu_snn_v1_0/src" "+incdir+/home/daniele/vivado/2026.1/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l proc_sys_reset_v5_0_17 \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0_sim_netlist.vhdl" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/design_1_smartconnect_0_0_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_proc_sys_reset_0_0/sim/design_1_proc_sys_reset_0_0.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_control_s_axi.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_0_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_1_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_2_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_3_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_Pipeline_VITIS_LOOP_63_4_p_ZN7weights7CONV1_WE_4_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv1_lif_maxpool_weights_CONV1_B_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv2_lif_maxpool.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv2_lif_maxpool_Pipeline_VITIS_LOOP_108_4_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv2_lif_maxpool_weights_CONV2_B_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_lif.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_0_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_1_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_lif_Pipeline_VITIS_LOOP_148_3_p_ZN7weights7CONV3_WE_2_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_lif_weights_CONV3_B_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_conv3_RAM_2P_BRAM_1R1W.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_delta_encode.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_delta_encode_Pipeline_VITIS_LOOP_21_2.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_flow_control_loop_pipe_sequential_init.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_191_2_VITIS_LOOP_192_3.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_203_4.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6_weights_FC1_W_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_221_7.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9_weights_FC2_W_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_249_10.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_weights_FC1_B_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gap_fc_lif_logits_argmax_weights_FC2_B_ROM_AUTO_1R.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_gmem_m_axi.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_RAM_2P_BRAM_1lbW.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_RAM_2P_BRAM_1ocq.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_bkb.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_imu_snn_Pipeline_VITIS_LOOP_285_1_VITIS_LOOP_286_2.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mac_muladd_16s_9s_28s_28_4_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mac_muladd_16s_10s_28s_28_4_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mac_muladd_24s_12ns_36s_36_2_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mac_muladd_24s_12ns_36s_36_4_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mul_3ns_5ns_7_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mul_4ns_6ns_9_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mul_5ns_7ns_11_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mul_6ns_8ns_13_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mul_7ns_9ns_15_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_mul_64ns_66ns_129_5_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_seq_RAM_2P_BRAM_1R1W.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_sparsemux_7_2_1_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_sparsemux_9_3_20_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_sparsemux_11_3_1_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_sparsemux_65_5_16_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_sparsemux_129_6_8_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_sparsemux_129_6_16_1_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_urem_5ns_3ns_2_9_seq_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_urem_6ns_4ns_3_10_seq_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn_urem_7ns_4ns_3_11_1.vhd" \
"../../../../imu_snn.gen/sources_1/bd/design_1/ipshared/96dd/hdl/vhdl/imu_snn.vhd" \
"../../../bd/design_1/ip/design_1_imu_snn_0_0/sim/design_1_imu_snn_0_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_mem_intercon_imp_auto_pc_0/design_1_axi_mem_intercon_imp_auto_pc_0_sim_netlist.vhdl" \
"../../../bd/design_1/ip/design_1_axi_mem_intercon_imp_auto_us_0/design_1_axi_mem_intercon_imp_auto_us_0_sim_netlist.vhdl" \
"../../../bd/design_1/sim/design_1.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

