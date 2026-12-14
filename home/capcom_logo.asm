_capcom_logo:
	JSR _all_fade_in
	gfx_queue $77
	LDA #$00
	JSR _load_palette
	JSR _init_screen
	callasma asm_screen_set, $01
	gfx_queue $81
	track_queue track_capcom
	JSR _all_fade_out
	thread_timer 16
	LDA #$02
	STA airq_ycoord_speed_3

@loop_2:
	callasmyx asm_object_set, objects_cd, $01
	LDA #$2E
	STA z:zcharge_shot_timer

@loop_1:
	JSR _thread_wait
	JSR _run_objects_ai
	JSR _draw_sprites
	DEC z:zcharge_shot_timer
	BNE @loop_1
	DEC airq_ycoord_speed_3
	BNE @loop_2
	thread_timer 64
	JSR _all_fade_in
	LDA #$00
	STA aobject_id
	RTS
