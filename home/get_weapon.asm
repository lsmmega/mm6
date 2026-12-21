_jmp_get_weapon:
	callasm asm_get_weapon
	RTS

current_stage_to_current_weapon:
	.BYTE 3
	.BYTE 2
	.BYTE 5
	.BYTE 4
	.BYTE 1
	.BYTE 7
	.BYTE 6
	.BYTE 8

get_weapon_gfx_queue:
	.BYTE $00
	.BYTE $57
	.BYTE $5D
	.BYTE $58
	.BYTE $59
	.BYTE $5A
	.BYTE $5C
	.BYTE $5B
	.BYTE $00
	.BYTE $29
