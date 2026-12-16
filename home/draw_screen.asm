_draw_screen:
	LDA z:zdraw_screen_flag
	BEQ @skip
	LDX #$00
	STX z:zdraw_screen_flag
	CMP #$68
	BNE @vertical
	LDA PPU_STATUS
	LDX #$00
	STX PPU_CTRL
	LDY #$20
	LDA z:zdraw_screen_upper_ppu_address + 1
	STA PPU_ADDRESS
	LDA z:zdraw_screen_upper_ppu_address
	AND #%11100000
	STA PPU_ADDRESS

@loop_1:
	LDA adraw_screen_tiles_2, X
	STA PPU_DATA
	INX
	DEY
	BNE @loop_1
	LDA z:zdraw_screen_ppu_address_to_attributes_index
	AND #%11111000
	TAX
	LDY #$08
	LDA z:zdraw_screen_ppu_attibutes + 1
	STA PPU_ADDRESS
	LDA z:zdraw_screen_ppu_attibutes
	AND #%11111000
	STA PPU_ADDRESS

@loop_2:
	LDA adraw_screen_attributes, X
	STA PPU_DATA
	INX
	DEY
	BNE @loop_2
	LDA z:zppu_ctrl
	STA PPU_CTRL

@skip:
	RTS

@vertical:
	LDA PPU_STATUS
	LDA z:zppu_ctrl
	AND #~(all_nametable | draw_vertical | nmi_enable)
	ORA #draw_vertical
	STA PPU_CTRL
	LDA #$1E
	SEC
	SBC z:zdraw_vertical_process_1
	TAY
	LDA z:zdraw_vertical_process_2
	AND #%00000011
	TAX
	LDA z:zdraw_screen_upper_ppu_address + 1
	STA PPU_ADDRESS
	LDA z:zdraw_screen_upper_ppu_address
	STA PPU_ADDRESS

@loop_3:
	LDA adraw_screen_tiles_2, X
	STA PPU_DATA
	INX
	DEY
	BNE @loop_3
	LDA z:zdraw_vertical_process_1
	LSR
	LSR
	STA z:zirq_pointer
	LDA #$08
	SEC
	SBC z:zirq_pointer
	TAY
	LDX z:zdraw_screen_ppu_address_to_attributes_index
	LDA z:zdraw_screen_ppu_attibutes

@loop_4:
	LDA z:zdraw_screen_ppu_attibutes + 1
	STA PPU_ADDRESS
	LDA z:zdraw_screen_ppu_attibutes
	STA PPU_ADDRESS
	LDA adraw_screen_attributes, X
	STA PPU_DATA
	TXA
	CLC
	ADC #$08
	TAX
	LDA z:zdraw_screen_ppu_attibutes
	CLC
	ADC #$08
	STA z:zdraw_screen_ppu_attibutes
	DEY
	BNE @loop_4
	LDA z:zppu_ctrl
	STA PPU_CTRL
	RTS
