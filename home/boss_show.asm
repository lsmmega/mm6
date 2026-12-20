_callasm_boss_show_anim_palette_1:
	LDA #$3A
	JSR _load_palette
	thread_timer 3
	LDA #$3B
	JSR _load_palette
	thread_timer 3
	LDA #$5F
	JSR _load_palette
	thread_timer 3
	JMP _callasm_boss_show_anim_palette_1

_callasm_boss_show_anim_palette_2:
	LDA #$60
	JSR _load_palette
	thread_timer 5
	LDA #$61
	JSR _load_palette
	thread_timer 5
	LDA #$62
	JSR _load_palette
	thread_timer 5
	LDA #$63
	JSR _load_palette
	thread_timer 5
	JMP _callasm_boss_show_anim_palette_2

boss_show_frameset_1_table:
	.BYTE $00 ;blizzardman
	.BYTE $1B ;windman
	.BYTE $36 ;plantman
	.BYTE $24 ;flameman
	.BYTE $12 ;yamatoman
	.BYTE $2E ;tomahawkman
	.BYTE $09 ;knightman
	.BYTE $3E ;centaurman

boss_show_frameset_2_table:
	.BYTE $07 ;blizzardman
	.BYTE $23 ;windman
	.BYTE $3A ;plantman
	.BYTE $29 ;flameman
	.BYTE $1A ;yamatoman
	.BYTE $33 ;tomahawkman
	.BYTE $11 ;knightman
	.BYTE $41 ;centaurman

boss_show_gfx_queue_table:
	.BYTE $36 ;blizzardman
	.BYTE $3F ;windman
	.BYTE $45 ;plantman
	.BYTE $43 ;flameman
	.BYTE $3E ;yamatoman
	.BYTE $44 ;tomahawkman
	.BYTE $39 ;knightman
	.BYTE $46 ;centaurman

boss_show_palette_index_table:
	.BYTE $64 ;blizzardman
	.BYTE $73 ;windman
	.BYTE $86 ;plantman
	.BYTE $84 ;flameman
	.BYTE $6E ;yamatoman
	.BYTE $85 ;tomahawkman
	.BYTE $65 ;knightman
	.BYTE $83 ;centaurman
