_set_objects_compare_distance_toward:
	LDA aobject_xcoord_low, Y
	STA z:z08
	LDA aobject_xcoord_high, Y
	STA z:z09
	LDA aobject_ycoord_low, Y
	STA z:z0A
	LDA aobject_xcoord_low, X
	STA z:z0B
	LDA aobject_xcoord_high, X
	STA z:z0C
	LDA aobject_ycoord_low, X
	STA z:z0D
	LDY #$00
	LDA z:z0A
	SEC
	SBC z:z0D
	BCS @on_bottom
	EOR #%11111111
	ADC #$01
	LDY #$04

@on_bottom:
	STA z:z00
	LDA z:z08
	SEC
	SBC z:z0B
	STA z:z01
	LDA z:z09
	SBC z:z0C
	LDA z:z01
	BCS @on_right
	EOR #%11111111
	ADC #$01
	INY
	INY

@on_right:
	STA z:z01
	CMP z:z00
	BCS @xcoord_distance_le_ycoord_distance
	PHA
	LDA z:z00
	STA z:z01
	PLA
	STA z:z00
	INY

@xcoord_distance_le_ycoord_distance:
	LDA #$00
	STA z:z02
	LDA z:z01
	LSR
	LSR
	CMP z:z00
	BCS @continue
	INC z:z02
	ASL
	CMP z:z00
	BCS @continue
	INC z:z02

@continue:
	TYA
	ASL
	ASL
	CLC
	ADC z:z02
	TAY
	LDA @distance_toward_table, Y
	STA z:zbankswitch_index
	RTS

@distance_toward_table:
	.BYTE $04, $05, $06, $04, $08, $07, $06, $04
	.BYTE $0C, $0B, $0A, $04, $08, $09, $0A, $04
	.BYTE $04, $03, $02, $04, $00, $01, $02, $04
	.BYTE $0C, $0D, $0E, $04, $00, $0F, $0E, $04
