game_progress_on_stage_index_ram_table:
	.BYTE 0 ;blizzardman
	.BYTE 1 ;windman
	.BYTE 3 ;plantman
	.BYTE 2 ;flameman
	.BYTE 1 ;yamatoman
	.BYTE 0 ;tomahawkman
	.BYTE 3 ;knightman
	.BYTE 2 ;centaurman

game_progress_on_stage_flags_table:
	.BYTE 1 << 0 ;blizzardman
	.BYTE 1 << 0 ;windman
	.BYTE 1 << 0 ;plantman
	.BYTE 1 << 0 ;flameman
	.BYTE 1 << 1 ;yamatoman
	.BYTE 1 << 1 ;tomahawkman
	.BYTE 1 << 1 ;knightman
	.BYTE 1 << 1 ;centaurman
