scrolling_vertical_attributes_anded_table:
	.BYTE %11110000, %00001111

scrolling_horizontal_attributes_anded_table:
	.BYTE %11001100, %00110011

stage_mapset_bank_table:
	.BYTE <.BANK (blizzardman_mapset) ;blizzardman
	.BYTE <.BANK (windman_mapset)     ;windman
	.BYTE <.BANK (plantman_mapset)    ;plantman
	.BYTE <.BANK (flameman_mapset)    ;flameman
	.BYTE <.BANK (yamatoman_mapset)   ;yamatoman
	.BYTE <.BANK (tomahawkman_mapset) ;tomahawkman
	.BYTE <.BANK (knightman_mapset)   ;knightman
	.BYTE <.BANK (centaurman_mapset)  ;centaurman
	.BYTE <.BANK (x1_mapset)          ;x1
	.BYTE <.BANK (x2_mapset)          ;x2
	.BYTE <.BANK (x3_mapset)          ;x3
	.BYTE <.BANK (x4_mapset)          ;x4
	.BYTE <.BANK (wily1_mapset)       ;wily1
	.BYTE <.BANK (wily2_mapset)       ;wily2
	.BYTE <.BANK (wily3_mapset)       ;wily3
	.BYTE <.BANK (wily4_mapset)       ;wily4

stage_mapset_lo_pointers:
	.LOBYTES blizzardman_mapset ;blizzardman
	.LOBYTES windman_mapset     ;windman
	.LOBYTES plantman_mapset    ;plantman
	.LOBYTES flameman_mapset    ;flameman
	.LOBYTES yamatoman_mapset   ;yamatoman
	.LOBYTES tomahawkman_mapset ;tomahawkman
	.LOBYTES knightman_mapset   ;knightman
	.LOBYTES centaurman_mapset  ;centaurman
	.LOBYTES x1_mapset          ;x1
	.LOBYTES x2_mapset          ;x2
	.LOBYTES x3_mapset          ;x3
	.LOBYTES x4_mapset          ;x4
	.LOBYTES wily1_mapset       ;wily1
	.LOBYTES wily2_mapset       ;wily2
	.LOBYTES wily3_mapset       ;wily3
	.LOBYTES wily4_mapset       ;wily4

stage_mapset_hi_pointers:
	.HIBYTES blizzardman_mapset ;blizzardman
	.HIBYTES windman_mapset     ;windman
	.HIBYTES plantman_mapset    ;plantman
	.HIBYTES flameman_mapset    ;flameman
	.HIBYTES yamatoman_mapset   ;yamatoman
	.HIBYTES tomahawkman_mapset ;tomahawkman
	.HIBYTES knightman_mapset   ;knightman
	.HIBYTES centaurman_mapset  ;centaurman
	.HIBYTES x1_mapset          ;x1
	.HIBYTES x2_mapset          ;x2
	.HIBYTES x3_mapset          ;x3
	.HIBYTES x4_mapset          ;x4
	.HIBYTES wily1_mapset       ;wily1
	.HIBYTES wily2_mapset       ;wily2
	.HIBYTES wily3_mapset       ;wily3
	.HIBYTES wily4_mapset       ;wily4

stage_tsa_bank_table:
	.BYTE <.BANK (blizzardman_tsa) ;blizzardman
	.BYTE <.BANK (windman_tsa)     ;windman
	.BYTE <.BANK (plantman_tsa)    ;plantman
	.BYTE <.BANK (flameman_tsa)    ;flameman
	.BYTE <.BANK (yamatoman_tsa)   ;yamatoman
	.BYTE <.BANK (tomahawkman_tsa) ;tomahawkman
	.BYTE <.BANK (knightman_tsa)   ;knightman
	.BYTE <.BANK (centaurman_tsa)  ;centaurman
	.BYTE <.BANK (x1_tsa)          ;x1
	.BYTE <.BANK (x2_tsa)          ;x2
	.BYTE <.BANK (x3_tsa)          ;x3
	.BYTE <.BANK (x4_tsa)          ;x4
	.BYTE <.BANK (wily1_tsa)       ;wily1
	.BYTE <.BANK (wily2_tsa)       ;wily2
	.BYTE <.BANK (wily3_tsa)       ;wily3
	.BYTE <.BANK (wily4_tsa)       ;wily4

stage_16x16_tsa_hi_pointers:
	.HIBYTES blizzardman_16x16_tsa ;blizzardman
	.HIBYTES windman_16x16_tsa     ;windman
	.HIBYTES plantman_16x16_tsa    ;plantman
	.HIBYTES flameman_16x16_tsa    ;flameman
	.HIBYTES yamatoman_16x16_tsa   ;yamatoman
	.HIBYTES tomahawkman_16x16_tsa ;tomahawkman
	.HIBYTES knightman_16x16_tsa   ;knightman
	.HIBYTES centaurman_16x16_tsa  ;centaurman
	.HIBYTES x1_16x16_tsa          ;x1
	.HIBYTES x2_16x16_tsa          ;x2
	.HIBYTES x3_16x16_tsa          ;x3
	.HIBYTES x4_16x16_tsa          ;x4
	.HIBYTES wily1_16x16_tsa       ;wily1
	.HIBYTES wily2_16x16_tsa       ;wily2
	.HIBYTES wily3_16x16_tsa       ;wily3
	.HIBYTES wily4_16x16_tsa       ;wily4

stage_32x32_tsa_hi_pointers:
	.HIBYTES blizzardman_32x32_tsa ;blizzardman
	.HIBYTES windman_32x32_tsa     ;windman
	.HIBYTES plantman_32x32_tsa    ;plantman
	.HIBYTES flameman_32x32_tsa    ;flameman
	.HIBYTES yamatoman_32x32_tsa   ;yamatoman
	.HIBYTES tomahawkman_32x32_tsa ;tomahawkman
	.HIBYTES knightman_32x32_tsa   ;knightman
	.HIBYTES centaurman_32x32_tsa  ;centaurman
	.HIBYTES x1_32x32_tsa          ;x1
	.HIBYTES x2_32x32_tsa          ;x2
	.HIBYTES x3_32x32_tsa          ;x3
	.HIBYTES x4_32x32_tsa          ;x4
	.HIBYTES wily1_32x32_tsa       ;wily1
	.HIBYTES wily2_32x32_tsa       ;wily2
	.HIBYTES wily3_32x32_tsa       ;wily3
	.HIBYTES wily4_32x32_tsa       ;wily4

stage_start_gfx_queue_table:
	.BYTE $82 ;blizzardman
	.BYTE $83 ;windman
	.BYTE $90 ;plantman
	.BYTE $86 ;flameman
	.BYTE $97 ;yamatoman
	.BYTE $94 ;tomahawkman
	.BYTE $9E ;knightman
	.BYTE $AA ;centaurman
	.BYTE $9D ;x1
	.BYTE $A4 ;x2
	.BYTE $B1 ;x3
	.BYTE $C3 ;x4
	.BYTE $89 ;wily1
	.BYTE $A2 ;wily2
	.BYTE $A2 ;wily3
	.BYTE $BA ;wily4

stage_palette_index_table:
	.BYTE $15 ;blizzardman
	.BYTE $17 ;windman
	.BYTE $32 ;plantman
	.BYTE $1E ;flameman
	.BYTE $57 ;yamatoman
	.BYTE $50 ;tomahawkman
	.BYTE $74 ;knightman
	.BYTE $A6 ;centaurman
	.BYTE $68 ;x1
	.BYTE $88 ;x2
	.BYTE $AB ;x3
	.BYTE $C8 ;x4
	.BYTE $7C ;wily1
	.BYTE $89 ;wily2
	.BYTE $96 ;wily3
	.BYTE $18 ;wily4

stage_track_queue_table:
	.BYTE track_blizzardman ;blizzardman
	.BYTE track_windman     ;windman
	.BYTE track_plantman    ;plantman
	.BYTE track_flameman    ;flameman
	.BYTE track_yamatoman   ;yamatoman
	.BYTE track_tomahawkman ;tomahawkman
	.BYTE track_knightman   ;knightman
	.BYTE track_centaurman  ;centaurman
	.BYTE track_x           ;x1
	.BYTE track_x           ;x2
	.BYTE track_x           ;x3
	.BYTE track_x           ;x4
	.BYTE track_wily        ;wily1
	.BYTE track_wily        ;wily2
	.BYTE track_wily        ;wily3
	.BYTE track_wily        ;wily4

destroy_block_anded_table:
	.BYTE 1 << 0
	.BYTE 1 << 1
	.BYTE 1 << 2
	.BYTE 1 << 3
	.BYTE 1 << 4
	.BYTE 1 << 5
	.BYTE 1 << 6
	.BYTE 1 << 7
