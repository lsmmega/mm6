_draw_specific_16x16_tsa:
	LDA z:zstage_tsa_bank
	JSR _push_bankswitch
	LDA #>specific_16x16_tsa
	STA z:zspecific_16x16_tsa_pointer + 1
	LDA #<specific_16x16_tsa
	STA z:zspecific_16x16_tsa_pointer
	LDX z:zscreen_tiles
	LDA #$02
	STA adraw_screen_tiles_1, X
	STA adraw_screen_tiles_1 + $05, X
	LDA z:zycoord_to_ppu_address_temp
	STA adraw_screen_tiles_1 + $01, X
	STA adraw_screen_tiles_1 + $06, X
	LDA z:zdraw_screen_upper_ppu_address
	STA adraw_screen_tiles_1 + $02, X
	CLC
	ADC #$20
	STA adraw_screen_tiles_1 + $07, X
	LDY z:zspecific_16x16_tsa_index
	INC z:zspecific_16x16_tsa_index
	LDA (zspecific_16x16_tsa_pointer), Y
	INC z:zspecific_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $03, X
	LDA (zspecific_16x16_tsa_pointer), Y
	INC z:zspecific_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $04, X
	LDA (zspecific_16x16_tsa_pointer), Y
	INC z:zspecific_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $08, X
	LDA (zspecific_16x16_tsa_pointer), Y
	INC z:zspecific_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $09, X
	LDA #$01
	STA adraw_screen_tiles_1 + $0A, X
	LDA z:zdraw_screen_ppu_attibutes + 1
	STA adraw_screen_tiles_1 + $0B, X
	LDA z:zdraw_screen_ppu_attibutes
	STA adraw_screen_tiles_1 + $0C, X
	LDA z:zcoord_to_32x32_attributes
	ASL
	ASL
	ORA (zspecific_16x16_tsa_pointer), Y
	AND #%00001111
	TAX
	LDY z:zdraw_screen_ppu_address_to_attributes_index
	LDA adraw_screen_attributes, Y
	AND @specific_16x16_tsa_attributes_anded, X
	ORA @specific_16x16_tsa_attributes_ored, X
	STA adraw_screen_attributes, Y
	LDX z:zscreen_tiles
	STA adraw_screen_tiles_1 + $0D, X
	TXA
	CLC
	ADC #$0E
	STA z:zscreen_tiles
	JSR _pull_bankswitch
	RTS

@specific_16x16_tsa_attributes_anded:
	.BYTE %11111100, %11111100, %11111100, %11111100 ;topleft
	.BYTE %11001111, %11001111, %11001111, %11001111 ;bottomleft
	.BYTE %11110011, %11110011, %11110011, %11110011 ;topright
	.BYTE %00111111, %00111111, %00111111, %00111111 ;bottomright

@specific_16x16_tsa_attributes_ored:
	.BYTE %00000000, %00000001, %00000010, %00000011 ;topleft
	.BYTE %00000000, %00010000, %00100000, %00110000 ;bottomleft
	.BYTE %00000000, %00000100, %00001000, %00001100 ;topright
	.BYTE %00000000, %01000000, %10000000, %11000000 ;bottomright
