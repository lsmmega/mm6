_object_hit_to_megaman:
	LDA aobject_xcoord_low, X
	STA z:z00
	LDA aobject_xcoord_high, X
	STA z:z01
	LDA aobject_ycoord_low, X
	STA z:z02
	LDA aobject_ycoord_high, X
	STA z:z03

_object_hit_to_object:
	LDA aobject_xcoord_low, Y
	STA z:z04
	LDA aobject_xcoord_high, Y
	STA z:z05
	LDA aobject_ycoord_low, Y
	STA z:z06
	LDA aobject_ycoord_high, Y
	STA z:z07
	TXA
	PHA
	TYA
	PHA
	LDA #$00
	STA z:zbankswitch_index
	LDY z:z08
	LDX z:z0A
	LDA @xcoord_collision_offset_table, X
	CLC
	ADC @xcoord_collision_offset_table, Y
	STA z:z08
	LDA @ycoord_collision_offset_table, X
	CLC
	ADC @ycoord_collision_offset_table, Y
	STA z:z09
	LDA z:z00
	SEC
	SBC z:z04
	STA z:z04
	STA z:z0A
	LDA z:z01
	SBC z:z05
	BMI @on_left
	BNE @continue
	LDA z:z04
	BEQ @same_xcoord
	BNE @not_same_xcoord

@on_left:
	LDA z:z04
	EOR #%11111111
	STA z:z04
	INC z:z04

@not_same_xcoord:
	LDA z:z04
	CMP z:z08
	BCC @same_xcoord
	BNE @continue

@same_xcoord:
	LDA z:z02
	SEC
	SBC z:z06
	STA z:z06
	STA z:z0B
	LDA z:z03
	SBC z:z07
	BMI @on_down
	BNE @continue
	LDA z:z06
	BEQ @same_ycoord
	BNE @not_same_ycoord

@on_down:
	LDA z:z06
	EOR #%11111111
	STA z:z06
	INC z:z06

@not_same_ycoord:
	LDA z:z06
	CMP z:z09
	BCC @same_ycoord

@continue:
@down:
	PLA
	TAY
	PLA
	TAX
	RTS

@same_ycoord:
	LDA #$03
	STA z:zbankswitch_index
	LDA z:z08
	SEC
	SBC z:z04
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	LDA z:z0A
	BPL @left
	LDA z:zobject_xcoord_speed_high
	EOR #%11111111
	STA z:zobject_xcoord_speed_high
	INC z:zobject_xcoord_speed_high

@left:
	LDA z:z09
	SEC
	SBC z:z06
	STA z:zobject_ycoord_speed_high
	STA z:zobject_ycoord_speed_low
	LDA z:z0B
	BPL @down
	LDA z:zobject_ycoord_speed_high
	EOR #%11111111
	STA z:zobject_ycoord_speed_high
	INC z:zobject_ycoord_speed_high
	PLA
	TAY
	PLA
	TAX
	RTS

@xcoord_collision_offset_table:
	.BYTE $08, $02, $08, $08, $08, $08, $08, $04
	.BYTE $05, $06, $04, $04, $10, $05, $05, $08
	.BYTE $0F, $04, $04, $04, $04, $04, $04, $08
	.BYTE $0A, $7F, $16, $10, $08, $08, $08, $08
	.BYTE $08, $04, $20, $08, $04, $10, $0C, $05
	.BYTE $06, $05, $07, $0C, $0C, $0C, $0C, $0C
	.BYTE $0A, $0C, $0A, $0C, $12, $0C, $08, $02
	.BYTE $02, $0C, $0C, $06, $08, $04, $0C, $08
	.BYTE $08, $08, $06, $08, $0C, $08, $08, $06
	.BYTE $08, $04, $0C, $28, $38, $04, $08, $0C
	.BYTE $05, $08, $0F, $3C, $0A, $0E, $0C, $09
	.BYTE $08, $11, $09, $08, $08, $20, $30, $08
	.BYTE $10, $18, $04, $0A, $0A, $12, $08, $18
	.BYTE $08

@ycoord_collision_offset_table:
	.BYTE $0C, $02, $10, $09, $06, $08, $04, $08
	.BYTE $05, $06, $0E, $04, $10, $07, $0C, $06
	.BYTE $14, $04, $04, $0A, $04, $05, $07, $0C
	.BYTE $04, $08, $0A, $08, $05, $0D, $09, $08
	.BYTE $08, $04, $10, $0E, $04, $03, $14, $0C
	.BYTE $01, $0A, $07, $14, $10, $10, $10, $10
	.BYTE $08, $10, $10, $0A, $10, $10, $04, $08
	.BYTE $14, $10, $06, $02, $10, $04, $14, $10
	.BYTE $10, $0A, $16, $08, $0C, $06, $08, $0C
	.BYTE $0C, $0C, $04, $20, $38, $7F, $03, $04
	.BYTE $0C, $08, $36, $14, $0A, $05, $04, $04
	.BYTE $08, $06, $10, $08, $09, $20, $30, $10
	.BYTE $10, $18, $04, $0A, $10, $1C, $10, $22
	.BYTE $0B
