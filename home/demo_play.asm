_waiting_demo_play:
	LDA #$00
	STA z:zbankswitch_index
	STA airq_ycoord_speed_fraction_1
	LDA #$06
	STA airq_ycoord_speed_fraction_2
	LDA #$40
	STA airq_ycoord_speed_2

@loop:
	DEC airq_ycoord_speed_2
	BNE @nz
	DEC airq_ycoord_speed_fraction_2
	BNE @nz
	track_queue init_audio
	JSR _all_fade_in
	JSR _demo_play
	JSR _all_fade_in
	LDA z:zbankswitch_index
	BNE @not_reset
	LDA ademo_play_stage
	CMP #stage_x1
	BNE @not_reset
	JMP reset

@not_reset:
	LDA #$01
	STA z:zbankswitch_index
	JMP @quit

@nz:
	JSR _thread_wait
	JSR _draw_sprites
	LDA z:zjoy1_pressed_bits
	AND #start_button
	BNE @confirm
	LDA z:zjoy1_pressed_bits
	AND #a_button
	BNE @confirm
	LDA z:zjoy1_pressed_bits
	AND #down_button | up_button 
	BEQ @loop
	track_queue track_select
	LDA airq_ycoord_speed_fraction_1
	EOR #%00000001
	STA airq_ycoord_speed_fraction_1
	TAY
	LDA @cursor_ycoord, Y
	STA aobject_ycoord_low + $02
	BEQ @confirm
	JMP @loop

@confirm:
	track_queue track_confirm

@quit:
	RTS

@cursor_ycoord:
	.BYTE $AB, $BB

_demo_play:
	callasm asm_load_enemies
	JSR _draw_sprites
	LDA ademo_play_stage
	AND #%00000111
	STA ademo_play_stage
	STA z:zcurrent_stage
	LDA #$02
	STA z:z1up
	JSR _init_stage_ram
	JSR _ready
	track_queue init_audio
	JSR _all_fade_out
	LDA #$01
	STA ademo_play_timer
	STA ademo_play_index
	STA ademo_play_flag

@loop:
	LDA ademo_play_flag
	BEQ @quit
	callasm asm_move_screen
	JSR _run_objects_ai
	JSR _sprites
	JSR _draw_bar
	callasm asm_gfx_queue_on_screen
	JSR _thread_wait
	LDA z:zstage_status
	BEQ @loop
	LDA #$00
	STA ademo_play_flag
	LDA z:zjoy1_pressed
	STA z:zbankswitch_index
	RTS

@quit:
	track_queue init_audio
	LDA z:zjoy1_pressed
	STA z:zbankswitch_index
	STA ademo_play_flag
	RTS
