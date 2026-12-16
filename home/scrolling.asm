_scrolling_vertical:
	LDA #nametable_top_left
	STA z:znametable_arrangement
	LDA #$68
	STA z:zdraw_screen_flag
	LDA z:zstage_tsa_bank
	JSR _push_bankswitch
	LDA z:zstage_mapset_bank
	JSR _lower_bankswitch
	LDA z:zxcoord_to_ppu_address_temp
	AND #%00000011
	ORA #$20
	STA z:z01
	LDA z:zdraw_vertical_process_2
	AND #%00000010
	ORA z:zstage_32x32_tsa_pointer
	STA z:zstage_32x32_tsa_pointer
	LDA z:zstage_16x16_tsa_pointer + 1
	PHA
	CLC
	ADC #$04
	STA z:z09
	LDA z:zdraw_vertical_process_2
	AND #%00000001
	ASL
	PHA
	CLC
	ADC z:zstage_16x16_tsa_pointer + 1
	STA z:zstage_16x16_tsa_pointer + 1
	PLA
	CLC
	ADC #>specific_16x16_tsa
	STA z:zoam_attributes
	LDA z:zstage_16x16_tsa_pointer
	STA z:zcurrent_16x16_tsa_pointer
	STA z:z08
	LDA z:zxcoord_to_ppu_address_temp
	AND #%00011100
	STA z:zxcoord_to_ppu_address_temp
	STA z:zcoord_to_draw_ram_index
	LDA z:zcoord_to_32x32_attributes
	AND #%00000001
	STA z:zcoord_to_32x32_attributes
	TAY
	LDA scrolling_vertical_attributes_anded_table, Y
	STA z:z00
	LDA z:zdraw_screen_ppu_address_to_attributes_index
	AND #%11111000
	TAY
	ORA #$00
	STA z:z0A
	ORA #$40
	STA z:z04
	LDX #$08

@loop:
	LDA adraw_screen_attributes, Y
	AND z:z00
	STA adraw_screen_attributes, Y
	INY
	DEX
	BNE @loop
	LDA z:zdraw_screen_ppu_address_to_attributes_index
	AND #%00000111
	STA z:z03
	LDA #$03
	STA z:z0B
	STA z:z05
	LDA z:zcoord_to_32x32_attributes
	ASL
	ASL
	ASL
	ORA #$60
	STA z:z0C
	LDA #$FF
	STA z:z0D

@mapset_loop:
	LDY #$00
	STY z:zcurrent_32x32_tsa_pointer + 1
	LDA (zcurrent_mapset_pointer), Y
	ASL
	ROL z:zcurrent_32x32_tsa_pointer + 1
	ASL
	ROL z:zcurrent_32x32_tsa_pointer + 1
	CLC
	ADC z:zstage_32x32_tsa_pointer
	STA z:zcurrent_32x32_tsa_pointer
	LDA z:zstage_32x32_tsa_pointer + 1
	ADC z:zcurrent_32x32_tsa_pointer + 1
	STA z:zcurrent_32x32_tsa_pointer + 1

@32x32_tsa_loop:
	LDA z:zstage_16x16_tsa_pointer + 1
	STA z:zcurrent_16x16_tsa_pointer + 1
	LDY #$00
	LDA (zcurrent_32x32_tsa_pointer), Y
	STA z:z02
	TAY
	AND #%00000111
	TAX
	LDA destroy_block_anded_table, X
	STA z:z00
	TYA
	LSR
	LSR
	LSR
	TAX
	LDA adestroy_block_flags, X
	AND z:z00
	BEQ @no_destroy_block
	LDA z:zoam_attributes
	STA z:zcurrent_16x16_tsa_pointer + 1
	LDA specific_16x16_tsa_attributes, Y
	JMP @continue

@no_destroy_block:
	LDA (z08), Y

@continue:
	STA z:z06
	AND #%00000011
	TAY
	LDA z:z01
	CMP #$21
	BCS @oob
	LDA (z0C), Y
	LDY z:z03
	ORA (z0A), Y
	STA (z0A), Y

@oob:
	LDA z:z0C
	EOR #%00000100
	STA z:z0C

@16x16_tsa_loop:
	LDY z:z02
	LDA (zcurrent_16x16_tsa_pointer), Y
	LDY z:zcoord_to_draw_ram_index
	STA adraw_screen_tiles_2, Y
	INY
	TYA
	AND #%00011111
	STA z:zcoord_to_draw_ram_index
	DEC z:z01
	BEQ @done
	TYA
	AND #%00000011
	BNE @mapset_done
	INC z:z03
	LDA z:z03
	AND #%00000111
	STA z:z03
	INC z:zcurrent_mapset_pointer
	JMP @mapset_loop

@mapset_done:
	AND #%00000001
	BNE @32x32_tsa_done
	INC z:zcurrent_32x32_tsa_pointer
	JMP @32x32_tsa_loop

@32x32_tsa_done:
	INC z:zcurrent_16x16_tsa_pointer + 1
	BNE @16x16_tsa_loop

@done:
	PLA
	STA z:zstage_16x16_tsa_pointer + 1
	LDA z:zstage_32x32_tsa_pointer
	AND #%11111100
	STA z:zstage_32x32_tsa_pointer
	JSR _pull_bankswitch
	RTS

_scrolling_horizontal:
	LDA #nametable_top_right
	STA z:znametable_arrangement
	LDA z:zstage_tsa_bank
	JSR _push_bankswitch
	LDA z:zstage_mapset_bank
	JSR _lower_bankswitch
	LDA z:zdraw_vertical_process_2
	AND #%00000011
	CLC
	ADC #$20
	STA z:z01
	LDA z:zxcoord_to_ppu_address_temp
	AND #%00000010
	LSR
	ORA z:zstage_32x32_tsa_pointer
	STA z:zstage_32x32_tsa_pointer
	LDA z:zstage_16x16_tsa_pointer + 1
	PHA
	CLC
	ADC #$04
	STA z:z09
	LDA z:zxcoord_to_ppu_address_temp
	AND #%00000001
	PHA
	CLC
	ADC z:zstage_16x16_tsa_pointer + 1
	STA z:zstage_16x16_tsa_pointer + 1
	PLA
	CLC
	ADC #>specific_16x16_tsa
	STA z:zoam_attributes
	LDA z:zstage_16x16_tsa_pointer
	STA z:zcurrent_16x16_tsa_pointer
	STA z:z08
	LDA #$00
	STA z:zcoord_to_draw_ram_index
	LDA z:zcoord_to_32x32_attributes
	AND #%00000010
	ASL
	ORA #$60
	STA z:z0C
	LDA #$FF
	STA z:z0D
	LSR z:zcoord_to_32x32_attributes
	LDY z:zcoord_to_32x32_attributes
	LDA scrolling_horizontal_attributes_anded_table, Y
	STA z:z00
	LDY z:zdraw_screen_ppu_address_to_attributes_index
	STY z:z03
	LDX #$09

@loop:
	LDA adraw_screen_attributes, Y
	AND z:z00
	STA adraw_screen_attributes, Y
	TYA
	CLC
	ADC #$08
	AND #%00111111
	TAY
	DEX
	BNE @loop

@mapset_loop:
	LDY #$00
	STY z:zcurrent_32x32_tsa_pointer + 1
	LDA (zcurrent_mapset_pointer), Y
	ASL
	ROL z:zcurrent_32x32_tsa_pointer + 1
	ASL
	ROL z:zcurrent_32x32_tsa_pointer + 1
	CLC
	ADC z:zstage_32x32_tsa_pointer
	STA z:zcurrent_32x32_tsa_pointer
	LDA z:zstage_32x32_tsa_pointer + 1
	ADC z:zcurrent_32x32_tsa_pointer + 1
	STA z:zcurrent_32x32_tsa_pointer + 1

@32x32_tsa_loop:
	LDA z:zstage_16x16_tsa_pointer + 1
	STA z:zcurrent_16x16_tsa_pointer + 1
	LDY #$00
	LDA (zcurrent_32x32_tsa_pointer), Y
	STA z:z02
	TAY
	AND #%00000111
	TAX
	LDA destroy_block_anded_table, X
	STA z:z00
	TYA
	LSR
	LSR
	LSR
	TAX
	LDA adestroy_block_flags, X
	AND z:z00
	BEQ @no_destroy_block
	LDA z:zoam_attributes
	STA z:zcurrent_16x16_tsa_pointer + 1
	LDA specific_16x16_tsa_attributes, Y
	JMP @continue

@no_destroy_block:
	LDA (z08), Y

@continue:
	STA z:z06
	AND #%00000011
	TAY
	LDA (z0C), Y
	LDX z:z03
	ORA adraw_screen_attributes, X
	STA adraw_screen_attributes, X
	LDA z:z0C
	EOR #%00001000
	STA z:z0C

@16x16_tsa_loop:
	LDY z:z02
	LDA (zcurrent_16x16_tsa_pointer), Y
	LDY z:zcoord_to_draw_ram_index
	STA adraw_screen_tiles_2, Y
	INY
	STY z:zcoord_to_draw_ram_index
	DEC z:z01
	BEQ @done
	TYA
	AND #%00000011
	BNE @mapset_done
	LDA z:z03
	CLC
	ADC #$08
	AND #%01111111
	STA z:z03
	INC z:zcurrent_mapset_pointer + 1
	JMP @mapset_loop

@mapset_done:
	AND #%00000001
	BNE @32x32_tsa_done
	INC z:zcurrent_32x32_tsa_pointer
	INC z:zcurrent_32x32_tsa_pointer
	JMP @32x32_tsa_loop

@32x32_tsa_done:
	INC z:zcurrent_16x16_tsa_pointer + 1
	INC z:zcurrent_16x16_tsa_pointer + 1
	BNE @16x16_tsa_loop

@done:
	LDA #$76
	STA z:zdraw_screen_flag
	PLA
	STA z:zstage_16x16_tsa_pointer + 1
	LDA z:zstage_32x32_tsa_pointer
	AND #%11111100
	STA z:zstage_32x32_tsa_pointer
	JSR _pull_bankswitch
	RTS
