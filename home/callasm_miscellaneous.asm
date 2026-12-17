_return:
	RTS

_load_password_common:
	callasm asm_load_enemies
	callasm asm_load_password_palettes
	RTS

_jmp_check_game_over_password:
	JSR _load_password_common
	JSR _show_password
	JSR _draw_sprites
	callasm asm_check_game_over_password
	RTS
