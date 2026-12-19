_asm_opening:
	TSX
	STX z:zobjects_stack_temp
	LDY #$02
	JSR _clear_thread_flag
	LDA #$00
	STA z:zscreen_xcoord
	STA z:zscreen_ycoord
	STA ascreen_xcoord_offset
	STA ascreen_ycoord_offset
	STA z:zirq_flag
	callasm asm_load_enemies
	JSR _draw_sprites
	track_queue track_opening
	LDA #<opening_cmd_set
	STA z:zmapset_pointer
	LDA #>opening_cmd_set
	STA z:zmapset_pointer + 1
	JSR _handle_opening_cmd_set
	callasm asm_load_enemies
	RTS

_handle_opening_cmd_set:
	LDY #$00
	STY airq_ycoord_speed_2
	STY airq_ycoord_speed_3

@loop:
	LDY airq_ycoord_speed_2
	LDA (zmapset_pointer), Y
	BMI @done
	TAX
	INY
	LDA (zmapset_pointer), Y
	INY
	STY airq_ycoord_speed_2
	PHA
	LDA @jumptable_lo, X
	STA z:z08
	LDA @jumptable_hi, X
	STA z:z09
	PLA
	JSR @jmp
	JMP @loop

@done:
	RTS

@jmp:
	JMP (z08)

@jumptable_lo:
	.LOBYTES _init_screen
	.LOBYTES _load_palette
	.LOBYTES _asm_screen_set
	.LOBYTES _gfx_queue
	.LOBYTES _all_fade_out
	.LOBYTES _opening_timer
	.LOBYTES _opening_all_fade_in
	.LOBYTES _set_fade_out_palette
	.LOBYTES _opening_fade_out_lite
	.LOBYTES _opening_fade_out
	.LOBYTES _opening_fade_in_lite
	.LOBYTES _opening_fade_in
	.LOBYTES _opening_cutscene_1
	.LOBYTES _opening_draw_tiles
	.LOBYTES _opening_cutscene_2

@jumptable_hi:
	.HIBYTES _init_screen
	.HIBYTES _load_palette
	.HIBYTES _asm_screen_set
	.HIBYTES _gfx_queue
	.HIBYTES _all_fade_out
	.HIBYTES _opening_timer
	.HIBYTES _opening_all_fade_in
	.HIBYTES _set_fade_out_palette
	.HIBYTES _opening_fade_out_lite
	.HIBYTES _opening_fade_out
	.HIBYTES _opening_fade_in_lite
	.HIBYTES _opening_fade_in
	.HIBYTES _opening_cutscene_1
	.HIBYTES _opening_draw_tiles
	.HIBYTES _opening_cutscene_2

opening_cmd_set:
	.BYTE opening_init_screen, $00
	.BYTE opening_load_palette, $E4
	.BYTE opening_asm_screen_set, $50
	.BYTE opening_gfx_queue, $81
	.BYTE opening_all_fade_out, $00
	.BYTE opening_timer, $78
	.BYTE opening_all_fade_in, $00
	.BYTE opening_gfx_queue, $CA
	.BYTE opening_init_screen, $00
	.BYTE opening_asm_screen_set, $51
	.BYTE opening_asm_screen_set, $53
	.BYTE opening_all_fade_out, $00
	.BYTE opening_load_palette, $E5
	.BYTE opening_set_fade_out_palette, $00
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_fade_in, $00
	.BYTE opening_gfx_queue, $CB
	.BYTE opening_asm_screen_set, $54
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_fade_in, $00
	.BYTE opening_gfx_queue, $CC
	.BYTE opening_asm_screen_set, $55
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_fade_in, $00
	.BYTE opening_gfx_queue, $CD
	.BYTE opening_asm_screen_set, $56
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_all_fade_in, $00
	.BYTE opening_asm_screen_set, $52
	.BYTE opening_gfx_queue, $CE
	.BYTE opening_asm_screen_set, $57
	.BYTE opening_all_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_fade_in, $00
	.BYTE opening_gfx_queue, $CF
	.BYTE opening_asm_screen_set, $58
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_fade_in, $00
	.BYTE opening_gfx_queue, $D0
	.BYTE opening_asm_screen_set, $59
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_fade_in, $00
	.BYTE opening_asm_screen_set, $5A
	.BYTE opening_fade_out, $00
	.BYTE opening_timer, $58
	.BYTE opening_all_fade_in, $00
	.BYTE opening_init_screen, $00
	.BYTE opening_gfx_queue, $D3
	.BYTE opening_gfx_queue, $70
	.BYTE opening_asm_screen_set, $5B
	.BYTE opening_load_palette, $E8
	.BYTE opening_set_fade_out_palette, $00
	.BYTE opening_load_palette, $E4
	.BYTE opening_all_fade_out, $00
	.BYTE opening_cutscene_1, $00
	.BYTE opening_draw_tiles, $5C
	.BYTE opening_timer, $96
	.BYTE opening_all_fade_in, $00
	.BYTE opening_init_screen, $00
	.BYTE opening_gfx_queue, $D4
	.BYTE opening_gfx_queue, $73
	.BYTE opening_asm_screen_set, $5D
	.BYTE opening_load_palette, $E9
	.BYTE opening_set_fade_out_palette, $00
	.BYTE opening_load_palette, $E4
	.BYTE opening_all_fade_out, $00
	.BYTE opening_cutscene_1, $00
	.BYTE opening_draw_tiles, $5E
	.BYTE opening_timer, $96
	.BYTE opening_fade_in_lite, $00
	.BYTE opening_asm_screen_set, $4B
	.BYTE opening_load_palette, $E9
	.BYTE opening_draw_tiles, $4C
	.BYTE opening_timer, $23
	.BYTE opening_all_fade_in, $00
	.BYTE opening_init_screen, $00
	.BYTE opening_gfx_queue, $D5
	.BYTE opening_gfx_queue, $75
	.BYTE opening_cutscene_2, $00
	.BYTE opening_asm_screen_set, $48
	.BYTE opening_load_palette, $E4
	.BYTE opening_all_fade_out, $00
	.BYTE opening_load_palette, $EA
	.BYTE opening_draw_tiles, $49
	.BYTE opening_draw_tiles, $4A
	.BYTE opening_timer, $B4
	.BYTE opening_timer, $2D
	.BYTE opening_all_fade_in, $00
	.BYTE -1

_opening_all_fade_in:
	JSR _all_fade_in
	callasm asm_load_enemies
	RTS

_opening_timer:
	STA airq_ycoord_speed_1

@loop:
	JSR _thread_wait
	LDA z:zjoy1_pressed
	BNE @pressed
	DEC airq_ycoord_speed_1
	BNE @loop
	RTS

@pressed:
	JSR _all_fade_in
	track_queue init_audio
	LDX z:zobjects_stack_temp
	TXS
	RTS

_opening_draw_tiles:
	LDY #$01
	STY adraw_tiles_track_queue_flags
	JSR _asm_screen_set
	LDA #$00
	STA adraw_tiles_track_queue_flags
	RTS

_opening_cutscene_2:
	LDA #<opening_cutscene_2_oam_table
	STA z:z0C
	LDA #>opening_cutscene_2_oam_table
	STA z:z0D
	JSR _draw_opening_oam
	JMP _draw_sprites

opening_cutscene_1_1_oam_table:
	.BYTE $58, $77, $7B
	.BYTE $A4, $7B, $7C
	.BYTE $00 ;end

opening_cutscene_1_2_oam_table:
	.BYTE $80, $77, $7D
	.BYTE $00 ;end

opening_cutscene_2_oam_table:
	.BYTE $A8, $77, $C0
	.BYTE $80, $87, $C1
	.BYTE $60, $8F, $C2
	.BYTE $40, $9F, $C3
	.BYTE $48, $8F, $C4
	.BYTE $00 ;end

_opening_cutscene_1:
	LDA airq_ycoord_speed_3
	BEQ @first
	LDA #<opening_cutscene_1_2_oam_table
	STA z:z0C
	LDA #>opening_cutscene_1_2_oam_table
	STA z:z0D
	JMP @continue

@first:
	LDA #<opening_cutscene_1_1_oam_table
	STA z:z0C
	LDA #>opening_cutscene_1_1_oam_table
	STA z:z0D

@continue:
	JSR _draw_stage_select_oam
	JSR _draw_sprites
	INC airq_ycoord_speed_3
	thread_jmp callasm_opening_specific_fade_out

_callasm_opening_specific_fade_out:
	thread_timer 66
	LDA #$30
	STA z:zfade_in_out_rate + 1
	LDA #$04
	STA airq_ycoord_speed_fraction_1

@loop:
	LDX #$0F
	JSR _specific_fade_out
	LDX #$0B
	JSR _specific_fade_out
	LDX #$07
	JSR _specific_fade_out
	LDX #$1F
	JSR _specific_fade_out
	LDX #$1B
	JSR _specific_fade_out
	LDX #$17
	JSR _specific_fade_out
	thread_timer 12
	LDA z:zfade_in_out_rate + 1
	SEC
	SBC #$10
	STA z:zfade_in_out_rate + 1
	DEC airq_ycoord_speed_fraction_1
	BNE @loop
	JMP _clear_thread_call_flag

_opening_fade_out:
	LDA #$07
	STA airq_ycoord_speed_fraction_2
	BNE _opening_fade_out_continue

_opening_fade_out_lite:
	LDA #$03
	STA airq_ycoord_speed_fraction_2

_opening_fade_out_continue:
	LDA #$05
	STA airq_ycoord_speed_fraction_3
	LDA #$30
	STA z:zfade_in_out_rate + 1
	LDA #$04
	STA airq_ycoord_speed_fraction_1

@loop:
	LDX airq_ycoord_speed_fraction_2
	JSR _specific_fade_out
	LDA airq_ycoord_speed_fraction_3
	JSR _thread_timer_set
	LDA z:zfade_in_out_rate + 1
	SEC
	SBC #$10
	STA z:zfade_in_out_rate + 1
	DEC airq_ycoord_speed_fraction_1
	BNE @loop
	RTS

_opening_fade_in:
	LDA #$07
	STA airq_ycoord_speed_fraction_2
	BNE _opening_fade_in_continue

_opening_fade_in_lite:
	LDA #$03
	STA airq_ycoord_speed_fraction_2

_opening_fade_in_continue:
	LDA #$04
	STA airq_ycoord_speed_fraction_1

@loop:
	LDX airq_ycoord_speed_fraction_2
	JSR _specific_fade_in
	LDA #$05
	JSR _thread_timer_set
	DEC airq_ycoord_speed_fraction_1
	BNE @loop
	RTS
