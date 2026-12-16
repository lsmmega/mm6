_callasm_boot:
	LDA #$02
	STA aopening_subtitle_timer
	LDA #$C3
	STA z:zrandom_1
	LDA #$01
	STA z:zrandom_2
	LDA #$4B
	JSR _load_palette
	JSR _all_fade_in
	JSR _init_screen
	LDA #$00
	JSR _load_palette
	callasma asm_screen_set, $1F
	gfx_queue $81
	JSR _all_fade_out
	thread_timer 120
	JSR _capcom_logo
	JSR _return

@intro_loop:
	callasm asm_opening
	LDY #$02
	JSR _clean_thread_flag
	JSR _title
	LDA #$00
	STA aobject_id
	STA aobject_id + $01
	STA aobject_id + $02
	JSR _draw_sprites
	LDA #$01
	STA aobject_id + $01
	JSR _all_fade_out
	LDA #$01
	STA aobject_id + $02
	track_queue track_title
	JSR _waiting_demo_play
	LDA z:zbankswitch_index
	BNE @intro_loop
	LDA airq_ycoord_speed_fraction_1
	BEQ @stage_select
	JSR _all_fade_in
	JSR $F2C2 ;password

@stage_select:
	callasm asm_load_enemies
	JSR _all_fade_in
	JSR _draw_sprites
	LDX #$09
	LDA #$80

@energy_loop:
	STA aweapon_energy, X
	DEX
	BPL @energy_loop
	LDA #$00
	STA ae_tank
	LDA #$02
	STA z:z1up

@go_to_stage_select:
	LDY #$02
	JSR _clean_thread_flag
	JSR $F05E ;stage_select

@go_to_stage:
	JSR _init_stage_ram

@go_to_stage_without_init:
	JSR _ready
	JSR _all_fade_out

@mainloop:
	callasm asm_move_screen
	JSR _run_objects_ai
	JSR _sprites
	callasm asm_gfx_queue_on_screen
	JSR _thread_wait
	LDA z:zgame_status
	BEQ @mainloop
	track_queue init_audio
	JSR _all_fade_in
	LDY #$00
	STY z:zirq_flag
	STY z:zadditional_nametable
	STY apalette_bank_select
	STY ascreen_ycoord_offset
	STY ascreen_xcoord_offset
	STY z:zscreen_xcoord_high
	LDY #$02
	JSR _clean_thread_flag
	LDA z:zgame_status
	CMP #$03
	BNE @not_game_over
	JSR _jmp_check_game_over_password
	LDA #$02
	STA z:z1up
	LDA z:zbankswitch_index
	BEQ @go_to_stage_select
	BNE @go_to_stage

@not_game_over:
	CMP #$01
	BNE @not_stage_clear
	LDA z:zcurrent_stage
	INC z:zcurrent_stage
	BIT bittest3
	BNE @jmp_stage_select
	DEC z:zcurrent_stage
	JSR _jmp_get_weapon
	JSR _jmp_check_game_over_password
	LDA z:zbankswitch_index
	BEQ @jmp_stage_select
	JMP @go_to_stage

@jmp_stage_select:
	JMP @go_to_stage_select

@not_stage_clear:
	CMP #$02
	BNE @not_megaman_death
	JMP @go_to_stage_without_init

@not_megaman_death:
	JSR $F6CF ;wily_castle_cutscene
	JMP @go_to_stage
