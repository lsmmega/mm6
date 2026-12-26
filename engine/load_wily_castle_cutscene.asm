_asm_load_wily_castle_cutscene:
	track_queue track_wily_castle
	JSR _init_screen
	callasm asm_load_enemies
	callasma asm_screen_set, $41
	gfx_queue $C7
	gfx_queue $6D
	LDA #$DA
	STA arefighting_xcoord
	JSR _load_palette
	LDA #<($2000 | load_wily_castle_cutscene_oam_table_1)
	STA z:z0C
	LDA #>($2000 | load_wily_castle_cutscene_oam_table_1)
	STA z:z0D
	JSR _draw_opening_oam
	JSR _draw_sprites
	LDA #<($2000 | load_wily_castle_cutscene_oam_table_2)
	STA z:z0C
	LDA #>($2000 | load_wily_castle_cutscene_oam_table_2)
	STA z:z0D
	LDA #$20
	STA z:z04
	LDA #$67
	STA z:z05
	LDA #$94
	STA airq_ycoord_speed_fraction_2
	JMP $2000 | _asm_load_castle_cutscene_common

load_wily_castle_cutscene_oam_table_1:
	.BYTE $70, $3F, $AC
	.BYTE $98, $5F, $AD
	.BYTE $68, $77, $AB
	.BYTE $98, $7F, $AE
	.BYTE $D8, $C7, $AF
	.BYTE $00 ;end

load_wily_castle_cutscene_oam_table_2:
	.BYTE $DC, $9B, $AA
	.BYTE $AC, $83, $A6
	.BYTE $7C, $8B, $A6
	.BYTE $44, $B4, $A6
	.BYTE $24, $6B, $A6
	.BYTE $00 ;end
