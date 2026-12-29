_object_horizontal_speed_up:
	STA z:z00
	CLC
	LDA airq_ycoord_speed_fraction_1, X
	ADC speed_low_delta_rate, Y
	STA airq_ycoord_speed_fraction_1, X
	STA z:zobject_xcoord_speed_low
	LDA airq_ycoord_speed_1, X
	ADC speed_high_delta_rate, Y
	STA airq_ycoord_speed_1, X
	STA z:zobject_xcoord_speed_high
	LDY z:z00
	CPY #$FF
	BEQ @continue
	CMP limited_xcoord_speed_high_table, Y
	BNE @continue
	LDA limited_xcoord_speed_low_table, Y
	CMP z:zobject_xcoord_speed_low
	BCS @continue
	STA airq_ycoord_speed_fraction_1, X
	STA z:zobject_xcoord_speed_low

@continue:
	LDA aobject_toward, X
	CMP #$0C
	BNE @quit
	LDA z:zobject_xcoord_speed_low
	EOR #%11111111
	STA z:zobject_xcoord_speed_low
	LDA z:zobject_xcoord_speed_high
	EOR #%11111111
	STA z:zobject_xcoord_speed_high
	INC z:zobject_xcoord_speed_low
	BNE @quit
	INC z:zobject_xcoord_speed_high

@quit:
	RTS

limited_xcoord_speed_high_table:
	.BYTE 1, 3, 2

limited_xcoord_speed_low_table:
	.BYTE $80, $00, $80

_object_horizontal_speed_down:
	SEC
	LDA airq_ycoord_speed_fraction_1, X
	SBC speed_low_delta_rate, Y
	STA airq_ycoord_speed_fraction_1, X
	STA z:zobject_xcoord_speed_low
	LDA airq_ycoord_speed_1, X
	SBC speed_high_delta_rate, Y
	STA airq_ycoord_speed_1, X
	STA z:zobject_xcoord_speed_high
	LDA aobject_toward, X
	CMP #$0C
	BNE _object_speed_quit_common
	LDA z:zobject_xcoord_speed_low
	EOR #%11111111
	STA z:zobject_xcoord_speed_low
	LDA z:zobject_xcoord_speed_high
	EOR #%11111111
	STA z:zobject_xcoord_speed_high
	INC z:zobject_xcoord_speed_low
	BNE _object_speed_quit_common
	INC z:zobject_xcoord_speed_high
	RTS

_object_vertical_speed_up:
	CLC
	LDA airq_ycoord_speed_fraction_3, X
	ADC speed_low_delta_rate, Y
	STA airq_ycoord_speed_fraction_3, X
	STA z:zobject_ycoord_speed_low
	LDA airq_ycoord_speed_3, X
	ADC speed_high_delta_rate, Y
	STA airq_ycoord_speed_3, X
	STA z:zobject_ycoord_speed_high
	LDA aobject_toward, X
	BNE _object_speed_quit_common
	LDA z:zobject_ycoord_speed_low
	EOR #%11111111
	STA z:zobject_ycoord_speed_low
	LDA z:zobject_ycoord_speed_high
	EOR #%11111111
	STA z:zobject_ycoord_speed_high
	INC z:zobject_ycoord_speed_low
	BNE _object_speed_quit_common
	INC z:zobject_ycoord_speed_high

_object_speed_quit_common:
	RTS

_object_vertical_speed_down:
	SEC
	LDA airq_ycoord_speed_fraction_3, X
	SBC speed_low_delta_rate, Y
	STA airq_ycoord_speed_fraction_3, X
	STA z:zobject_ycoord_speed_low
	LDA airq_ycoord_speed_3, X
	SBC speed_high_delta_rate, Y
	STA airq_ycoord_speed_3, X
	STA z:zobject_ycoord_speed_high
	LDA aobject_toward, X
	BNE _object_speed_quit_common
	LDA z:zobject_ycoord_speed_low
	EOR #%11111111
	STA z:zobject_ycoord_speed_low
	LDA z:zobject_ycoord_speed_high
	EOR #%11111111
	STA z:zobject_ycoord_speed_high
	INC z:zobject_ycoord_speed_low
	BNE _object_speed_quit_common
	INC z:zobject_ycoord_speed_high
	RTS

speed_low_delta_rate:
	.BYTE $10, $08, $40, $2A, $1A, $80, $00, $20
	.BYTE $00, $30

speed_high_delta_rate:
	.BYTE $00, $00, $00, $00, $00, $00, $01, $00
	.BYTE $0C, $00
