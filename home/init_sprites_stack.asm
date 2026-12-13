_push_init_sprites_stack:
	PLA
	CLC
	ADC #$01
	STA z:zfunction_a
	PLA
	ADC #$00
	STA z:zfunction_x
	LDA z:z04
	PHA
	LDA z:z05
	PHA
	LDA z:z06
	PHA
	LDA z:z07
	PHA
	JMP (zfunction_a)

_pull_init_sprites_stack:
	PLA
	CLC
	ADC #$01
	STA z:zfunction_a
	PLA
	ADC #$00
	STA z:zfunction_x
	PLA
	STA z:z07
	PLA
	STA z:z06
	PLA
	STA z:z05
	PLA
	STA z:z04
	JMP (zfunction_a)
