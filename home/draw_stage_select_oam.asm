_draw_opening_oam:
	LDA #$60
	BNE _draw_stage_select_oam_common

_draw_stage_select_oam:
	LDA #$90

_draw_stage_select_oam_common:
	STA z:z07
	LDX #$16
	LDY #$00
	STY z:z06

@loop:
	LDA aobject_id, X
	BNE @skip
	LDY z:z06
	LDA (z0C), Y
	BEQ @done
	LDY z:z07
	callasm asm_object_set
	LDY z:z06
	LDA (z0C), Y
	INY
	STA aobject_xcoord_low, X
	LDA (z0C), Y
	STA aobject_ycoord_low, X
	INY
	LDA (z0C), Y
	INY
	STY z:z06
	TAY
	JSR _frameset

@skip:
	DEX
	BPL @loop

@done:
	RTS

stage_oam_table:
;xcoord, ycoord, frameset
	.BYTE $30, $2F, $43 ;blizzardman
	.BYTE $80, $2F, $44 ;windman
	.BYTE $30, $6F, $46 ;plantman
	.BYTE $D0, $2F, $45 ;flameman
	.BYTE $30, $AF, $48 ;yamatoman
	.BYTE $D0, $6F, $47 ;tomahawkman
	.BYTE $80, $AF, $49 ;knightman
	.BYTE $D0, $AF, $4A ;centaurman
	.BYTE $80, $73, $4E ;x
	.BYTE $00 ;end
