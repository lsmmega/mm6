_draw_specific_16x16_tsa:
	LDA z:zstage_tsa_bank
	JSR _push_bankswitch
	LDA #>specific_16x16_tsa
	STA z:zcurrent_16x16_tsa_pointer + 1
	LDA #<specific_16x16_tsa
	STA z:zcurrent_16x16_tsa_pointer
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
	LDA (zcurrent_16x16_tsa_pointer), Y
	INC z:zcurrent_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $03, X
	LDA (zcurrent_16x16_tsa_pointer), Y
	INC z:zcurrent_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $04, X
	LDA (zcurrent_16x16_tsa_pointer), Y
	INC z:zcurrent_16x16_tsa_pointer + 1
	STA adraw_screen_tiles_1 + $08, X
	LDA (zcurrent_16x16_tsa_pointer), Y
	INC z:zcurrent_16x16_tsa_pointer + 1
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
	ORA (zcurrent_16x16_tsa_pointer), Y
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

_tsa:
	LDX z:zcurrent_objects_index_handle
	LDA aobject_xcoord_high, X
	STA z:ztsa_xcoord_high
	LDA z:z00
	BPL @right
	DEC z:ztsa_xcoord_high

@right:
	CLC
	ADC aobject_xcoord_low, X
	STA z:ztsa_xcoord_low
	LDA #$00
	ADC z:ztsa_xcoord_high
	STA z:ztsa_xcoord_high
	LDA aobject_ycoord_high, X
	STA z:ztsa_ycoord_high
	LDA z:z01
	BPL @up
	DEC z:ztsa_ycoord_high

@up:
	CLC
	ADC aobject_ycoord_low, X
	STA z:ztsa_ycoord_low
	LDA #$00
	ADC z:ztsa_ycoord_high
	BEQ @not_oob_y
	BPL @on_bottom
	BMI @on_top

@not_oob_y:
	LDA z:ztsa_ycoord_low
	CMP #$F0
	BCC @continue_1

@on_bottom:
	LDA #$E8
	STA z:ztsa_ycoord_low
	BNE @continue_1

@on_top:
	LDA #$00
	STA z:ztsa_ycoord_low

@continue_1:
	LDA z:zirq_flag
	BNE @irq_set
	JMP @read_tsa_data

@irq_set:
	LDA z:zcurrent_stage
	BNE @not_blizzard
	LDA #$40
	CLC
	ADC ablizzard_marine_ycoord_offset_collision + 1
	STA z:z02
	LDA z:ztsa_ycoord_low
	CMP #$38
	BCC @continue_2
	CMP #$C0
	BCS @continue_2
	CMP z:z02
	BCS @not_collision_1
	RTS

@not_collision_1:
	SEC
	SBC ablizzard_marine_ycoord_offset_collision + 1
	STA z:ztsa_ycoord_low

@continue_2:
	JMP @read_tsa_data

@not_blizzard:
	CMP #stage_knightman
	BNE @not_knight
	LDA z:ztsa_ycoord_low
	CMP #$BF
	BCS @continue_3
	CMP airq_scanline
	BCC @not_collision_2
	RTS

@not_collision_2:
	CLC
	ADC ascreen_ycoord_offset
	STA z:ztsa_ycoord_low

@not_knight:
@continue_3:
	CMP #stage_centaurman
	BNE @not_centaur
	LDA z:ztsa_ycoord_low
	CMP #$7F
	BCS @read_tsa_data
	CMP airq_scanline
	BCC @not_collision_3
	RTS

@not_collision_3:
	CLC
	ADC ascreen_ycoord_offset
	STA z:ztsa_ycoord_low

@not_centaur:
@read_tsa_data:
	LDA z:zstage_tsa_bank
	JSR _push_bankswitch
	LDA z:zstage_mapset_bank
	JSR _lower_bankswitch
	LDA #$00
	STA z:z03
	STA z:zcurrent_16x16_tsa_pointer
	LDA z:ztsa_xcoord_low
	LSR z:ztsa_xcoord_high
	ROR
	LSR z:ztsa_xcoord_high
	ROR
	LSR z:ztsa_xcoord_high
	ROR
	LSR z:ztsa_xcoord_high
	ROR
	LSR z:ztsa_xcoord_high
	ROR
	BCC @bit4_not_set_1
	INC z:z03

@bit4_not_set_1:
	TAY
	LDA z:ztsa_ycoord_low
	LSR
	LSR
	LSR
	LSR
	LSR
	BCC @bit4_not_set_2
	INC z:z03
	INC z:z03

@bit4_not_set_2:
	CLC
	ADC z:zmapset_pointer + 1
	STA z:zcurrent_mapset_pointer + 1
	LDA z:zmapset_pointer
	STA z:zcurrent_mapset_pointer
	LDA (zcurrent_mapset_pointer), Y
	STA z:zcurrent_32x32_tsa_pointer
	LDA #$00
	ASL z:zcurrent_32x32_tsa_pointer
	ROL
	ASL z:zcurrent_32x32_tsa_pointer
	ROL
	ADC z:zstage_32x32_tsa_pointer + 1
	STA z:zcurrent_32x32_tsa_pointer + 1
	LDY z:z03
	LDA (zcurrent_32x32_tsa_pointer), Y
	LDY z:zstage_16x16_tsa_pointer + 1
	INY
	INY
	INY
	INY
	STY z:zcurrent_16x16_tsa_pointer + 1
	PHA
	PHA
	AND #%00000111
	TAY
	LDA bits_anded_table, Y
	STA z:z02
	PLA
	LSR
	LSR
	LSR
	TAY
	LDA adestroy_block_flags, Y
	AND z:z02
	BEQ @not_in_destroy_block
	LDA #>specific_16x16_tsa_attributes
	STA z:zcurrent_16x16_tsa_pointer + 1

@not_in_destroy_block:
	PLA
	TAY
	LDA (zcurrent_16x16_tsa_pointer), Y
	LSR
	LSR
	LSR
	LSR
	CMP z:zbankswitch_index
	BCC @not_use_tsa_table
	STY z:zcurrent_16x16_destroy_block_index
	STA z:zbankswitch_index
	LDY z:zcurrent_stage
	LDA @stage_tsa_index_table, Y
	ASL
	ASL
	ASL
	ASL
	ORA z:zbankswitch_index
	TAY
	LDA @stage_tsa_set_index_table, Y
	STA z:zbankswitch_index

@not_use_tsa_table:
	JSR _pull_bankswitch
	RTS

@stage_tsa_index_table:
	.BYTE $00 ;blizzardman
	.BYTE $00 ;windman
	.BYTE $01 ;plantman
	.BYTE $00 ;flameman
	.BYTE $02 ;yamatoman
	.BYTE $00 ;tomahawkman
	.BYTE $02 ;knightman
	.BYTE $00 ;centaurman
	.BYTE $03 ;x1
	.BYTE $03 ;x2
	.BYTE $03 ;x3
	.BYTE $03 ;x4
	.BYTE $00 ;wily1
	.BYTE $00 ;wily2
	.BYTE $01 ;wily3
	.BYTE $00 ;wily4

@stage_tsa_set_index_table:
;0
	.BYTE $00, $01, $02, $03, $04, $05, $06, $07
	.BYTE $08, $09, $0A, $0B, $0C, $0D, $0E, $0F

;1
	.BYTE $00, $01, $02, $03, $04, $11, $06, $07
	.BYTE $08, $09, $0A, $0B, $0C, $1F, $10, $0F

;2
	.BYTE $00, $01, $02, $03, $04, $13, $06, $15
	.BYTE $08, $17, $0A, $0B, $0C, $19, $0E, $0F

;3
	.BYTE $00, $01, $02, $03, $04, $1D, $06, $07
	.BYTE $08, $01, $0A, $0B, $0C, $1B, $0E, $0F

_object_left_hit_block:
	LDA #$00
	STA z:zobject_ycoord_speed_high
	LDA z:ztsa_xcoord_low
	AND #%00001111
	TAY
	LDA object_hit_block_speed_table, Y
	STA z:zobject_xcoord_speed_high
	RTS

_object_right_hit_block:
	LDA #$00
	STA z:zobject_ycoord_speed_high
	LDA z:ztsa_xcoord_low
	AND #%00001111
	TAY
	LDA object_hit_block_speed_table + 8, Y
	STA z:zobject_xcoord_speed_high
	RTS

_object_hit_block_vertical:
	LDA #$00
	STA z:zobject_xcoord_speed_high
	LDA z:ztsa_ycoord_low
	AND #%00001111
	TAY
	LDA object_hit_block_speed_table, Y
	STA z:zobject_ycoord_speed_high
	RTS

object_hit_block_speed_table:
	.BYTE -1, -2, -3, -4, -5, -6, -7, -8
	.BYTE +8, +7, +6, +5, +4, +3, +2, +1
	.BYTE -1, -2, -3, -4, -5, -6, -7, -8
