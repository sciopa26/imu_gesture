# This script segment is generated automatically by AutoPilot

set name imu_cnn_urem_5ns_3ns_2_9_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {urem} IMPL {auto} LATENCY 8 ALLOW_PRAGMA 1
}


set name imu_cnn_mul_5ns_7ns_11_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_sparsemux_7_2_15_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_sparsemux_7_2_15_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_sparsemux_7_2_15_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {onehotencoding_realdef}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_mac_muladd_15ns_9s_28s_28_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_0_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_1_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_conv2_relu_maxpool_p_ZN7weights7CONV2_WE_2_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_conv2_relu_maxpool_weights_CONV2_B_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 84 \
    name imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 \
    op interface \
    ports { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_address0 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_ce0 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_q0 { I 15 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_address1 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_ce1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_q1 { I 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 85 \
    name imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5 \
    op interface \
    ports { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_address0 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_ce0 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_q0 { I 15 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_address1 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_ce1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5_q1 { I 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_5'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 86 \
    name imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6 \
    op interface \
    ports { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6_address0 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6_ce0 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6_q0 { I 15 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6_address1 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6_ce1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6_q1 { I 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_6'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 87 \
    name imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7 \
    op interface \
    ports { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_address1 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_ce1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_we1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7_d1 { O 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_7'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 88 \
    name imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 \
    op interface \
    ports { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address1 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_we1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_d1 { O 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 89 \
    name imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8 \
    op interface \
    ports { imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_address1 { O 8 vector } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_ce1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_we1 { O 1 bit } imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8_d1 { O 15 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_cnn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_8'"
}
}


# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id -1 \
    name ap_ctrl \
    type ap_ctrl \
    reset_level 1 \
    sync_rst true \
    corename ap_ctrl \
    op interface \
    ports { ap_start { I 1 bit } ap_ready { O 1 bit } ap_done { O 1 bit } ap_idle { O 1 bit } } \
} "
}


# Adapter definition:
set PortName ap_clk
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_clock] == "cg_default_interface_gen_clock"} {
eval "cg_default_interface_gen_clock { \
    id -2 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_clk \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-113\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}


# Adapter definition:
set PortName ap_rst
set DataWd 1 
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc cg_default_interface_gen_reset] == "cg_default_interface_gen_reset"} {
eval "cg_default_interface_gen_reset { \
    id -3 \
    name ${PortName} \
    reset_level 1 \
    sync_rst true \
    corename apif_ap_rst \
    data_wd ${DataWd} \
    op interface \
}"
} else {
puts "@W \[IMPL-114\] Cannot find bus interface model in the library. Ignored generation of bus interface for '${PortName}'"
}
}



# merge
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_end
    cg_default_interface_gen_bundle_end
    AESL_LIB_XILADAPTER::native_axis_end
}


# flow_control definition:
set InstName imu_cnn_flow_control_loop_pipe_sequential_init_U
set CompName imu_cnn_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix imu_cnn_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


