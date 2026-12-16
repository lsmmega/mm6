_init_specific_order:
	LDA #$00
	LDX #$1F

@loop:
	STA aget_item_flags, X
	STA adestroy_block_flags, X
	DEX
	BPL @loop
	RTS

_init_stage_ram:
	LDA #$00
	STA aboss_exist_flag
	STA z:zdoor_ycoord
	STA acheckpoint_palette_index
	STA acheckpoint_screen
	STA apalette_bank_select
	STA acheckpoint_gfx_queue
	STA alast_screen_palette_index
	JSR _init_specific_order
	callasm asm_load_progress
	RTS
