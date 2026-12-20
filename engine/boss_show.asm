_asm_boss_show:
	gfx_queue $01
	LDA #$39
	JSR _load_palette
	callasm asm_load_enemies
	JSR _draw_sprites
	LDY z:zcurrent_stage
	LDA boss_show_gfx_queue_table, Y
	JSR _gfx_queue
	thread_timer 16
	track_queue track_boss_show
	LDA #$01
	JSR _load_palette
	JSR _all_fade_out
	LDX #$0F

@loop_1:
	LDY #objects_4c
	callasm asm_object_set
	DEX
	BPL @loop_1
	LDX #$0F

@loop_2:
	LDA boss_show_oam_ycoord_low_table, X
	STA aobject_ycoord_low, X
	LDA boss_show_oam_xcoord_low_table, X
	STA aobject_xcoord_low, X
	LDA boss_show_oam_coord_speed_table, X
	STA aobject_toward, X
	LDA boss_show_oam_xcoord_fraction_table, X
	STA aobject_xcoord_fraction, X
	LDA boss_show_oam_ycoord_fraction_table, X
	STA aobject_ycoord_fraction, X
	DEX
	BPL @loop_2
	LDA #$1E
	STA z:z07

@loop_3:
	JSR _thread_wait
	JSR _run_objects_ai
	JSR _draw_sprites
	DEC z:z07
	BNE @loop_3
	LDX #$0F
	LDA #$00

@loop_4:
	STA aobject_id, X
	DEX
	BNE @loop_4
	LDA #$24
	STA aobject_frameset_bank
	LDA #$80
	STA aobject_xcoord_low, X
	LDA #$78
	STA aobject_ycoord_low, X
	LDY z:zcurrent_stage
	LDA boss_show_frameset_1_table, Y
	TAY
	JSR _frameset
	JSR _draw_sprites
	LDA #$8A
	JSR _load_palette
	thread_timer 1
	track_queue track_lighting
	JSR _boss_show_fade_out
	track_queue track_lighting
	thread_timer 8
	JSR _boss_show_fade_in
	thread_timer 1
	JSR _all_fade_in
	LDY z:zcurrent_stage
	LDA boss_show_palette_index_table, Y
	JSR _load_palette
	thread_timer 1
	LDA z:zcurrent_stage
	TAY
	LDA boss_show_frameset_2_table, Y
	TAY
	LDX #$00
	JSR _frameset
	thread_call callasm_boss_show_anim_palette_1
	thread_call callasm_boss_show_anim_palette_2
	LDA #$39
	JSR _load_palette
	callasma asm_screen_set, $13
	gfx_queue $8F
	JSR _draw_sprites
	JSR _all_fade_out
	LDA z:zcurrent_stage
	TAY
	LDA boss_show_lo_pointers, Y
	STA airq_ycoord_speed_fraction_1
	LDA boss_show_hi_pointers, Y
	STA airq_ycoord_speed_fraction_1 + $01
	LDY #$00
	STY aobject_toward
	LDA #$08
	STA airq_ycoord_speed_3
	LDA #$20
	STA airq_ycoord_speed_fraction_2
	LDA #$6A
	STA airq_ycoord_speed_1
	LDA #$01
	STA airq_ycoord_speed_fraction_3
	STA airq_ycoord_speed_2

@mainloop:
	LDA airq_ycoord_speed_fraction_1
	STA z:z00
	LDA airq_ycoord_speed_fraction_1 + $01
	STA z:z01
	LDY aobject_toward
	LDA (z00), Y
	BPL @show
	DEC airq_ycoord_speed_3
	BMI @done
	LDA airq_ycoord_speed_3
	TAX
	LDA boss_show_draw_tiles_lo_ppu_address, X
	STA airq_ycoord_speed_1
	LDA boss_show_draw_tiles_hi_ppu_address, X
	STA airq_ycoord_speed_fraction_2
	LDA boss_show_draw_tiles_speed_parameter, X
	STA airq_ycoord_speed_fraction_3
	STA airq_ycoord_speed_2
	INC aobject_toward
	JMP @mainloop

@show:
	PHA
	BEQ @not_show_name
	LDA airq_ycoord_speed_3
	BNE @not_show_name
	track_queue track_enemy_immune

@not_show_name:
	PLA
	LDX z:zscreen_tiles
	STA adraw_screen_tiles_1 + $03, X
	LDA #$01
	STA adraw_screen_tiles_1, X
	LDA airq_ycoord_speed_fraction_2
	STA adraw_screen_tiles_1 + $01, X
	LDA airq_ycoord_speed_1
	STA adraw_screen_tiles_1 + $02, X
	INC airq_ycoord_speed_1
	INX
	INX
	INX
	INX
	STX z:zscreen_tiles

@loop_5:
	JSR _draw_sprites
	thread_timer 1
	DEC airq_ycoord_speed_2
	BNE @loop_5
	LDA airq_ycoord_speed_fraction_3
	STA airq_ycoord_speed_2
	INC aobject_toward
	JMP @mainloop

@done:
	LDA #$3C
	STA airq_ycoord_speed_fraction_1

@loop_6:
	JSR _draw_sprites
	thread_timer 1
	DEC airq_ycoord_speed_fraction_1
	BNE @loop_6
	JSR _all_fade_in
	LDY #$01
	JSR _clear_thread_flag
	LDY #$02
	JSR _clear_thread_flag
	RTS

_boss_show_fade_out:
	LDA #dark_gray
	STA acurrent_background_palette + $10
	STA acurrent_background_palette + $14
	STA acurrent_background_palette + $18
	STA acurrent_background_palette + $1C

@not_pale_gray:
	INC z:zfade_in_out_flag
	thread_timer 4
	LDA acurrent_background_palette + $10
	CLC
	ADC #$10
	STA acurrent_background_palette + $10
	STA acurrent_background_palette + $14
	STA acurrent_background_palette + $18
	STA acurrent_background_palette + $1C
	CMP #$4F
	BCC @not_pale_gray
	LDA #pale_gray
	STA acurrent_background_palette + $10
	STA acurrent_background_palette + $14
	STA acurrent_background_palette + $18
	STA acurrent_background_palette + $1C
	INC z:zfade_in_out_flag
	RTS

_boss_show_fade_in:
@not_black:
	INC z:zfade_in_out_flag
	thread_timer 4
	LDA acurrent_background_palette + $10
	SEC
	SBC #$10
	STA acurrent_background_palette + $10
	STA acurrent_background_palette + $14
	STA acurrent_background_palette + $18
	STA acurrent_background_palette + $1C
	BPL @not_black
	LDA #black
	STA acurrent_background_palette + $10
	STA acurrent_background_palette + $14
	STA acurrent_background_palette + $18
	STA acurrent_background_palette + $1C
	INC z:zfade_in_out_flag
	RTS

boss_show_oam_ycoord_low_table:
	.BYTE $AC, $80, $53, $2D, $14, $0C, $14, $2D
	.BYTE $53, $80, $AC, $D2, $EB, $F4, $EB, $D2

boss_show_oam_ycoord_fraction_table:
	.BYTE $4B, $00, $B5, $FC, $D6, $00, $D6, $FC
	.BYTE $B5, $00, $4B, $04, $2A, $00, $2A, $04

boss_show_oam_xcoord_low_table:
	.BYTE $EB, $F4, $EB, $D2, $AC, $80, $53, $2D
	.BYTE $14, $0C, $14, $2D, $53, $80, $AC, $D2

boss_show_oam_xcoord_fraction_table:
	.BYTE $2A, $00, $2A, $04, $4B, $00, $B5, $FC
	.BYTE $D6, $00, $D6, $FC, $B5, $00, $4B, $04

boss_show_oam_coord_speed_table:
	.BYTE $0D, $0C, $0B, $0A, $09, $08, $07, $06
	.BYTE $05, $04, $03, $02, $01, $00, $0F, $0E
