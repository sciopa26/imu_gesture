# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_sparsemux_65_5_16_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_mac_muladd_16s_10s_28s_28_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_238_9_weights_FC2_W_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
}


# clear list
if {${::AESL::PGuard_autoexp_gen}} {
    cg_default_interface_gen_dc_begin
    cg_default_interface_gen_bundle_begin
    AESL_LIB_XILADAPTER::native_axis_begin
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 445 \
    name sext_ln237 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln237 \
    op interface \
    ports { sext_ln237 { I 11 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 446 \
    name zext_ln240 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_zext_ln240 \
    op interface \
    ports { zext_ln240 { I 8 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 447 \
    name dense1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1 \
    op interface \
    ports { dense1 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 448 \
    name dense1_1 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_1 \
    op interface \
    ports { dense1_1 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 449 \
    name dense1_2 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_2 \
    op interface \
    ports { dense1_2 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 450 \
    name dense1_3 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3 \
    op interface \
    ports { dense1_3 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 451 \
    name dense1_4 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4 \
    op interface \
    ports { dense1_4 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 452 \
    name dense1_5 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5 \
    op interface \
    ports { dense1_5 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 453 \
    name dense1_6 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6 \
    op interface \
    ports { dense1_6 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 454 \
    name dense1_7 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_7 \
    op interface \
    ports { dense1_7 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 455 \
    name dense1_8 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_8 \
    op interface \
    ports { dense1_8 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 456 \
    name dense1_9 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_9 \
    op interface \
    ports { dense1_9 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 457 \
    name dense1_10 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_10 \
    op interface \
    ports { dense1_10 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 458 \
    name dense1_11 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_11 \
    op interface \
    ports { dense1_11 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 459 \
    name dense1_12 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_12 \
    op interface \
    ports { dense1_12 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 460 \
    name dense1_13 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_13 \
    op interface \
    ports { dense1_13 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 461 \
    name dense1_14 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_14 \
    op interface \
    ports { dense1_14 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 462 \
    name dense1_15 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_15 \
    op interface \
    ports { dense1_15 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 463 \
    name dense1_16 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_16 \
    op interface \
    ports { dense1_16 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 464 \
    name dense1_17 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_17 \
    op interface \
    ports { dense1_17 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 465 \
    name dense1_18 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_18 \
    op interface \
    ports { dense1_18 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 466 \
    name dense1_19 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_19 \
    op interface \
    ports { dense1_19 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 467 \
    name dense1_20 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_20 \
    op interface \
    ports { dense1_20 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 468 \
    name dense1_21 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_21 \
    op interface \
    ports { dense1_21 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 469 \
    name dense1_22 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_22 \
    op interface \
    ports { dense1_22 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 470 \
    name dense1_23 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_23 \
    op interface \
    ports { dense1_23 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 471 \
    name dense1_24 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_24 \
    op interface \
    ports { dense1_24 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 472 \
    name dense1_25 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_25 \
    op interface \
    ports { dense1_25 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 473 \
    name dense1_26 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_26 \
    op interface \
    ports { dense1_26 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 474 \
    name dense1_27 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_27 \
    op interface \
    ports { dense1_27 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 475 \
    name dense1_28 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_28 \
    op interface \
    ports { dense1_28 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 476 \
    name dense1_29 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_29 \
    op interface \
    ports { dense1_29 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 477 \
    name dense1_30 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_30 \
    op interface \
    ports { dense1_30 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 478 \
    name dense1_31 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_31 \
    op interface \
    ports { dense1_31 { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 479 \
    name add_i_i_phi_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_add_i_i_phi_out \
    op interface \
    ports { add_i_i_phi_out { O 28 vector } add_i_i_phi_out_ap_vld { O 1 bit } } \
} "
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
set InstName imu_snn_flow_control_loop_pipe_sequential_init_U
set CompName imu_snn_flow_control_loop_pipe_sequential_init
set name flow_control_loop_pipe_sequential_init
if {${::AESL::PGuard_autocg_gen} && ${::AESL::PGuard_autocg_ipmgen}} {
if {[info proc ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control] == "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control"} {
eval "::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control { \
    name ${name} \
    prefix imu_snn_ \
}"
} else {
puts "@W \[IMPL-107\] Cannot find ::AESL_LIB_VIRTEX::xil_gen_UPC_flow_control, check your platform lib"
}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler $CompName BINDTYPE interface TYPE internal_upc_flow_control INSTNAME $InstName
}


