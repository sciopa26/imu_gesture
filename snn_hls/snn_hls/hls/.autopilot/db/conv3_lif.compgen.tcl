# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_conv3_lif_weights_CONV3_B_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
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
    id 164 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address0 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 165 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_address0 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 166 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_address0 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 167 \
    name conv3 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename conv3 \
    op interface \
    ports { conv3_address1 { O 10 vector } conv3_ce1 { O 1 bit } conv3_we1 { O 1 bit } conv3_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'conv3'"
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


