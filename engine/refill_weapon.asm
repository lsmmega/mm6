_asm_refill_weapon:
	LDY #$0B

@loop:
	LDA @ram_index_table, Y
	TAX
	LDA agame_progress, X
	STA z:z00
	LDA @clear_flags, Y
	AND z:z00
	BEQ @not_clear
	LDA @weapon_index_table, Y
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
	BEQ @no_beat
	LDA #$1B
	STA aweapon_energy + $09

@no_beat:
	RTS

@ram_index_table:
	.BYTE 0, 0, 0
	.BYTE 1, 1, 1
	.BYTE 2, 2, 2
	.BYTE 3, 3, 3

@clear_flags:
	.BYTE 1 << 0, 1 << 1, 1 << 2
	.BYTE 1 << 0, 1 << 1, 1 << 2
	.BYTE 1 << 0, 1 << 1, 1 << 2
	.BYTE 1 << 0, 1 << 1, 1 << 2

@weapon_index_table:
	.BYTE 3, 7, 7
	.BYTE 2, 1, 1
	.BYTE 4, 8, 8
	.BYTE 5, 6, 6
