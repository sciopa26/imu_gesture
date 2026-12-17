# This script segment is generated automatically by AutoPilot

set name imu_snn_mul_64ns_66ns_129_5_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 4 ALLOW_PRAGMA 1
}


set name imu_snn_urem_6ns_4ns_3_10_seq_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {urem} IMPL {auto_seq} LATENCY 9 ALLOW_PRAGMA 1
}


set name imu_snn_mul_5ns_7ns_11_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


set name imu_snn_mul_7ns_9ns_15_1_1
if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $name BINDTYPE {op} TYPE {mul} IMPL {auto} LATENCY 0 ALLOW_PRAGMA 1
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_mac_muladd_24s_12ns_36s_36_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_conv1_lif_maxpool_weights_CONV1_B_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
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
    id 92 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 93 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_0'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 94 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 95 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_2'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 96 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_3'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 97 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_4'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 98 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_5'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 99 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_6'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 100 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_7'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 101 \
    name imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 \
    reset_level 1 \
    sync_rst true \
    dir I \
    corename imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address0 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce0 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q0 { I 1 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_address1 { O 7 vector } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8_q1 { I 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_const_int_ap_fixed_16_8_ap_q_mode_5_ap_o_mode_3_0_spikes_in_8'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 102 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_address1 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_we1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 103 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_address1 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_we1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_1'"
}
}


# XIL_BRAM:
if {${::AESL::PGuard_autoexp_gen}} {
if {[info proc ::AESL_LIB_XILADAPTER::xil_bram_gen] == "::AESL_LIB_XILADAPTER::xil_bram_gen"} {
eval "::AESL_LIB_XILADAPTER::xil_bram_gen { \
    id 104 \
    name imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 \
    reset_level 1 \
    sync_rst true \
    dir O \
    corename imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2 \
    op interface \
    ports { imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_address1 { O 8 vector } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_ce1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_we1 { O 1 bit } imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2_d1 { O 1 vector } } \
} "
} else {
puts "@W \[IMPL-110\] Cannot find bus interface model in the library. Ignored generation of bus interface for 'imu_snn_ap_fixed_16_8_5_3_0_const_int_ap_fixed_16_8_5_3_0_pool1_2'"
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


