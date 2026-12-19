_asm_check_game_over_password:
	track_queue track_password
	LDA z:z1up
	BPL @password
	callasm asm_refill_weapon
	track_queue track_game_over
	callasma asm_screen_set, $18
	LDA #$00
	STA airq_ycoord_speed_fraction_1

@loop:
	DEC airq_ycoord_speed_fraction_1
	BEQ @done
	JSR _thread_wait
	JMP @loop

@done:
	track_queue track_password

@password:
	callasma asm_screen_set, $17
	callasmxy asm_object_set, objects_squidon, $00
	LDY #$9B
	JSR _frameset
	LDA #$50
	STA aobject_xcoord_low
	LDA z:zcurrent_stage
	AND #%00001000
	BNE @is_castle
	callasma asm_screen_set, $19
	LDA #$00
	STA airq_ycoord_speed_fraction_1

@refresh:
	LDY airq_ycoord_speed_fraction_1
	LDA @cursor_ycoord_table, Y
	STA aobject_ycoord_low
	JSR _draw_sprites

@not_pressed_1:
	JSR _thread_wait
	LDA z:zjoy1_pressed_bits
	AND #start_button | a_button
	BNE @confirm
	LDA z:zjoy1_pressed_bits
	AND #down_button | up_button
	BEQ @not_pressed_1
	track_queue track_select
	LDA airq_ycoord_speed_fraction_1
	EOR #%00000001
	STA airq_ycoord_speed_fraction_1
	BPL @refresh

@confirm:
	LDA airq_ycoord_speed_fraction_1
	STA z:zbankswitch_index

@quit:
	track_queue track_confirm
	JSR _all_fade_in
	RTS

@cursor_ycoord_table:
	.BYTE $BA, $CA

@is_castle:
	LDA #$C3
	STA aobject_ycoord_low
	callasma asm_screen_set, $1A
	JSR _draw_sprites

@not_pressed_2:
	JSR _thread_wait
	LDA z:zjoy1_pressed_bits
	AND #start_button | a_button
	BEQ @not_pressed_2
	LDA #$01
	STA z:zbankswitch_index
	BNE @quit
