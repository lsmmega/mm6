.ENUM
	z00
	z01
	z02
	z03
	z04
	z05
	z06
	z07
	z08
	z09
	z0A
	z0B
	z0C
	z0D
	z0E
	z0F
	z10
.ENDENUM

	zbankswitch_index                            = $11
	zfunction_a                                  = $15
	zfunction_x                                  = $16
	zbankswitch_a                                = $17
	zbankswitch_x                                = $18
	zirq_pointer                                 = $1D
	zthread_flag                                 = $21
	zthread_timer                                = $25
	zthread_lo                                   = $29
	zthread_hi                                   = $2D
	zthread_pointer                              = $31
	zthread_index                                = $33
	zthread_upper_bank                           = $34
	zthread_lower_bank                           = $38
	zthread_stack_pointer                        = $3C
	zjoy1_pressed                                = $40
	zjoy1_pressed_bits                           = $42
	zjoy1_pressed_xor                            = $44
	zfade_in_out_flag                            = $46
	zscreen_tiles                                = $47
	zfade_in_out_rate                            = $48
	zlast_bank_data_1                            = $4A
	zlast_bank_data_2                            = $4B
	zlast_bank_select                            = $4C
	ztsa_xcoord_low                              = $4D
	ztsa_ycoord_low                              = $4E
	ztsa_xcoord_high                             = $4F
	ztsa_ycoord_high                             = $50
	zcurrent_stage                               = $51
	zmapset_pointer                              = $52
	zcurrent_mapset_pointer                      = $54
	zscreen_xcoord_low                           = $56
	zscreen_xcoord_high                          = $57
	zscreen_ycoord_low                           = $58
	zscreen_ycoord_high                          = $59
	zxcoord_to_ppu_address_temp                  = $5A
	zdraw_vertical_process_2                     = $5B
	zdraw_screen_upper_ppu_address               = $5C
	zycoord_to_ppu_address_temp                  = $5D
	zdraw_screen_ppu_attibutes                   = $5E
	zdraw_screen_flag                            = $60
	zcoord_to_draw_ram_index                     = $61
	zstage_16x16_tsa_pointer                     = $62
	zcurrent_16x16_tsa_pointer                   = $64
	zstage_32x32_tsa_pointer                     = $66
	zcurrent_32x32_tsa_pointer                   = $68
	zdraw_screen_ppu_address_to_attributes_index = $6A
	zcoord_to_32x32_attributes                   = $6B
	zdraw_vertical_process_1                     = $6C
	zstage_tsa_bank                              = $6E
	zstage_mapset_bank                           = $6F
	zscroll_direction                            = $71
	zobjects_screen_start_pointer                = $74
	zobjects_screen_pointer                      = $76
	zobjects_xcoord_start_pointer                = $78
	zobjects_xcoord_pointer                      = $7A
	zobjects_ycoord_pointer                      = $7C
	zobjects_set_pointer                         = $7E
	zspecific_16x16_tsa_index                    = $80
	ztiles_pointer                               = $81
	ztiles_address                               = $83
	ztiles_ppu_address                           = $85
	ztiles_size                                  = $87
	ztiles_size_rate                             = $88
	ztotal_tiles_size                            = $89
	ztiles_bank                                  = $8A
	zsprites_pointer                             = $8C
	zoam_attributes                              = $8D
	zcurrent_objects_index_handle                = $8F
	zobjects_stack_temp                          = $90
	zobjects_toward                              = $99
	za_button_flag                               = $9A
	zcharge_shot_timer                           = $9B
	zjet_measure                                 = $9C
	zjet_restore_measure                         = $9D
	zmegaman_xcoord_low                          = $9F
	zpower_measure                               = $A5
	z1up                                         = $A9
	zcurrent_megaman_palette_index               = $AE
	zaudio_queue                                 = $B0
	zplayback_flag                               = $C0
	zaudio_C1                                    = $C1
	zaudio_C2                                    = $C2
	zaudio_C3                                    = $C3
	zaudio_C4                                    = $C4
	zinstrument_lo                               = $C5
	zinstrument_hi                               = $C6
	zdec_note_length                             = $C7
	zdec_note_length_rate                        = $C8
	ztempo_hi                                    = $C9
	ztempo_lo                                    = $CA
	zglobal_transpose                            = $CB
	zfade_direction                              = $CC
	zfade_level                                  = $CD
	zsfx_priority                                = $CE
	zsfx_channel                                 = $CF
	zsfx_lo                                      = $D0
	zsfx_hi                                      = $D1
	zsfx_global_transpose                        = $D2
	zsfx_frames                                  = $D3
	zsfx_ads                                     = $D4
	zsfx_ads_remain                              = $D5
	zsfx_loop                                    = $D6
	zsfx_repeat                                  = $D7
	zsfx_pitch_tune                              = $D8
	zaudio_queue_index                           = $D9
	zaudio_queue_x                               = $DA
	zaudio_queue_index_undo                      = $DB
	ztrack_queue                                 = $DC
	zrandom_1                                    = $DF
	zrandom_2                                    = $E0
	zrandom_3                                    = $E1
	zrandom_4                                    = $E2
	zdoor_ycoord                                 = $EF
	zgame_status                                 = $F0
	znmi_wait                                    = $F2
	znmi_frame                                   = $F3
	zirq_flag                                    = $F4
	zscreen_xcoord                               = $F7
	zscreen_vertical_flag                        = $F8
	zscreen_ycoord                               = $F9
	zscreen_horizontal_flag                      = $FA
	znametable_arrangement                       = $FB
	zppu_ctrl                                    = $FC
	zppu_mask                                    = $FD

	astack = $100

;oam
	oam_hi_addr     = 2
	aoam_y          = oam_hi_addr << 8 + 0
	aoam_tiles      = oam_hi_addr << 8 + 1
	aoam_attributes = oam_hi_addr << 8 + 2
	aoam_x          = oam_hi_addr << 8 + 3

	adraw_screen_attributes                  = $300
	adestroy_block_flags                     = $340
	acurrent_background_palette              = $360
	abackground_palette_set                  = $380
	aobject_id                               = $3A0
	aobject_flag                             = $3B7
	aobject_hp                               = $3E5
	aobject_index                            = $3FC
	aobject_hi_pointer                       = $413
	aobject_lo_pointer                       = $42A
	aobject_bank                             = $441
	aobject_frameset_bank                    = $458
	aobject_xcoord_high                      = $46F
	aobject_xcoord_low                       = $486
	aobject_xcoord_fraction                  = $49D
	aobject_ycoord_high                      = $4B4
	aobject_ycoord_low                       = $4CB
	aobject_ycoord_fraction                  = $4E2
	aobject_frameset_length                  = $4F9
	aobject_frameset_process                 = $510
	aobject_frameset_hi_pointer              = $527
	aobject_frameset_lo_pointer              = $53E
	aobject_frameset_timer                   = $555
	airq_ycoord_speed_fraction_1             = $5B1
	airq_ycoord_speed_1                      = $5C8
	airq_ycoord_speed_fraction_2             = $5DF
	airq_ycoord_speed_2                      = $5F6
	airq_ycoord_speed_fraction_3             = $60D
	airq_ycoord_speed_3                      = $624
	acurrent_boss                            = $63D
	aboss_exist_flag                         = $642
	anext_enemy_on_stage                     = $649
	aprevious_enemy_on_stage                 = $64A
	astage_start_gfx_queue                   = $64E
	alast_scrolling_gfx_queue                = $64F
	aget_item_flags                          = $650
	airq_ppu_hi_address                      = $671
	airq_scanline                            = $672
	airq_blizzard_scanline_1                 = $673
	airq_blizzard_scanline_2                 = $674
	airq_screen_coord_1                      = $675
	airq_index                               = $676
	astart_irq_index                         = $677
	airq_screen_coord_2                      = $678
	airq_screen_coord_3                      = $679
	ablizzard_marine_ycoord_offset_collision = $67A
	ademo_play_flag                          = $67D
	ademo_play_timer                         = $67E
	ademo_play_index                         = $67F
	alast_screen_gfx_queue                   = $680
	ademo_play_stage                         = $681
	anametable_temp                          = $682
	acheckpoint_screen                       = $684
	acheckpoint_gfx_queue                    = $685
	acheckpoint_palette_index                = $686
	aweapon_energy                           = $688
	agame_progress                           = $692
	acurrent_weapon                          = $699
	aconveyor_speed                          = $69B
	ascreen_ycoord_offset                    = $69C
	ascreen_xcoord_offset                    = $69D
	alast_screen_palette_index               = $69E
	apalette_bank_select                     = $6A0
	ae_tank                                  = $6A1
	aweapon_menu_cursor                      = $6A2
	acurrent_screen_xcoord                   = $6A7
	acurrent_screen                          = $6A8
	acharge_max_timer                        = $6AB
	aopening_subtitle_timer                  = $6AC
	achannel_instrument                      = $700
	astats_adsr_state                        = $704
	ainvert_vibrato                          = $708
	achannel_volume_duty_cycle               = $70C
	aadsr_volume                             = $710
	achannel_pitch_tune                      = $714
	achannel_pitch_slide                     = $718
	anote                                    = $71C
	afreq_lo                                 = $720
	afreq_hi                                 = $724
	amusic_lo                                = $728
	amusic_hi                                = $72C
	anote_flags                              = $730
	achannel_transpose                       = $734
	anote_length_remain                      = $738
	anote_ads                                = $73C
	anote_ads_remain                         = $740
	achannel_loop_counter                    = $744
	achannel_handle                          = $77C
	adraw_screen_tiles_1                     = $780
	adraw_screen_tiles_2                     = $7B0
	asprites_object_id_ram_index             = $7D9
	agfx_queue                               = $7F0
	agfx_queue_index                         = $7F8
