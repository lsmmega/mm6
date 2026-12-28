_probability:
	LDA #$00
	STA z:z00
	LDY #$FF

@loop:
	INY
	LDA (z08), Y
	CLC
	ADC z:z00
	STA z:z00
	CMP z:zrandom_1
	BCC @loop
	RTS
