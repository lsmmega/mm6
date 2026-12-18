stage_clear_oam_frameset:
	.BYTE $84 ;blizzardman
	.BYTE $84 ;windman
	.BYTE $84 ;plantman
	.BYTE $84 ;flameman
	.BYTE $81 ;yamatoman
	.BYTE $80 ;tomahawkman
	.BYTE $82 ;knightman
	.BYTE $83 ;centaurman

_stage_select:
	callasm asm_load_enemies
	JSR _init_screen
	LDA #$25
	JSR _load_palette
	callasma asm_screen_set, $12
	gfx_queue $8A
	gfx_queue $1D
	gfx_queue $79
	gfx_queue $7A
	track_queue track_stage_select
	LDX #$00
	STX z:zscreen_xcoord
	STX z:zscreen_ycoord
	STX z:zscreen_horizontal_flag
	callasmy asm_object_set, objects_01
	LDY #$99
	JSR _frameset
	LDA #<stage_oam_table
	STA z:z0C
	LDA #>stage_oam_table
	STA z:z0D
	JSR _draw_stage_select_oam
	LDA #$01
	STA z:z04
	STA z:z05
	LDA #$80
	STA aobject_xcoord_low
	LDA #$6F
	STA aobject_ycoord_low
	LDA #$08
	STA airq_ycoord_speed_1
	LDY #$07
	STY arefighting_xcoord

@loop_1:
	LDY arefighting_xcoord
	JSR _anded_game_progress
	BCC @not_clear
	DEC airq_ycoord_speed_1
	LDA #$16
	SEC
	SBC arefighting_xcoord
	TAX
	JSR _stage_select_set_got_beat_plate
	BCS @clear
	LDA #$00
	STA aobject_id, X

@clear:
	LDA stage_clear_oam_frameset, Y
	TAY
	JSR _frameset
	LDY arefighting_xcoord
	LDA stage_clear_black_screen_set_table, Y
	callasm asm_screen_set

@not_clear:
	DEC arefighting_xcoord
	BPL @loop_1
	LDA airq_ycoord_speed_1
	BNE @not_all_regular_clear
	LDA z:zcurrent_stage
	AND #%00001000
	BEQ @not_all_regular_clear
	JMP @all_regular_clear

@not_all_regular_clear:
	JSR _draw_sprites
	JSR _all_fade_out
	LDA airq_ycoord_speed_1
	BNE @show_regular
	JSR _show_all_regular_clear_flash
	JSR _show_all_regular_clear_flash
	LDA #$E0
	JSR _load_palette
	callasma asm_screen_set, $45
	LDA #$00
	STA aobject_id + $0E
	JSR _draw_sprites

@show_regular:
	LDY z:z04
	LDA stage_select_cursor_base_xcoord_table, Y
	STA aobject_xcoord_low
	LDY z:z05
	LDA stage_select_cursor_base_ycoord_table, Y
	STA aobject_ycoord_low

@loop_2:
	JSR _thread_wait
	JSR _draw_sprites
	LDA z:zjoy1_pressed_bits
	AND #right_button | left_button | down_button | up_button
	BEQ @check_confirm
	AND #right_button | left_button
	TAY
	LDA adc_sbc_1_common, Y
	CLC
	ADC z:z04
	AND #%00000111
	TAY
	LDA stage_select_move_row_offset, Y
	STA z:z04
	LDA z:zjoy1_pressed_bits
	AND #down_button | up_button
	LSR
	LSR
	TAY
	LDA adc_sbc_1_common, Y
	CLC
	ADC z:z05
	AND #%00000111
	TAY
	LDA stage_select_move_row_offset, Y
	STA z:z05
	track_queue track_select
	JMP @show_regular

@check_confirm:
	LDA z:zjoy1_pressed_bits
	AND #start_button | a_button
	BEQ @loop_2
	track_queue track_error
	LDA z:z05
	ASL
	ASL
	ORA z:z04
	TAY
	LDA stage_select_stage_row, Y
	BPL @stage_confirm
	LDA airq_ycoord_speed_1
	BNE @loop_2
	LDA #stage_x1

@stage_confirm:
	STA z:zcurrent_stage
	track_queue track_confirm
	JSR _all_fade_in

@all_regular_clear:
	LDA z:zcurrent_stage
	BIT bittest3
	BEQ @boss_show
	AND #%00000100
	BEQ @x
	JMP _jmp_wily_castle_cutscene

@x:
	JMP _jmp_x_castle_cutscene
	JSR _thread_wait
	RTS

@boss_show:
	JSR _init_screen
	callasm asm_boss_show
	RTS
