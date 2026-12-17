# This script segment is generated automatically by AutoPilot

set name imu_snn_urem_5ns_3ns_2_9_seq_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {urem} IMPL {auto_seq} LATENCY 8 ALLOW_PRAGMA 1
}


set name imu_snn_mul_4ns_6ns_9_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_conv2_lif_maxpool_weights_CONV2_B_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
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
    id 135 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_address0 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 136 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_address0 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 137 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_address0 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_q0 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 138 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_address1 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_we1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 139 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_address1 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_we1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 140 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_address1 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_we1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool2_4'"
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


