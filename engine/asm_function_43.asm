_asm_function_43:
	LDA #$04
	STA airq_ycoord_speed_fraction_1 + $0D

@loop:
	LDY #$45
	JSR _set_object
	LDY airq_ycoord_speed_fraction_1 + $0D
	LDA @xcoord_table, Y
	STA aobject_xcoord_low, X
	LDA @ycoord_table, Y
	STA aobject_ycoord_low, X
	LDA #$00
	STA aobject_xcoord_high, X
	STA aobject_ycoord_high, X
	DEC airq_ycoord_speed_fraction_1 + $0D
	BNE @loop
	RTS

@xcoord_table:
	.BYTE $00, $20, $40, $90, $B0

@ycoord_table:
	.BYTE $00, $60, $C0, $20, $90
