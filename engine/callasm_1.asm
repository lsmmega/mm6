_function_pointer_1:
	PHA
	STX z:zfunction_x
	LDX z:zbankswitch_index
	LDA @lo_jumptable, X
	STA z:z08
	LDA @hi_jumptable, X
	STA z:z09
	PLA
	LDX z:zfunction_x
	JMP (z08)

@lo_jumptable:
	.LOBYTES _asm_screen_set              
	.LOBYTES _asm_opening                 
	.LOBYTES _asm_check_game_over_password
	.LOBYTES _asm_boss_show               

@hi_jumptable:
	.HIBYTES _asm_screen_set              
	.HIBYTES _asm_opening                 
	.HIBYTES _asm_check_game_over_password
	.HIBYTES _asm_boss_show               
