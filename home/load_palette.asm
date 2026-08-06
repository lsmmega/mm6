_load_palette:
	STX z:z01
	STY z:z02
	PHA
	TAX
	LDA #$37
	LDY apalette_bank_select
	BEQ @lower
	LDA #$28

@lower:
	JSR _push_bankswitch
	LDA palettes_set_0_lo_pointers, X
	STA z:z08
	LDA palettes_set_0_hi_pointers, X
	STA z:z09
	LDY #$00
	LDA (z08), Y
	TAX
	INY

@loop:
	LDA (z08), Y
	BIT bittest6
	BEQ @not_black_set
	STA z:z00
	LDA #black
	STA abackground_palette_original, X
	INX
	LDA z:z00

@not_black_set:
	BIT bittest7
	BEQ @not_set_end
	LDY #$FF

@not_set_end:
	AND #%00111111
	STA abackground_palette_original, X
	INX
	INY
	BNE @loop
	INC z:zfade_in_out_flag
	JSR _pull_bankswitch
	PLA
	LDX z:z01
	LDY z:z02
	RTS
