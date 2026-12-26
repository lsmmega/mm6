_asm_beat_plate_already_got:
	RTS

_asm_get_weapon:
	LDA agot_beat_plate_flags
	BMI _asm_beat_plate_already_got
	LDA z:zcurrent_stage
	PHA
	LDA #$05
	JSR _init_stage
	LDA #$07
	STA z:zscreen_xcoord_high
	PLA
	STA z:zcurrent_stage
	LDA #$00
	STA z:zscroll_direction
	track_queue track_get_weapon
	JSR _thread_wait
	JSR _init_screen
	callasm asm_load_enemies
	callasma asm_screen_set, $43
	gfx_queue $8F
	gfx_queue $C8
	gfx_queue $6C
	LDA #$DC
	JSR _load_palette
	LDA #$50
	STA airq_screen_coord_2
	LDA #$40
	STA airq_scanline
	LDA #$17
	STA astart_irq_index
	LDA #$01
	STA z:zirq_flag
	callasmyx asm_object_set, objects_blizzardman, $08
	LDY #$78
	JSR _frameset
	LDY #$00
	JSR _specific_oam_coord
	JSR _draw_sprites
	JSR _all_fade_out
	LDA #$40
	JSR $2000 | _get_weapon_timer
	callasmyx asm_object_set, objects_blizzardman, $09
	LDY #$79
	JSR _frameset
	LDY #$00
	JSR _specific_oam_coord
	track_queue track_get_weapon_blast
	LDA #$08
	JSR $2000 | _get_weapon_timer
	LDA #$00
	STA aobject_id + $09
	LDY #$7A
	LDX #$08
	JSR _frameset
	JSR _draw_sprites
	JSR $2000 | _get_weapon_flash_fade_out
	LDY z:zcurrent_stage
	LDA current_stage_to_current_weapon, Y
	STA acurrent_weapon
	CLC
	ADC #$F7
	JSR _load_palette
	JSR $2000 | _get_weapon_flash_fade_in

@loop_1:
	INC aobject_xcoord_low + $08
	INC aobject_xcoord_low + $08
	JSR _draw_sprites
	JSR _thread_wait
	DEC airq_screen_coord_2
	DEC airq_screen_coord_2
	BNE @loop_1
	LDA #$00
	STA z:zirq_flag
	LDA #$01
	STA adraw_tiles_track_queue_flags
	LDA #$37
	STA adraw_tiles_track_queue
	LDA #$04
	STA aopening_subtitle_timer
	LDA z:zcurrent_stage
	CLC
	ADC #$60
	ADC agot_beat_plate_flags
	callasm asm_screen_set
	LDA #$02
	STA aopening_subtitle_timer
	LDA #$00
	STA adraw_tiles_track_queue_flags
	thread_timer 90
	JSR $2000 | _get_weapon_specific_fade_in
	callasma asm_screen_set, $47
	LDA #$00
	STA aobject_id + $08
	JSR _draw_sprites
	gfx_queue $00
	gfx_queue $01
	LDA #$09
	JSR _load_palette
	LDA acurrent_weapon
	CLC
	ADC #$AF
	JSR _load_palette
	LDY acurrent_weapon
	LDA #$1B
	STA aweapon_energy, Y
	LDA get_weapon_gfx_queue, Y
	JSR _gfx_queue
	LDX #$00
	STX z:zmegaman_shoot_pose_flags
	callasmy asm_object_set, objects_megaman
	LDA #$A0
	STA aobject_xcoord_low
	LDA #$74
	STA aobject_ycoord_low
	LDA #$07
	STA aobject_xcoord_high
	thread_timer 30
	LDA #$00
	STA z:zjoy1_pressed
	STA z:zjoy1_pressed_bits
	JSR _run_objects_ai
	JSR _draw_sprites
	JSR $2000 | _get_weapon_specific_fade_out
	thread_timer 10
	LDA #$F0
	STA airq_ycoord_speed_fraction_1 + $08

@loop_2:
	LDY #$00
	LDA airq_ycoord_speed_fraction_1 + $08
	CLC
	LDX z:zcurrent_stage
	ADC $2000 | @megaman_shoot_invert_table, X
	AND #%00111111
	BNE @not_shoot
	LDY #b_button

@not_shoot:
	STY z:zjoy1_pressed
	STY z:zjoy1_pressed_bits
	JSR _run_objects_ai
	JSR _draw_sprites
	JSR _thread_wait
	DEC airq_ycoord_speed_fraction_1 + $08
	BNE @loop_2
	LDA #$00
	STA aobject_id
	thread_timer 90
	JSR _all_fade_in
	RTS

@megaman_shoot_invert_table:
	.BYTE $24 ;blizzard attack
	.BYTE $35 ;wind storm
	.BYTE $0C ;plant barrier
	.BYTE $27 ;flame blast
	.BYTE $38 ;yamato spear
	.BYTE $36 ;silver tomahawk
	.BYTE $38 ;knight crush
	.BYTE $38 ;centaur flash

_get_weapon_flash_fade_in:
	JSR _set_fade_out_palette
	LDA #$40
	STA z:zfade_in_out_rate + 1

@loop:
	JSR $2000 | _get_weapon_flash_fade_in_out
	LDA z:zfade_in_out_rate + 1
	SEC
	SBC #$10
	STA z:zfade_in_out_rate + 1
	BPL @loop
	JSR _set_fade_in_palette
	INC z:zfade_in_out_flag
	RTS

_get_weapon_flash_fade_out:
	JSR _set_fade_out_palette
	LDA #$00
	STA z:zfade_in_out_rate + 1

@loop:
	JSR $2000 | _get_weapon_flash_fade_in_out
	LDA z:zfade_in_out_rate + 1
	CLC
	ADC #$10
	STA z:zfade_in_out_rate + 1
	CMP #$50
	BNE @loop
	JSR _set_fade_in_palette
	INC z:zfade_in_out_flag
	RTS

_get_weapon_flash_fade_in_out:
	LDX #$1F

@loop:
	LDA abackground_palette_set, X
	CLC
	ADC z:zfade_in_out_rate + 1
	CMP #$3F
	BCC @not_max
	LDA #pale_gray

@not_max:
	STA acurrent_background_palette, X
	AND #%00001111
	CMP #black
	BNE @not_black
	LDA acurrent_background_palette, X
	AND #%11110000
	STA acurrent_background_palette, X

@not_black:
	DEX
	BPL @loop
	INC z:zfade_in_out_flag
	thread_timer 5
	RTS

_get_weapon_specific_fade_in:
	LDA #$04
	STA airq_ycoord_speed_1

@loop:
	LDX #$1B
	JSR _specific_fade_in
	LDX #$17
	JSR _specific_fade_in
	LDX #$07
	JSR _specific_fade_in
	thread_timer 5
	DEC airq_ycoord_speed_1
	BNE @loop
	RTS

_get_weapon_specific_fade_out:
	JSR _set_fade_out_palette
	LDA #$40
	STA z:zfade_in_out_rate + 1
	LDA #$05
	STA airq_ycoord_speed_1

@loop:
	LDX #$17
	JSR _specific_fade_out
	LDX #$13
	JSR _specific_fade_out
	thread_timer 5
	LDA z:zfade_in_out_rate + 1
	SEC
	SBC #$10
	STA z:zfade_in_out_rate + 1
	DEC airq_ycoord_speed_1
	BNE @loop
	RTS

_get_weapon_timer:
	STA airq_ycoord_speed_1

@loop:
	JSR _draw_sprites
	JSR _thread_wait
	DEC airq_ycoord_speed_1
	BNE @loop
	RTS
