_init_stage:
	PHA
	TAY
	STA z:zcurrent_stage
	AND #%00000111
	STA acurrent_boss
	LDA z:zppu_mask
	PHA
	callasm asm_load_enemies
	LDA stage_palette_index_table, Y
	JSR _load_palette
	LDA stage_track_queue_table, Y
	STA z:ztrack_queue
	LDA #$1B
	STA aobject_hp
	LDA stage_tsa_bank_table, Y
	STA z:zstage_tsa_bank
	LDA stage_mapset_bank_table, Y
	STA z:zstage_mapset_bank
	LDA stage_mapset_lo_pointers, Y
	STA z:zmapset_pointer
	LDA stage_mapset_hi_pointers, Y
	STA z:zmapset_pointer + 1
	LDA stage_32x32_tsa_hi_pointers, Y
	STA z:zstage_32x32_tsa_pointer + 1
	LDA stage_16x16_tsa_hi_pointers, Y
	STA z:zstage_16x16_tsa_pointer + 1
	LDA stage_start_gfx_queue_table, Y
	STA astage_start_gfx_queue
	LDY #$01
	JSR _clean_thread_flag
	LDY #$02
	JSR _clean_thread_flag
	LDA #$00
	STA z:zppu_mask
	STA PPU_MASK
	STA z:zstage_status
	STA z:zcharge_shot_timer
	STA ablizzard_marine_ycoord_offset_collision + 1
	STA z:zirq_flag
	STA ablizzard_marine_ycoord_offset_collision
	STA z:zscreen_xcoord_low
	STA z:zscreen_xcoord
	STA z:ztsa_xcoord_low
	STA z:zscreen_ycoord_high
	STA z:zscreen_ycoord_low
	STA z:zscreen_ycoord
	STA z:zscreen_horizontal_flag
	STA z:ztsa_xcoord_high
	LDA acheckpoint_screen
	STA z:zscreen_xcoord_high
	TAY
	callasm asm_load_object_set
	LDA #$FF
	STA alast_screen_gfx_queue
	JSR _load_background
	JSR _draw_sprites
	PLA
	STA z:zppu_mask
	LDA #nametable_top_right
	STA z:znametable_arrangement
	PLA
	RTS

_load_background:
	LDA astage_start_gfx_queue
	JSR _gfx_queue
	LDA alast_scrolling_gfx_queue
	BEQ @skip
	JSR _gfx_queue

@skip:
	LDA z:zscreen_xcoord_low
	STA z:zscreen_xcoord
	CLC
	ADC #$04
	STA z:ztsa_xcoord_low
	LDA z:zscreen_xcoord_high
	ADC #$00
	STA z:ztsa_xcoord_high
	LDA z:zscreen_ycoord_low
	STA z:zscreen_ycoord
	STA z:ztsa_ycoord_low
	LDA z:zscreen_ycoord_high
	STA z:ztsa_ycoord_high
	LDA #$1E
	STA z:z07

@loop:
	JSR _coord_to_ppu_address
	JSR _coord_to_mapset_pointer
	JSR _scrolling_vertical
	LDA z:ztsa_ycoord_low
	CLC
	ADC #$08
	STA z:ztsa_ycoord_low
	CMP #$EF
	BCC @not_oob
	LDA #$00
	STA z:ztsa_ycoord_low
	INC z:ztsa_ycoord_high

@not_oob:
	JSR _draw_screen
	DEC z:z07
	BNE @loop
	LDA z:zdoor_ycoord
	BEQ @no_door
	JSR _draw_door

@no_door:
	RTS

_draw_door:
	LDA #$60
	STA z:z07
	LDA #$04
	STA z:z06

@loop:
	LDA #$FF
	STA z:zspecific_16x16_tsa_index
	LDA z:z07
	STA z:ztsa_ycoord_low
	CLC
	ADC #$10
	STA z:z07
	LDA #$00
	STA z:ztsa_xcoord_low
	JSR _coord_to_ppu_address
	JSR _draw_specific_16x16_tsa
	DEC z:z06
	BNE @loop
	RTS
