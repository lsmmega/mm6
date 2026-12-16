_coord_to_ppu_address:
	LDA #$08
	STA z:zycoord_to_ppu_address_temp
	LDA z:ztsa_ycoord_low
	AND #%11111000
	ASL
	ROL z:zycoord_to_ppu_address_temp
	ASL
	ROL z:zycoord_to_ppu_address_temp
	STA z:zdraw_screen_upper_ppu_address
	LDA z:ztsa_xcoord_low
	LSR
	LSR
	LSR
	STA z:zxcoord_to_ppu_address_temp
	ORA z:zdraw_screen_upper_ppu_address
	STA z:zdraw_screen_upper_ppu_address
	LDA z:zdraw_screen_upper_ppu_address
	AND #%01000000
	ASL
	ASL
	ROL
	STA z:zcoord_to_32x32_attributes
	LDA z:zdraw_screen_upper_ppu_address
	AND #%00000010
	ORA z:zcoord_to_32x32_attributes
	STA z:zcoord_to_32x32_attributes
	LDA z:zycoord_to_ppu_address_temp
	STA z:z00
	LDA z:zdraw_screen_upper_ppu_address
	LSR z:z00
	ROR
	LSR z:z00
	ROR
	LSR
	LSR
	STA z:zdraw_vertical_process_1
	LSR z:zdraw_vertical_process_1
	AND #%11111000
	STA z:zdraw_screen_ppu_attibutes
	LDA z:zdraw_screen_upper_ppu_address
	AND #%00011111
	LSR
	LSR
	ORA z:zdraw_screen_ppu_attibutes
	STA z:zdraw_screen_ppu_address_to_attributes_index
	ORA #$C0
	STA z:zdraw_screen_ppu_attibutes
	LDA #$23
	STA z:zdraw_screen_ppu_attibutes + 1
	RTS
