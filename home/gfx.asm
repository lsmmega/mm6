_gfx_queue:
	STX z:z00
	LDX z:zppu_mask
	BEQ @disable
	PHA

@mainloop:
	LDX agfx_queue_index + 1
	INX
	TXA
	AND #%00000111
	CMP agfx_queue_index
	BNE @nz
	JSR _thread_wait
	JMP @mainloop

@nz:
	LDX agfx_queue_index + 1
	STA agfx_queue_index + 1
	PLA
	STA agfx_queue, X
	LDX z:z00
	RTS

@disable:
	PHA

@disable_loop:
	LDA z:ztiles_address + 1
	BEQ @idle
	JSR _thread_wait
	JMP @disable_loop

@idle:
	PLA
	PHA
	JSR _find_tiles_pointer
	LDA #$00
	STA z:zppu_mask
	STA PPU_MASK
	LDA z:zppu_ctrl
	AND #~sprites_leftmost_enable
	STA PPU_CTRL
	LDA z:ztiles_bank
	JSR _push_bankswitch
	LDA PPU_STATUS
	LDA z:ztiles_ppu_address + 1
	STA PPU_ADDRESS
	LDA z:ztiles_ppu_address
	STA PPU_ADDRESS

@loop_2:
	LDY #$00
	LDX #$10

@loop_1:
	LDA (ztiles_address), Y
	STA PPU_DATA
	INY
	DEX
	BNE @loop_1
	LDA z:ztiles_address
	CLC
	ADC #$10
	STA z:ztiles_address
	LDA z:ztiles_address + 1
	ADC #$00
	STA z:ztiles_address + 1
	DEC z:ztiles_size
	BNE @loop_2
	JSR _pull_bankswitch
	LDA #$00
	STA z:ztiles_address + 1
	LDA z:zppu_ctrl
	STA PPU_CTRL
	PLA
	LDX z:z00
	RTS
