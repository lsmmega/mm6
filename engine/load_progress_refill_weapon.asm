_asm_load_progress:
	LDA z:zcurrent_stage
	CMP #$09
	BCS _asm_not_refill_weapon

_asm_refill_weapon:
	LDY #$0B

@loop:
	LDA $2000 | refill_weapon_ram_index_table, Y
	TAX
	LDA agame_progress, X
	STA z:z00
	LDA $2000 | refill_weapon_clear_flags, Y
	AND z:z00
	BEQ @not_clear
	LDA $2000 | refill_weapon_weapon_index_table, Y
	TAX
	LDA #$1B
	STA aweapon_energy, X

@not_clear:
	DEY
	BPL @loop
	LDA agame_progress
	AND agame_progress + 1
	AND agame_progress + 2
	AND agame_progress + 3
	AND #%00000100
	BEQ _asm_not_refill_weapon
	LDA #$1B
	STA aweapon_energy + $09

_asm_not_refill_weapon:
	RTS

refill_weapon_ram_index_table:
	.BYTE 0, 0, 0
	.BYTE 1, 1, 1
	.BYTE 2, 2, 2
	.BYTE 3, 3, 3

refill_weapon_clear_flags:
	.BYTE 1 << 0, 1 << 1, 1 << 2
	.BYTE 1 << 0, 1 << 1, 1 << 2
	.BYTE 1 << 0, 1 << 1, 1 << 2
	.BYTE 1 << 0, 1 << 1, 1 << 2

refill_weapon_weapon_index_table:
	.BYTE 3, 7, 7
	.BYTE 2, 1, 1
	.BYTE 4, 8, 8
	.BYTE 5, 6, 6
