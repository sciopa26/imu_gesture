# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_sparsemux_65_5_16_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_cnn_gap_fc_logits_argmax_Pipeline_VITIS_LOOP_171_8_weights_FC2_W_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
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
    id 345 \
    name sext_ln170 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln170 \
    op interface \
    ports { sext_ln170 { I 10 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 346 \
    name zext_ln173 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_zext_ln173 \
    op interface \
    ports { zext_ln173 { I 7 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 347 \
    name dense1_333_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_333_reload \
    op interface \
    ports { dense1_333_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 348 \
    name dense1_345_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_345_reload \
    op interface \
    ports { dense1_345_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 349 \
    name dense1_357_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_357_reload \
    op interface \
    ports { dense1_357_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 350 \
    name dense1_369_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_369_reload \
    op interface \
    ports { dense1_369_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 351 \
    name dense1_3711_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3711_reload \
    op interface \
    ports { dense1_3711_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 352 \
    name dense1_3813_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3813_reload \
    op interface \
    ports { dense1_3813_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 353 \
    name dense1_3915_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_3915_reload \
    op interface \
    ports { dense1_3915_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 354 \
    name dense1_4017_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4017_reload \
    op interface \
    ports { dense1_4017_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 355 \
    name dense1_4119_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4119_reload \
    op interface \
    ports { dense1_4119_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 356 \
    name dense1_4221_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4221_reload \
    op interface \
    ports { dense1_4221_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 357 \
    name dense1_4323_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4323_reload \
    op interface \
    ports { dense1_4323_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 358 \
    name dense1_4425_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4425_reload \
    op interface \
    ports { dense1_4425_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 359 \
    name dense1_4527_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4527_reload \
    op interface \
    ports { dense1_4527_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 360 \
    name dense1_4629_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4629_reload \
    op interface \
    ports { dense1_4629_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 361 \
    name dense1_4731_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4731_reload \
    op interface \
    ports { dense1_4731_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 362 \
    name dense1_4833_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4833_reload \
    op interface \
    ports { dense1_4833_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 363 \
    name dense1_4935_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_4935_reload \
    op interface \
    ports { dense1_4935_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 364 \
    name dense1_5037_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5037_reload \
    op interface \
    ports { dense1_5037_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 365 \
    name dense1_5139_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5139_reload \
    op interface \
    ports { dense1_5139_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 366 \
    name dense1_5241_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5241_reload \
    op interface \
    ports { dense1_5241_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 367 \
    name dense1_5343_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5343_reload \
    op interface \
    ports { dense1_5343_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 368 \
    name dense1_5445_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5445_reload \
    op interface \
    ports { dense1_5445_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 369 \
    name dense1_5547_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5547_reload \
    op interface \
    ports { dense1_5547_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 370 \
    name dense1_5649_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5649_reload \
    op interface \
    ports { dense1_5649_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 371 \
    name dense1_5751_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5751_reload \
    op interface \
    ports { dense1_5751_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 372 \
    name dense1_5853_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5853_reload \
    op interface \
    ports { dense1_5853_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 373 \
    name dense1_5955_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_5955_reload \
    op interface \
    ports { dense1_5955_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 374 \
    name dense1_6057_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6057_reload \
    op interface \
    ports { dense1_6057_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 375 \
    name dense1_6159_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6159_reload \
    op interface \
    ports { dense1_6159_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 376 \
    name dense1_6261_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6261_reload \
    op interface \
    ports { dense1_6261_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 377 \
    name dense1_6363_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6363_reload \
    op interface \
    ports { dense1_6363_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 378 \
    name dense1_6465_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_dense1_6465_reload \
    op interface \
    ports { dense1_6465_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 379 \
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


