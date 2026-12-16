_ready:
	LDA z:zcurrent_stage
	CMP #stage_centaurman
	BNE @not_centaur
	LDA #$00
	STA adestroy_block_flags + $18

@not_centaur:
@loop:
	LDA agfx_queue_index
	CMP agfx_queue_index + 1
	BEQ @done
	JSR _thread_wait
	JMP @loop

@done:
	gfx_queue $00
	gfx_queue $01
	LDA aboss_exist_flag
	STA z:zdoor_ycoord
	LDA z:zcurrent_stage
	CMP #stage_wily3
	BNE @not_wily_3
	LDA #$00
	STA aboss_exist_flag
	STA z:zdoor_ycoord

@not_wily_3:
	LDY z:zcurrent_stage
	JSR _set_game_progress_palette
	BCC @not_upper
	LDA #$01
	STA apalette_bank_select

@not_upper:
	LDA acheckpoint_gfx_queue
	STA alast_scrolling_gfx_queue
	JSR _init_screen
	LDA z:zcurrent_stage
	JSR _init_stage
	callasmyx asm_object_set, objects_ready, $00
	LDA #$80
	STA z:zmegaman_xcoord_low
	STA aobject_xcoord_low
	LDA acheckpoint_palette_index
	BEQ @default
	JSR _load_palette

@default:
	LDA #$09
	STA z:zcurrent_megaman_palette_index
	JSR _load_palette
	LDA #$00
	STA acurrent_weapon
	STA aboss_exist_flag
	STA aweapon_menu_cursor
	STA aweapon_menu_cursor + 1
	STA anametable_temp
	STA aweapon_menu_cursor + 2
	LDA #$5A
	STA acharge_max_timer
	RTS
