got_beat_plate_screen_table:
	.BYTE $FF ;blizzardman
	.BYTE $FF ;windman
	.BYTE $FF ;plantman
	.BYTE $FF ;flameman
	.BYTE $1D ;yamatoman
	.BYTE $1F ;tomahawkman
	.BYTE $1A ;knightman
	.BYTE $17 ;centaurman

_stage_select_set_got_beat_plate:
	LDA password_got_beat_plate_flags_table, Y
	STA z:z00
	BNE _anded_game_progress_common

_compare_got_beat_plate_screen:
	LDA password_got_beat_plate_flags_table, Y
	STA z:z00
	LDA z:zscreen_xcoord_high
	CMP got_beat_plate_screen_table, Y
	BEQ _anded_game_progress_common

_anded_game_progress:
	LDA password_on_stage_flags_table, Y
	STA z:z00

_anded_game_progress_common:
	TXA
	PHA
	CPY #$08
	BCS @not_clear
	LDA password_on_stage_index_ram_table, Y
	TAX
	LDA agame_progress, X
	AND z:z00
	BEQ @not_clear
	PLA
	TAX
	SEC
	RTS

@not_clear:
	PLA
	TAX
	CLC
	RTS
