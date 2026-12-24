_run_with_gravity:
	LDA airq_ycoord_speed_fraction_2, X
	ORA #$01
	CLC
	ADC z:z00
	STA airq_ycoord_speed_fraction_2, X
	STA z:zobject_ycoord_speed_low
	LDA #$00
	ADC airq_ycoord_speed_2, X
	BMI @not_max
	CMP #$08
	BCC @not_max
	LDA #$07

@not_max:
	STA airq_ycoord_speed_2, X
	STA z:zobject_ycoord_speed_high
	RTS
