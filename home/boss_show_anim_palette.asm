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
