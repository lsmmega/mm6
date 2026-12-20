_asm_load_password_palettes:
	LDA #$00
	LDX #$3F

@loop:
	STA adraw_screen_attributes, X
	DEX
	BPL @loop
	STA z:zscreen_xcoord
	STA z:zscreen_ycoord
	STA z:zirq_flag
	STA z:zscreen_horizontal_flag
	LDY #$01
	JSR _clear_thread_flag
	LDY #$02
	JSR _clear_thread_flag
	JSR _init_screen
	LDA #$3F
	JSR _load_palette
	callasma asm_screen_set, $14
	gfx_queue $81
	JSR _draw_sprites
	gfx_queue $2D
	gfx_queue $1E
	JSR _all_fade_out
	RTS
