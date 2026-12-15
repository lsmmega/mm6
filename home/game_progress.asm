_set_game_progress_palette:
	LDA game_progress_on_stage_flags_table, Y
	STA z:z00
	TXA
	PHA
	CPY #$08
	BCS @not_upper
	LDA game_progress_on_stage_index_ram_table, Y
	TAX
	LDA agame_progress, X
	AND z:z00
	BEQ @not_upper
	PLA
	TAX
	SEC
	RTS

@not_upper:
	PLA
	TAX
	CLC
	RTS
