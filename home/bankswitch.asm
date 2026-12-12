_jmp_function:
	STA z:zfunction_a
	STX z:zfunction_x
	LDA z:z10
	PHA
	TSX
	STX z:z10
	JSR _get_function_index
	LDA z:zbankswitch_index
	ASL
	ROL
	ROL
	AND #%00000011
	TAX
	LDA @function_bankswitch_table, X
	TAX
	JSR _push_bankswitch
	INX
	TXA
	JSR _lower_bankswitch
	LDA z:zfunction_a
	LDX z:zfunction_x
	JSR _function_pointer
	JSR _pull_bankswitch
	STA z:zfunction_a
	STX z:zfunction_x
	PLA
	STA z:z10
	LDA z:zfunction_a
	LDX z:zfunction_x
	RTS

@function_bankswitch_table:
	.BYTE $3C, $3A, $38, $36

_get_function_index:
	STA z:z00
	STX z:z01
	STY z:z02
	LDX z:z10
	LDA astack + 2, X
	STA z:z08
	LDA astack + 3, X
	STA z:z09
	LDY #$01
	LDA (z08), Y
	STA $11
	LDA z:z08
	CLC
	ADC #$01
	STA astack + 2, X
	LDA z:z09
	ADC #$00
	STA astack + 3, X
	LDA z:z00
	LDX z:z01
	LDY z:z02
	RTS

_push_bankswitch:
	STA z:zbankswitch_a
	STX z:zbankswitch_x
	TSX
	DEX
	DEX
	TXS
	LDA astack + 3, X
	STA astack + 1, X
	LDA astack + 4, X
	STA astack + 2, X
	LDA z:zlast_bank_data_1
	STA astack + 3, X
	LDA z:zlast_bank_data_2
	STA astack + 4, X
	LDA #$06
	STA z:zlast_bank_select
	STA bank_select
	LDA z:zbankswitch_a
	STA z:zlast_bank_data_1
	STA bank_data
	LDX z:zbankswitch_x
	RTS

_entire_bankswitch:
	LDA #$06
	STA z:zlast_bank_select
	STA bank_select
	STY z:zlast_bank_data_1
	STY bank_data
	INY
	STY z:zlast_bank_data_2
	LDA #$07
	STA z:zlast_bank_select
	STA bank_select
	STY bank_data
	RTS

_lower_bankswitch:
	PHA
	STA z:zlast_bank_data_2
	LDA #$07
	STA z:zlast_bank_select
	STA bank_select
	PLA
	STA bank_data
	RTS

_pull_bankswitch:
	STA z:zbankswitch_a
	STX z:zbankswitch_x
	TSX
	LDA #$06
	STA z:zlast_bank_select
	STA bank_select
	LDA astack + 3, X
	STA z:zlast_bank_data_1
	STA bank_data
	LDA #$07
	STA z:zlast_bank_select
	STA bank_select
	LDA astack + 4, X
	STA z:zlast_bank_data_2
	STA bank_data
	LDA astack + 1, X
	STA astack + 3, X
	LDA astack + 2, X
	STA astack + 4, X
	INX
	INX
	TXS
	LDA z:zbankswitch_a
	LDX z:zbankswitch_x
	RTS
