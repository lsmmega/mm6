_specific_oam_coord:
	LDA #$00
	STA aobject_ycoord_high, X
	LDA @xcoord_table, Y
	STA aobject_xcoord_low, X
	LDA @ycoord_table, Y
	STA aobject_ycoord_low, X
	RTS

@xcoord_table:
	.BYTE $80
	.BYTE $80
	.BYTE $C4
	.BYTE $E1
	.BYTE $60
	.BYTE $2C
	.BYTE $C0
	.BYTE $98
	.BYTE $80

@ycoord_table:
	.BYTE $77
	.BYTE $00
	.BYTE $3B
	.BYTE $60
	.BYTE $00
	.BYTE $AB
	.BYTE $C7
	.BYTE $88
	.BYTE $88
