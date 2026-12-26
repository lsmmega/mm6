_asm_load_x_castle_cutscene:
	track_queue track_x_castle
	JSR _init_screen
	callasm asm_load_enemies
	callasma asm_screen_set, $42
	gfx_queue $C9
	gfx_queue $6F
	LDA #$DB
	STA arefighting_xcoord
	JSR _load_palette
	LDA #<($2000 | load_x_castle_cutscene_oam_table_1)
	STA z:z0C
	LDA #>($2000 | load_x_castle_cutscene_oam_table_1)
	STA z:z0D
	JSR _draw_opening_oam
	JSR _draw_sprites
	LDA #<($2000 | load_x_castle_cutscene_oam_table_2)
	STA z:z0C
	LDA #>($2000 | load_x_castle_cutscene_oam_table_2)
	STA z:z0D
	LDA #$10
	STA z:z04
	LDA #$BF
	STA z:z05
	LDA #$B0
	STA airq_ycoord_speed_fraction_2

_asm_load_castle_cutscene_common:
	JSR _all_fade_out
	thread_timer 240
	thread_timer 180
	JSR $2000 | _castle_scene_flash
	LDA #$01
	STA apalette_bank_select
	LDA arefighting_xcoord
	JSR _load_palette
	LDA #$00
	STA apalette_bank_select
	thread_timer 30
	JSR _draw_opening_oam
	LDA z:zcurrent_stage
	ORA #$08
	STA z:zcurrent_stage
	JSR $2000 | _load_current_route
	LDA #$3C
	JSR $2000 | _castle_scene_timer
	LDA z:zcurrent_stage
	AND #%00000011
	STA z:z00
	LDA #$0E
	CLC
	ADC z:z00
	TAX
	LDY #$A5
	JSR _frameset
	JSR $2000 | _start_drawing_route
	LDA #$78
	JSR $2000 | _castle_scene_timer
	JSR _all_fade_in
	RTS

load_x_castle_cutscene_oam_table_1:
	.BYTE $38, $CB, $B7
	.BYTE $2C, $A3, $B8
	.BYTE $64, $9B, $BA
	.BYTE $9C, $B3, $B9
	.BYTE $24, $83, $BB
	.BYTE $00 ;end

load_x_castle_cutscene_oam_table_2:
	.BYTE $E4, $5B, $B6
	.BYTE $C4, $8B, $A6
	.BYTE $8C, $A4, $A6
	.BYTE $4C, $AB, $A6
	.BYTE $14, $C3, $A6
	.BYTE $00 ;end

_start_drawing_route:
	LDX acurrent_draw_route_oam_index
	LDA z:zcurrent_stage
	SEC
	SBC #$07
	TAY
	LDA $2000 | draw_castle_length_table, Y
	STA z:z07
	LDY z:z06
	LDA #$01
	STA adraw_route_track_queue_flags
	BNE _draw_route_common

_load_current_route:
	LDA z:zcurrent_stage
	AND #%00000100
	TAY
	LDA $2000 | draw_castle_length_table, Y
	TAY
	LDA #$00
	STA adraw_route_track_queue_flags
	LDA z:zcurrent_stage
	AND #%00000111
	TAX
	LDA $2000 | draw_castle_length_table, X
	STA z:z07
	LDX #$00

_draw_route_common:
	CPY z:z07
	BEQ @done
	LDA $2000 | draw_castle_route_table, Y
	PHP
	INY
	STY z:z06
	AND #%00001111
	TAY
	PLP
	BMI @start
	LDA $2000 | draw_castle_oam_tiles, Y
	STA aoam_tiles, X
	LDA $2000 | draw_castle_oam_attributes, Y
	STA aoam_attributes, X
	LDA z:z05
	STA aoam_y, X
	LDA z:z04
	STA aoam_x, X
	INX
	INX
	INX
	INX

@start:
	LDA $2000 | draw_castle_oam_xcoord_offset, Y
	CLC
	ADC z:z04
	STA z:z04
	LDA $2000 | draw_castle_oam_ycoord_offset, Y
	CLC
	ADC z:z05
	STA z:z05
	LDA adraw_route_track_queue_flags
	BEQ @not_drawing
	track_queue track_route
	LDA #$03
	JSR $2000 | _castle_scene_timer

@not_drawing:
	LDY z:z06
	BNE _draw_route_common

@done:
	STX acurrent_draw_route_oam_index
	STY z:z06
	JSR $2000 | _draw_castle_oam
	RTS

_castle_scene_timer:
	STA airq_ycoord_speed_fraction_1

@loop:
	JSR $2000 | _draw_castle_oam
	JSR _thread_wait
	DEC airq_ycoord_speed_fraction_1
	BPL @loop
	RTS

_draw_castle_oam:
	LDA airq_ycoord_speed_fraction_2
	STA z:zsprites_pointer
	JMP _draw_sprites_common

draw_castle_length_table:
	.BYTE draw_castle_x1_route - draw_castle_route_table
	.BYTE draw_castle_x2_route - draw_castle_route_table
	.BYTE draw_castle_x3_route - draw_castle_route_table
	.BYTE draw_castle_x4_route - draw_castle_route_table
	.BYTE draw_castle_wily_1_route - draw_castle_route_table
	.BYTE draw_castle_wily_2_route - draw_castle_route_table
	.BYTE draw_castle_wily_3_route - draw_castle_route_table
	.BYTE draw_castle_wily_4_route - draw_castle_route_table
	.BYTE draw_castle_route_end - draw_castle_route_table

draw_castle_oam_xcoord_offset:
	.BYTE +0, +8, +0, +8, +0, +8, +0, +0

draw_castle_oam_ycoord_offset:
	.BYTE +0, +0, -8, +0, +8, +0, -8, +8

draw_castle_oam_attributes:
	.BYTE no_x_flip | no_y_flip
	.BYTE no_x_flip | no_y_flip
	.BYTE no_x_flip | no_y_flip
	.BYTE no_x_flip | no_y_flip
	.BYTE x_flip | no_y_flip
	.BYTE no_x_flip | y_flip
	.BYTE x_flip | y_flip
	.BYTE no_x_flip | no_y_flip

draw_castle_oam_tiles:
	.BYTE $00, $14, $17, $15, $15, $15, $15, $17

draw_castle_route_table:
draw_castle_x1_route:
	.BYTE $81, $01, $06, $02, $02, $02, $02, $03
	.BYTE $01, $06, $03, $01, $04, $07, $07, $05

draw_castle_x2_route:
	.BYTE $81, $01, $01, $01, $06, $03, $01, $01
	.BYTE $01

draw_castle_x3_route:
	.BYTE $86, $02, $02, $02, $03, $01, $01, $01
	.BYTE $01, $04, $05, $01

draw_castle_x4_route:
	.BYTE $81, $01, $06, $02, $02, $02, $02, $02
	.BYTE $03, $01

draw_castle_wily_1_route:
	.BYTE $81, $01, $04, $07, $07, $07, $07, $07
	.BYTE $07, $07, $07, $05, $01

draw_castle_wily_2_route:
	.BYTE $81, $01, $06, $02, $02, $02, $03, $01
	.BYTE $01, $01, $06, $03

draw_castle_wily_3_route:
	.BYTE $81, $01, $01, $01, $06, $03, $01

draw_castle_wily_4_route:
	.BYTE $81, $01, $04, $07, $07, $05, $01, $01
	.BYTE $01
draw_castle_route_end:

_castle_scene_flash:
	JSR _show_all_regular_clear_flash
	thread_timer 60
	LDY #$02
	JMP _show_all_regular_clear_flash
