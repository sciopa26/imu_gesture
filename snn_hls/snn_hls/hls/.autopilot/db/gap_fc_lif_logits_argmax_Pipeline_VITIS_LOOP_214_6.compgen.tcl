# This script segment is generated automatically by AutoPilot

if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_sparsemux_129_6_16_1_1 BINDTYPE {op} TYPE {sparsemux} IMPL {compactencoding_dontcare}
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_mac_muladd_16s_8s_28s_28_4_1 BINDTYPE {op} TYPE {all} IMPL {dsp_slice} LATENCY 3
}


if {${::AESL::PGuard_rtl_comp_handler}} {
	::AP::rtl_comp_handler imu_snn_gap_fc_lif_logits_argmax_Pipeline_VITIS_LOOP_214_6_weights_FC1_W_ROM_AUTO_1R BINDTYPE {storage} TYPE {rom} IMPL {auto} LATENCY 2 ALLOW_PRAGMA 1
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
    id 369 \
    name sext_ln213 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_sext_ln213 \
    op interface \
    ports { sext_ln213 { I 11 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 370 \
    name zext_ln216 \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_zext_ln216 \
    op interface \
    ports { zext_ln216 { I 11 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 371 \
    name gap_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_reload \
    op interface \
    ports { gap_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 372 \
    name gap_1_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_1_reload \
    op interface \
    ports { gap_1_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 373 \
    name gap_2_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_2_reload \
    op interface \
    ports { gap_2_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 374 \
    name gap_3_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_3_reload \
    op interface \
    ports { gap_3_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 375 \
    name gap_4_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_4_reload \
    op interface \
    ports { gap_4_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 376 \
    name gap_5_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_5_reload \
    op interface \
    ports { gap_5_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 377 \
    name gap_6_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_6_reload \
    op interface \
    ports { gap_6_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 378 \
    name gap_7_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_7_reload \
    op interface \
    ports { gap_7_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 379 \
    name gap_8_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_8_reload \
    op interface \
    ports { gap_8_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 380 \
    name gap_9_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_9_reload \
    op interface \
    ports { gap_9_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 381 \
    name gap_10_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_10_reload \
    op interface \
    ports { gap_10_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 382 \
    name gap_11_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_11_reload \
    op interface \
    ports { gap_11_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 383 \
    name gap_12_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_12_reload \
    op interface \
    ports { gap_12_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 384 \
    name gap_13_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_13_reload \
    op interface \
    ports { gap_13_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 385 \
    name gap_14_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_14_reload \
    op interface \
    ports { gap_14_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 386 \
    name gap_15_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_15_reload \
    op interface \
    ports { gap_15_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 387 \
    name gap_16_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_16_reload \
    op interface \
    ports { gap_16_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 388 \
    name gap_17_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_17_reload \
    op interface \
    ports { gap_17_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 389 \
    name gap_18_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_18_reload \
    op interface \
    ports { gap_18_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 390 \
    name gap_19_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_19_reload \
    op interface \
    ports { gap_19_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 391 \
    name gap_20_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_20_reload \
    op interface \
    ports { gap_20_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 392 \
    name gap_21_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_21_reload \
    op interface \
    ports { gap_21_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 393 \
    name gap_22_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_22_reload \
    op interface \
    ports { gap_22_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 394 \
    name gap_23_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_23_reload \
    op interface \
    ports { gap_23_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 395 \
    name gap_24_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_24_reload \
    op interface \
    ports { gap_24_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 396 \
    name gap_25_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_25_reload \
    op interface \
    ports { gap_25_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 397 \
    name gap_26_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_26_reload \
    op interface \
    ports { gap_26_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 398 \
    name gap_27_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_27_reload \
    op interface \
    ports { gap_27_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 399 \
    name gap_28_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_28_reload \
    op interface \
    ports { gap_28_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 400 \
    name gap_29_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_29_reload \
    op interface \
    ports { gap_29_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 401 \
    name gap_30_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_30_reload \
    op interface \
    ports { gap_30_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 402 \
    name gap_31_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_31_reload \
    op interface \
    ports { gap_31_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 403 \
    name gap_32_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_32_reload \
    op interface \
    ports { gap_32_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 404 \
    name gap_33_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_33_reload \
    op interface \
    ports { gap_33_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 405 \
    name gap_34_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_34_reload \
    op interface \
    ports { gap_34_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 406 \
    name gap_35_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_35_reload \
    op interface \
    ports { gap_35_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 407 \
    name gap_36_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_36_reload \
    op interface \
    ports { gap_36_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 408 \
    name gap_37_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_37_reload \
    op interface \
    ports { gap_37_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 409 \
    name gap_38_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_38_reload \
    op interface \
    ports { gap_38_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 410 \
    name gap_39_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_39_reload \
    op interface \
    ports { gap_39_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 411 \
    name gap_40_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_40_reload \
    op interface \
    ports { gap_40_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 412 \
    name gap_41_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_41_reload \
    op interface \
    ports { gap_41_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 413 \
    name gap_42_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_42_reload \
    op interface \
    ports { gap_42_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 414 \
    name gap_43_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_43_reload \
    op interface \
    ports { gap_43_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 415 \
    name gap_44_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_44_reload \
    op interface \
    ports { gap_44_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 416 \
    name gap_45_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_45_reload \
    op interface \
    ports { gap_45_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 417 \
    name gap_46_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_46_reload \
    op interface \
    ports { gap_46_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 418 \
    name gap_47_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_47_reload \
    op interface \
    ports { gap_47_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 419 \
    name gap_48_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_48_reload \
    op interface \
    ports { gap_48_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 420 \
    name gap_49_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_49_reload \
    op interface \
    ports { gap_49_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 421 \
    name gap_50_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_50_reload \
    op interface \
    ports { gap_50_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 422 \
    name gap_51_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_51_reload \
    op interface \
    ports { gap_51_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 423 \
    name gap_52_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_52_reload \
    op interface \
    ports { gap_52_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 424 \
    name gap_53_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_53_reload \
    op interface \
    ports { gap_53_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 425 \
    name gap_54_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_54_reload \
    op interface \
    ports { gap_54_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 426 \
    name gap_55_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_55_reload \
    op interface \
    ports { gap_55_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 427 \
    name gap_56_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_56_reload \
    op interface \
    ports { gap_56_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 428 \
    name gap_57_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_57_reload \
    op interface \
    ports { gap_57_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 429 \
    name gap_58_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_58_reload \
    op interface \
    ports { gap_58_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 430 \
    name gap_59_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_59_reload \
    op interface \
    ports { gap_59_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 431 \
    name gap_60_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_60_reload \
    op interface \
    ports { gap_60_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 432 \
    name gap_61_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_61_reload \
    op interface \
    ports { gap_61_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 433 \
    name gap_62_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_62_reload \
    op interface \
    ports { gap_62_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 434 \
    name gap_63_reload \
    type other \
    dir I \
    reset_level 1 \
    sync_rst true \
    corename dc_gap_63_reload \
    op interface \
    ports { gap_63_reload { I 16 vector } } \
} "
}

# Direct connection:
if {${::AESL::PGuard_autoexp_gen}} {
eval "cg_default_interface_gen_dc { \
    id 435 \
    name phi_ln216_out \
    type other \
    dir O \
    reset_level 1 \
    sync_rst true \
    corename dc_phi_ln216_out \
    op interface \
    ports { phi_ln216_out { O 24 vector } phi_ln216_out_ap_vld { O 1 bit } } \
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


