_draw_tiles:
	LDX z:ztiles_address + 1
	BEQ @skip
	LDA PPU_STATUS
	LDA z:ztiles_ppu_address + 1
	STA PPU_ADDRESS
	LDA z:ztiles_ppu_address
	STA PPU_ADDRESS
	LDA #$06
	STA bank_select
	LDA z:ztiles_bank
	STA bank_data
	LDA z:ztiles_size
	AND #%00000011
	TAX
	LDA draw_tiles_rate_table, X
	STA z:ztiles_size_rate
	LDA draw_tiles_size_table, X
	TAX
	LDY #$00
	STY PPU_CTRL

@loop:
	LDA (ztiles_address), Y
	STA PPU_DATA
	INY
	DEX
	BNE @loop
	STY z:ztotal_tiles_size

@skip:
	RTS

draw_tiles_size_table:
	.BYTE $40, $10, $20, $30

draw_tiles_rate_table:
	.BYTE $04, $01, $02, $03
