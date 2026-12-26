_function_pointer:
_function_pointer_2:
	PHA
	STX z:zfunction_x
	LDA z:zbankswitch_index
	AND #%00111111
	TAX
	LDA @lo_jumptable, X
	STA z:z08
	LDA @hi_jumptable, X
	STA z:z09
	PLA
	LDX z:zfunction_x
	JMP (z08)

@lo_jumptable:
	.LOBYTES _asm_move_screen
	.LOBYTES _asm_object_set
	.LOBYTES _asm_load_enemies
	.LOBYTES _asm_function_43
	.LOBYTES _asm_gfx_queue_on_screen
	.LOBYTES _asm_function_45
	.LOBYTES _asm_load_object_set
	.LOBYTES $2000 | _asm_load_progress
	.LOBYTES $2000 | _asm_load_wily_castle_cutscene
	.LOBYTES $2000 | _asm_load_x_castle_cutscene
	.LOBYTES $2000 | _asm_get_weapon
	.LOBYTES $2000 | _asm_refill_weapon
	.LOBYTES $2000 | _asm_load_password_palettes

@hi_jumptable:
	.HIBYTES _asm_move_screen
	.HIBYTES _asm_object_set
	.HIBYTES _asm_load_enemies
	.HIBYTES _asm_function_43
	.HIBYTES _asm_gfx_queue_on_screen
	.HIBYTES _asm_function_45
	.HIBYTES _asm_load_object_set
	.HIBYTES $2000 | _asm_load_progress
	.HIBYTES $2000 | _asm_load_wily_castle_cutscene
	.HIBYTES $2000 | _asm_load_x_castle_cutscene
	.HIBYTES $2000 | _asm_get_weapon
	.HIBYTES $2000 | _asm_refill_weapon
	.HIBYTES $2000 | _asm_load_password_palettes
