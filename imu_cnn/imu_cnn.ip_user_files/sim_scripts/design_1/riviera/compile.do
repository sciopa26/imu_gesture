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

vlog -work xpm  -incr -l axi_vip_v1_1_23 -l smartconnect_v1_0 -l processing_system7_vip_v1_0_25 "+incdir+../../../../../../../../vivado/2026.1/data/rsb/busdef" "+incdir+../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/df05/hdl" "+incdir+../../../../imu_cnn.gen/sources_1/bd/design_1/ip/design_1_imu_cnn_0_0/drivers/imu_cnn_v1_0/src" "+incdir+../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+/home/daniele/vivado/2026.1/data/xilinx_vip/include" -l xilinx_vip -l xpm -l xil_defaultlib -l proc_sys_reset_v5_0_17 \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93  -incr \
"/home/daniele/vivado/2026.1/data/ip/xpm/xpm_VCOMP.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_processing_system7_0_0/design_1_processing_system7_0_0_sim_netlist.vhdl" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_control_s_axi.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_0_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_1_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_2_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_3_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool_p_ZN7weights7CONV1_WE_4_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv1_relu_maxpool_weights_CONV1_B_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv2_relu_maxpool.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv2_relu_maxpool_weights_CONV2_B_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv3_RAM_2P_BRAM_1R1W.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv3_relu.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_0_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_1_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv3_relu_p_ZN7weights7CONV3_WE_2_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_conv3_relu_weights_CONV3_B_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_flow_control_loop_pipe_sequential_init.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_139_2_VITIS_LOOP_140_3.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_147_4.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Bbkb.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_156_5_VITIS_LOOP_158_6_weights_FC1_Wcud.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8_weights_FC2_W_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_182_9.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gap_fc_logits_argmax_weights_FC2_B_ROM_AUTO_1R.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_gmem_m_axi.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_RAM_2P_BRAMhbi.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_RAM_2P_BRAMkbM.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_seq_RAM_2P_BRAM_1R1W.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_imu_cnn_Pipeline_VITIS_LOOP_216_1_VITIS_LOOP_217_2.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mac_muladd_4ns_3ns_5ns_7_4_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mac_muladd_15ns_9s_28s_28_4_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mac_muladd_16s_8s_28s_28_4_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mac_muladd_16s_9s_28s_28_4_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mac_muladd_24s_8s_32s_32_4_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mul_3ns_5ns_7_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mul_5ns_5ns_8_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mul_5ns_7ns_11_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mul_6ns_8ns_13_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mul_7ns_9ns_15_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_mul_64ns_66ns_129_5_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_sparsemux_7_2_15_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_sparsemux_9_3_20_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_sparsemux_11_3_16_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_sparsemux_65_5_16_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_sparsemux_129_6_24_1_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_urem_5ns_3ns_2_9_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_urem_6ns_3ns_2_10_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_urem_6ns_4ns_3_10_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn_urem_7ns_4ns_3_11_1.vhd" \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/f241/hdl/vhdl/imu_cnn.vhd" \
"../../../bd/design_1/ip/design_1_imu_cnn_0_0/sim/design_1_imu_cnn_0_0.vhd" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/design_1_smartconnect_0_0_sim_netlist.vhdl" \

vcom -work proc_sys_reset_v5_0_17 -93  -incr \
"../../../../imu_cnn.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib -93  -incr \
"../../../bd/design_1/ip/design_1_proc_sys_reset_0_0/sim/design_1_proc_sys_reset_0_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_mem_intercon_imp_auto_pc_0/design_1_axi_mem_intercon_imp_auto_pc_0_sim_netlist.vhdl" \
"../../../bd/design_1/ip/design_1_axi_mem_intercon_imp_auto_us_0/design_1_axi_mem_intercon_imp_auto_us_0_sim_netlist.vhdl" \
"../../../bd/design_1/sim/design_1.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

