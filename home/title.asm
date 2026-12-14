_title:
	LDA #$00
	STA z:zscreen_xcoord
	STA z:zscreen_ycoord
	callasm asm_load_enemies
	JSR _init_screen
	gfx_queue $0C
	gfx_queue $2D
	callasmxy asm_object_set, objects_squidon, $02
	LDY #$9B
	JSR _frameset
	LDX #$02
	LDY #$05
	JSR _specific_oam_coord
	gfx_queue $80
	LDA #$20
	JSR _load_palette
	callasma asm_screen_set, $00
	callasmxy asm_object_set, objects_squidon, $00
	LDY #$57
	JSR _frameset
	INX
	callasmy asm_object_set, objects_squidon
	LDY #$C8
	JSR _frameset
	LDX #$00
	LDY #$02
	JSR _specific_oam_coord
	INX
	LDY #$03
	JSR _specific_oam_coord
	JSR _draw_sprites
	RTS
