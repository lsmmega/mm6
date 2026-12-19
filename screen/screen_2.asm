screen_set_43:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2000
	.BYTE $EC, $ED, $D8, $D9, $D9, $DA, $EC, $ED ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $EC, $ED, $D8, $D9, $D9, $DA, $EC, $ED ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $10
	.BYTE $EC, $ED, $D8, $D9, $D9, $DA, $EC, $ED
	.BYTE $FC, $FD, $DB, $DC, $DC, $DD, $FC, $FD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $FC, $FD, $DB, $DC, $DC, $DD, $FC, $FD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE $FC, $FD, $DB, $DC, $DC, $DD, $FC, $FD
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $E8, $E9, $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $F8, $F9, $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $EA, $EB, $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE $FA, $FB, $EE, $EF, $D8, $D9, $D9, $DA
	.BYTE $EE, $EF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $EE, $EF, $D8, $D9, $D9, $DA, $EE, $EF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $10
	.BYTE $EE, $EF, $D8, $D9, $D9, $DA, $EE, $EF
	.BYTE $FE, $FF, $DB, $DC, $DC, $DD, $FE, $FF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $FE, $FF, $DB, $DC, $DC, $DD, $FE, $FF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $FE, $FF, $DB, $DC, $DC, $DD, $FE, $FF ;tileset hex

	screen_set increase_hex_value_by_1, write_ppu_address_direct, $04, $2158
	.BYTE $C4 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $C8 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $CC ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $39 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $3D ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $1D
	.BYTE $41, $42 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1D
	.BYTE $43 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1B
	.BYTE $47 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1A
	.BYTE $4D ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $19
	.BYTE $53 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $08, $22C0
	.BYTE $EC, $ED, $D8, $D9, $D9, $DA, $EC, $ED ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $EC, $ED, $D8, $D9, $D9, $DA, $EC, $ED ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $10
	.BYTE $EC, $ED, $D8, $D9, $D9, $DA, $EC, $ED
	.BYTE $FC, $FD, $DB, $DC, $DC, $DD, $FC, $FD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $FC, $FD, $DB, $DC, $DC, $DD, $FC, $FD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE $FC, $FD, $DB, $DC, $DC, $DD, $FC, $FD
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $E8, $E9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $E8, $E9, $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $F8, $F9 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F0 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $F8, $F9, $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $EA, $EB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $E4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $EA, $EB, $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $FA, $FB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $F4 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE $FA, $FB, $EE, $EF, $D8, $D9, $D9, $DA
	.BYTE $EE, $EF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $EE, $EF, $D8, $D9, $D9, $DA, $EE, $EF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DE ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $10
	.BYTE $EE, $EF, $D8, $D9, $D9, $DA, $EE, $EF
	.BYTE $FE, $FF, $DB, $DC, $DC, $DD, $FE, $FF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE $FE, $FF, $DB, $DC, $DC, $DD, $FE, $FF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $DF ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $18
	.BYTE $FE, $FF, $DB, $DC, $DC, $DD, $FE, $FF ;tileset hex
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_3
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_3
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_3
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_3 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_3 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_3 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $06
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $06
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE topleft_palette_2 | topright_palette_3 | bottomleft_palette_2 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_3 | bottomleft_palette_2 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_3 | bottomleft_palette_2 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_44:
screen_set_45:
	screen_set increase_hex_value_by_1, write_ppu_address_direct, $04, $218E
	.BYTE $48 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $58 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $68 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $78 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $02, $23DB
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_46:
	screen_set write_hex_direct, write_ppu_address_direct, $02, $230F
	.BYTE $E8, $E9 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $1E
	.BYTE $F8, $F9 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $02, $23F3
	.BYTE topleft_palette_3 | topright_palette_0 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_0 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE 0 ;end

screen_set_47:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $2158
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $1A
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $B9 ;tileset hex
	.BYTE 0 ;end

screen_set_48:
	screen_set write_hex_direct, write_ppu_address_direct, $03, $2112
	.BYTE $80, $81, $82 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $1C
	.BYTE $83 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $1A
	.BYTE $88 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $19
	.BYTE $8F ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $19
	.BYTE $96 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $01
	.BYTE $9A, $9B ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $15
	.BYTE $C1, $C2, $00, $00, $9C, $9D ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $9E, $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $12
	.BYTE $C3, $00, $00 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $C4 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $A0 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $09, $11
	.BYTE $CA ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $A6 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $11
	.BYTE $D3 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $01
	.BYTE $AC ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $10
	.BYTE $DB ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $01
	.BYTE $B2 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $10
	.BYTE $E5 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $01
	.BYTE $EA ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $B7 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $11
	.BYTE $EE ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $BC ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $02, $23D4
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_0 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_3 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $04
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_2 | bottomleft_palette_3 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_1 | bottomleft_palette_2 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE 0 ;end

.INCLUDE "constants/charmap/common.asm"

screen_set_49:
	screen_set write_hex_direct, write_ppu_address_direct, $13, $22C6
	.BYTE "MEGAMAN: WE'LL STOP"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $2D
	.BYTE "YOU!"
	.BYTE 0 ;end

screen_set_4a:
	screen_set write_hex_direct, write_ppu_address_direct, $10, $230B
	.BYTE "FOLLOW ME, RUSH!"
	.BYTE 0 ;end

screen_set_4b:
	screen_set copy_hex_value, write_ppu_address_direct, $18, $2084
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $18, $08
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $16, $08
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $16, $0A
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $12, $0A
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $12, $0E
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, write_ppu_address_direct, $18, $22C4
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $18, $08
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $08
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $2F ;tileset hex
	.BYTE 0 ;end

screen_set_4c:
	screen_set write_hex_direct, write_ppu_address_direct, $13, $2084
	.BYTE "BUT NOW I NO LONGER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $2D
	.BYTE "NEED DR.WILY'S HELP."

	screen_set write_hex_direct, write_ppu_address_direct, $17, $22C4
	.BYTE "COME AND FACE MY POWER,"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $29
	.BYTE "MEGAMAN!!"
	.BYTE 0 ;end

screen_set_4d:
screen_set_4e:
screen_set_4f:
screen_set_50:
	screen_set write_hex_direct, write_ppu_address_direct, $13, $21C5
	.BYTE "IN THE YEAR 20XX AD"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $30 ;tileset hex
	.BYTE 0 ;end

screen_set_51:
	screen_set write_hex_direct, write_ppu_address_direct, $14, $2286
	.BYTE "THE 1ST ANNUAL ROBOT"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $13, $2C
	.BYTE "TOURNAMENT WAS HELD"
	.BYTE 0 ;end

screen_set_52:
	screen_set write_hex_direct, write_ppu_address_direct, $15, $2286
	.BYTE "WITH 8 OF THE WORLD'S"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $15, $2B
	.BYTE "MOST POWERFUL ROBOTS."

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $2B
	.BYTE "BUT"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $30 ;tileset hex
	.BYTE 0 ;end

screen_set_53:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $06
	.BYTE $87, $88, $2F, $2F, $89, $8A ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $8B ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $2F, $2F, $91, $92 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $93 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $98 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0B
	.BYTE $9C ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $A7 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $B0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $B9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_54:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $C0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $C5 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $CB ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $D2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $D8 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0B
	.BYTE $E0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0B
	.BYTE $EB ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $F6 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_55:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $80 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $81 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $87 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $8D, $8E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $90 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $94 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $9C ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $A5 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE $2F, $AB, $AC ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $AD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_56:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $C0, $C1 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $C6 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $CA ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $D2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $DA ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $E2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0A
	.BYTE $EB ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $F5, $F6, $F7, $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $F8 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_57:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE $80, $81, $82 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $83 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $8B ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7D ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $90 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0C
	.BYTE $94 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0D
	.BYTE $A0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0C
	.BYTE $AD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $BA ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE $2F, $7E, $7F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_58:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $C0, $C1 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $C8 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0C
	.BYTE $D1 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0C
	.BYTE $DD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $E9, $EA, $EB, $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $EC ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_59:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $80 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $85 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $8A ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $01
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $90 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $97 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0B
	.BYTE $A0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE $AB, $AC, $AD, $2F, $AE, $AF, $B0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_5a:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $20C6
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE $C0, $C1, $00 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $C2, $C3 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $C4 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0B
	.BYTE $CC ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0C
	.BYTE $D7 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0E
	.BYTE $E3 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0E
	.BYTE $F1 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C9
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_5b:
	screen_set increase_hex_value_by_1, write_ppu_address_direct, $05, $2148
	.BYTE $80 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1A
	.BYTE $85 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1A
	.BYTE $8B ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $05
	.BYTE $BA ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $10
	.BYTE $91 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $05
	.BYTE $BF ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $10
	.BYTE $97, $98, $99, $00, $9A, $9B, $9C ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $04
	.BYTE $C4 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $10
	.BYTE $9D ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $04
	.BYTE $C9 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $0D
	.BYTE $A4, $A5, $00 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $A6 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $05, $02
	.BYTE $D1, $D2, $00, $D3, $00 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $D4 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $0E
	.BYTE $AA ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $02
	.BYTE $D9 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $0D
	.BYTE $B0 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $01
	.BYTE $B5, $00, $00 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $E3 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $0E
	.BYTE $B6, $B7 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $B8, $B9 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $06
	.BYTE $EC, $ED, $EE ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $03, $23D1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $05
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_2
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_1 | topright_palette_0 | bottomleft_palette_2 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_3 | bottomleft_palette_0 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_3 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_0 | bottomleft_palette_2 | bottomright_palette_0
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_0 | bottomleft_palette_3 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_5c:
	screen_set write_hex_direct, write_ppu_address_direct, $18, $2084
	.BYTE "MR.X, THE SPONSOR OF THE"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $18, $28
	.BYTE "TOURNAMENT, TOOK CONTROL"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $17, $28
	.BYTE "OF THE ROBOTS AND BEGAN"

	screen_set write_hex_direct, write_ppu_address_direct, $17, $22C4
	.BYTE "TO TAKE OVER THE WORLD."

	screen_set write_hex_direct, increase_ppu_address_by_hex, $15, $29
	.BYTE "MEGAMAN: MR.X!! WHY!?"
	.BYTE 0 ;end

screen_set_5d:
	screen_set increase_hex_value_by_1, write_ppu_address_direct, $06, $214D
	.BYTE $80 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1A
	.BYTE $86 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1A
	.BYTE $8C ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $1A
	.BYTE $92 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1B
	.BYTE $98 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $1C
	.BYTE $9C ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $1A
	.BYTE $A0 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $17
	.BYTE $A8 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0C, $15
	.BYTE $B2 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $14
	.BYTE $BE, $BF ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $08
	.BYTE $C0, $C1 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $02, $23D3
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $06
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_0

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $05
	.BYTE topleft_palette_0 | topright_palette_3 | bottomleft_palette_0 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3
	.BYTE topleft_palette_3 | topright_palette_0 | bottomleft_palette_3 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_5e:
	screen_set write_hex_direct, write_ppu_address_direct, $17, $2084
	.BYTE "MR.X: IT'S TIME TO TELL"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $15, $29
	.BYTE "YOU THE TRUTH. I HAVE"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $11, $2B
	.BYTE "BEEN MANIPULATING"

	screen_set write_hex_direct, write_ppu_address_direct, $17, $22C4
	.BYTE "THAT FOOL, DR.WILY FROM"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $29
	.BYTE "THE BEGINNING."
	.BYTE 0 ;end

.INCLUDE "constants/charmap/get_weapons.asm"

screen_set_5f:
screen_set_60:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $3B
	.BYTE "B.ATTACK"
	.BYTE 0 ;end

screen_set_61:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "W.STORM"
	.BYTE 0 ;end

screen_set_62:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "PLANT.B"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $3B
	.BYTE "AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $3B
	.BYTE "RUSH JET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3A
	.BYTE "ADAPTOR"
	.BYTE 0 ;end

screen_set_63:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "F.BLAST"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $3B
	.BYTE "AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0A, $3B
	.BYTE "RUSH POWER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $38
	.BYTE "ADAPTOR"
	.BYTE 0 ;end

screen_set_64:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "Y.SPEAR"
	.BYTE 0 ;end

screen_set_65:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $3B
	.BYTE "SILVER.T"
	.BYTE 0 ;end

screen_set_66:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $3B
	.BYTE "KNIGHT.C"
	.BYTE 0 ;end

screen_set_67:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "C.FLRSH"
	.BYTE 0 ;end

screen_set_68:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "Y.SPEAR"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $3B
	.BYTE "AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $39
	.BYTE "BEAT E-PARTS"
	.BYTE 0 ;end

screen_set_69:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $3B
	.BYTE "SILVER.T"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $3A
	.BYTE "AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $39
	.BYTE "BEAT B-PARTS"
	.BYTE 0 ;end

screen_set_6a:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $3B
	.BYTE "KNIGHT.C"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $3A
	.BYTE "AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $39
	.BYTE "BEAT A-PARTS"
	.BYTE 0 ;end

screen_set_6b:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2185
	.BYTE "YOU GET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $3B
	.BYTE "C.FLRSH"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $3B
	.BYTE "AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $39
	.BYTE "BEAT T-PARTS"
	.BYTE 0 ;end

.INCLUDE "constants/charmap/mr.x.asm"

screen_set_6c:
	screen_set write_hex_direct, write_ppu_address_direct, $13, $2086
	.BYTE "MY SCHEME FOR WORLD"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $2D
	.BYTE "DOMINATION HAS"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $32
	.BYTE "FAILD!"
	.BYTE 0 ;end

screen_set_6d:
	screen_set write_hex_direct, write_ppu_address_direct, $10, $2086
	.BYTE "BUT I STILL HAVE"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0F, $30
	.BYTE "ENOUGH POWER TO"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $31
	.BYTE "DESTROY YOU!"
	.BYTE 0 ;end

screen_set_6e:
	screen_set write_hex_direct, write_ppu_address_direct, $14, $2086
	.BYTE "LET THE FINAL BATTLE"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $2C
	.BYTE "BEGIN!"
	.BYTE 0 ;end

screen_set_6f:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $2086
	.BYTE $AF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $AF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $AF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $AF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $AF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $AF ;tileset hex
	.BYTE 0 ;end

.INCLUDE "constants/charmap/common.asm"

screen_set_70:
	screen_set write_hex_direct, write_ppu_address_direct, $05, $21CD
	.BYTE "STAFF"
	.BYTE 0 ;end

.INCLUDE "constants/charmap/bosses.asm"

screen_set_71:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-41"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $39
	.BYTE "BLIZZARD-"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1B
	.BYTE "MAN"
	.BYTE 0 ;end

screen_set_72:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $38
	.BYTE "HIROFUMI"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $05, $19
	.BYTE "OGAWA"
	.BYTE 0 ;end

screen_set_73:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-42"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $39
	.BYTE "CENTAUR-"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1C
	.BYTE "MAN"
	.BYTE 0 ;end

screen_set_74:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $39
	.BYTE "KAZUKI"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $19
	.BYTE "KIDOGUCHI"
	.BYTE 0 ;end

screen_set_75:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-43"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $39
	.BYTE "FLAMEMAN"
	.BYTE 0 ;end

screen_set_76:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $38
	.BYTE "NORITSUGU"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $18
	.BYTE "KUROKAWA"
	.BYTE 0 ;end

screen_set_77:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-44"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $39
	.BYTE "KNIGHTMAN"
	.BYTE 0 ;end

screen_set_78:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $39
	.BYTE "DANIEL"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $1A
	.BYTE "VALLIE"
	.BYTE 0 ;end

screen_set_79:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-45"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $39
	.BYTE "PLANTMAN"
	.BYTE 0 ;end

screen_set_7a:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $38
	.BYTE "NOBUHIRO"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $19
	.BYTE "HOSHINO"
	.BYTE 0 ;end

screen_set_7b:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-46"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $39
	.BYTE "TOMAHAWK-"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1B
	.BYTE "MAN"
	.BYTE 0 ;end

screen_set_7c:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $38
	.BYTE "YOSHINOBU"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $19
	.BYTE "SUDA"
	.BYTE 0 ;end

screen_set_7d:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-47"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $39
	.BYTE "WINDMAN"
	.BYTE 0 ;end

screen_set_7e:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $07, $38
	.BYTE "MICHAEL"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $1A
	.BYTE "LEADER"
	.BYTE 0 ;end

screen_set_7f:
	screen_set write_hex_direct, write_ppu_address_direct, $07, $2184
	.BYTE "DWNB-48"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $09, $39
	.BYTE "YAMATOMAN"
	.BYTE 0 ;end

screen_set_80:
	screen_set write_hex_direct, write_ppu_address_direct, $08, $2195
	.BYTE "DESIGNER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $38
	.BYTE "RAI"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $1E
	.BYTE "ICHIKAWA"
	.BYTE 0 ;end

.INCLUDE "constants/charmap/common.asm"

screen_set_81:
	screen_set copy_hex_value, write_ppu_address_direct, $0E, $2008
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $12
	.BYTE $2F, "SAORI", $2F, "TSUBAKI"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "TSUYOSHI", $2F, "SHINODA"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F, "TOMOAKI", $2F, "HIROSE", $2F

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F, "MIKI", $2F, "KAWASHIMA", $2F

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "SATOSHI", $2F, "SAKAMOTO"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "TOMOKO", $2F, "MIYAMOTO", $2F

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "MITSUMASA", $2F, "NAGAYA"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $12
	.BYTE $2F, "TOMOHIKO", $2F, "SATO"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE $2F, "WAKA", $2F, "MAEDA", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "KENJI", $2F, "TSUJIMOTO", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE "TAKAKO", $2F, "ASAMI"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "YASUKO", $2F, "WATANABE", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $12
	.BYTE $2F, "SEIICHI", $2F, "HONMA"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "SHIGEHARU", $2F, "KAGAWA"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE $2F, "AKIO", $2F, "OFUJI", $2F
	.BYTE 0 ;end

screen_set_82:
	screen_set copy_hex_value, write_ppu_address_direct, $10, $2008
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F, "KENICHIRO", $2F, "UEDA", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $12, $0E
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $12, $0E
	.BYTE $2F, "KATSUKI", $2F, "MUGISHIMA"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $12, $0E
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $12, $0E
	.BYTE $2F, "YUICHIRO", $2F, "HARUYAMA"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE "AYA", $2F, "HATTORI", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "SHUNJI", $2F, "TERAUCHI", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0A, $16
	.BYTE $2F, "LUC", $2F, "MIRON"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $16
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE $2F, "DAVID", $2F, "DUNN", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $0C
	.BYTE "POL", $2F, "SANTAMANS", $2F, "BACART"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE "NICOLAS", $2F, "FELS"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE "MARCO", $2F, "VARGA", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "NATHAN", $2F, "CAMPBELL", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $12
	.BYTE $2F, "PELLE", $2F, "L", $31, "VHOLM"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE "JUSON", $2F, "SOULE", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "SHIN", $2F, "KYUNG", $2F, "BONG", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $12
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $14
	.BYTE "ARON", $2F, "BUNDELS"
	.BYTE 0 ;end

screen_set_83:
	screen_set copy_hex_value, write_ppu_address_direct, $10, $2008
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE "LEE", $2F, "KONSTANTINOU"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F, "PATRICK", $2F, "NAHON", $2F, $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $10
	.BYTE $2F ;tileset hex
	.BYTE 0 ;end

screen_set_84:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $2006
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, set_current_ppu_address, $09
	.BYTE "-PLANNER-"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE "TURKEY-613"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE "-HELPER-"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $06
	.BYTE "BAMBEE"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $05
	.BYTE "MIZU."

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F, "-OBJECT", $2F, "DESIGNER-", $2F, $2F

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $09
	.BYTE "KAZUSHI", $30, "I"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE "TOSHI-CHAN"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE "INAFKING"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE "TOM-PON"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F, "-SCROLL", $2F, "DESIGNER-", $2F, $2F

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $05
	.BYTE "BANDY"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE "DAI"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex
	.BYTE 0 ;end

screen_set_85:
	screen_set copy_hex_value, write_ppu_address_direct, $06, $2006
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE "DONCHAN"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, set_current_ppu_address, $0C
	.BYTE "-PROGRAMMER-"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $09
	.BYTE "MICHAELLE"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE "SHIMITAN"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F, $2F, "-SOUND", $2F, "COMPOSER-", $2F, $2F

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE "YUKO"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, set_current_ppu_address, $09
	.BYTE "-ADVISOR-"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $08
	.BYTE "PATARIRO"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0C
	.BYTE "HYPER", $2F, "MICKEY"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $0C
	.BYTE "-SUPER", $2F, "TEST", $2F, "PLAYER-", $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE "PUKUCHI"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $11, $0C
	.BYTE $2F, "-SPECIAL", $2F, "THANKS-"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/common.asm"

	screen_set write_hex_direct, set_current_ppu_address, $0C
	.BYTE "HYPER", $2F, "BENGIE"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $2F ;tileset hex
	.BYTE 0 ;end

screen_set_86:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $2006
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE "RYO"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE "DUKE"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0A
	.BYTE "MOKUO-IWAO"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

.INCLUDE "constants/charmap/highlight.asm"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $0C
	.BYTE "AND", $2F, "CAPCOM", $2F, "ALL", $2F, "STAFF"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex
	.BYTE 0 ;end

.INCLUDE "constants/charmap/common.asm"

screen_set_87:
	screen_set copy_hex_value, write_ppu_address_direct, $14, $2006
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $0A
	.BYTE $9C ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE "BY"

	screen_set copy_hex_value, increase_ppu_address_by_hex, $09, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $E6 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $0C
	.BYTE $2F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $EE ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $14, $0C
	.BYTE $2F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $29
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE 0 ;end

screen_set_88:
	screen_set write_hex_direct, write_ppu_address_direct, $0F, $232F
	.BYTE "TO BE CONTINUED"
	.BYTE 0 ;end

.INCLUDE "constants/charmap/weapons_select.asm"

screen_set_89:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $2048
	.BYTE $12 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE "JET"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE $40, $41, $47 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE $50, $56, $57 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE $60, $61, $62 ;tileset hex
	.BYTE 0 ;end

screen_set_8a:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $204E
	.BYTE $12 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1C
	.BYTE "P0W"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE $43, $44, $45 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE $53, $54, $55 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $1D
	.BYTE $63, $64, $65 ;tileset hex
	.BYTE 0 ;end

screen_set_8b:
	screen_set write_hex_direct, write_ppu_address_direct, $02, $2156
	.BYTE $40, $41 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $1E
	.BYTE $42, $43 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $1A
	.BYTE $44 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $16
	.BYTE $4E ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0A, $15
	.BYTE $58 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $59, $62 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0C, $14
	.BYTE $63 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $15
	.BYTE $6F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $72, $75, $76, $77 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0B, $15
	.BYTE $78 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $78 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0E, $13
	.BYTE $83 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $13
	.BYTE $91 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $95 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $98 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0E, $13
	.BYTE $9C ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0E, $12
	.BYTE $AA ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $12
	.BYTE $B8 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $BD, $BD ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $BD ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $12
	.BYTE $36, $37, $38, $37, $38, $37, $38, $37
	.BYTE $38, $37, $38, $37, $38, $39 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23D5
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $06
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_2
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_2

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $05
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_0

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $05
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_0

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_2 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_8c:
	screen_set write_hex_direct, write_ppu_address_direct, $02, $2156
	.BYTE $40, $41 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $1E
	.BYTE $42, $43 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $1A
	.BYTE $C3 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $03
	.BYTE $FD, $4C, $4D ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0A, $16
	.BYTE $4E, $CA, $CB, $CC, $01, $01, $CD, $CE
	.BYTE $56, $57 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $15
	.BYTE $58, $59, $CF, $D0, $D1, $01, $01, $E5
	.BYTE $FE, $D2, $59, $62 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $14
	.BYTE $63, $64 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $D3 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $6D, $6E ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $15
	.BYTE $6F, $DB ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $71 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $72, $75, $76, $77 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0B, $15
	.BYTE $78 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $78 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0E, $13
	.BYTE $83 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $13
	.BYTE $91 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $95 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $98 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0E, $13
	.BYTE $9C ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $0E, $12
	.BYTE $AA ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $12
	.BYTE $B8 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $BD, $BD ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $BD ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $12
	.BYTE $36, $37, $38, $37, $38, $37, $38, $37
	.BYTE $38, $37, $38, $37, $38, $39 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23D5
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $06
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_2
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_0
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_2

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $05
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_0

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $05
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_0

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_2 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_8d:
	screen_set write_hex_direct, write_ppu_address_direct, $02, $2156
	.BYTE $01, $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $1E
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $1A
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $16
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $03, $10
	.BYTE $01, $40, $41 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0D, $00
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $0E
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $42, $43 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0D, $00
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $0E
	.BYTE $01 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $C5 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $FD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0B, $00
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $0E
	.BYTE $DD, $CB, $CC, $01, $01, $CD, $CE, $DE ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $0E
	.BYTE $DF, $D0, $D1, $01, $01, $E5, $FE, $E0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $01 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $0E
	.BYTE $E1 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $E4, $E6, $E7, $E8 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $01 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $0E
	.BYTE $E9 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $01 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $0E
	.BYTE $F1 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $0E
	.BYTE $F9, $FA, $01, $FB, $FC, $01, $F9, $FA ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $02, $23DB
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_1
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_1 | bottomright_palette_0

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $06
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $06
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE 0 ;end

screen_set_8e:
	screen_set write_hex_direct, write_ppu_address_direct, $04, $201C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $18
	.BYTE $95, $96, $80, $81, $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $18
	.BYTE $97, $98, $82, $83, $1C, $1D, $1C, $02 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $18
	.BYTE $99 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $18
	.BYTE $9D ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $04
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $18
	.BYTE $95, $96, $84, $85, $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $18
	.BYTE $97, $98, $86, $87, $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $1C
	.BYTE $1C, $1D, $1C, $02 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $06
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $06
	.BYTE topleft_palette_0 | topright_palette_1 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_3 | bottomright_palette_3

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $07
	.BYTE topleft_palette_3 | topright_palette_3 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_8f:
	screen_set write_hex_direct, write_ppu_address_direct, $01, $2111
	.BYTE $3C ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $01 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $1B
	.BYTE $05 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $1B
	.BYTE $0A ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $05, $1B
	.BYTE $0F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $1E
	.BYTE $14, $15 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $14
	.BYTE $3E ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $01
	.BYTE $16 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $11
	.BYTE $44 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE $1C, $1D, $1E, $3D, $1F, $20, $21 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $11
	.BYTE $4C ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $22 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $08, $11
	.BYTE $54 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $29 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $12
	.BYTE $5C ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $02
	.BYTE $30 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $14
	.BYTE $63 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $01
	.BYTE $34 ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $07, $14
	.BYTE $6A ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $04, $01
	.BYTE $38 ;tileset hex

	screen_set copy_hex_value, write_ppu_address_direct, $14, $23C0
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_2 | bottomleft_palette_1 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_2 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $12, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE 0 ;end

screen_set_90:
	screen_set write_hex_direct, write_ppu_address_direct, $01, $2042
	.BYTE $D0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $1B, $00
	.BYTE $79 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $80 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $90 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $88 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $07
	.BYTE $97 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0B
	.BYTE $B0, $A9, $B0, $A9, $CD, $CE, $CF, $CF
	.BYTE $7E, $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $19, $00
	.BYTE $7B ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $19, $00
	.BYTE $7C ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $03
	.BYTE $D0, $7E, $7F, $9E, $9F, $7F ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $A3 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE $7F, $7F, $B3, $7F, $7F, $B3, $B7 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $7F ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE $B6, $7F, $BA, $BA, $7F, $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $06, $03
	.BYTE $D0, $7E, $7F, $A0, $A1, $A2 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $06
	.BYTE $AA ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $11
	.BYTE $7F, $7F, $B4, $B5, $7F, $B6, $B8, $B9
	.BYTE $B5, $7F, $B4, $B9, $BB, $BB, $7F, $7E
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $7D ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $B1, $B2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0F, $00
	.BYTE $7D ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $03
	.BYTE $D0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0F, $00
	.BYTE $7E ;tileset hex

	screen_set increase_hex_value_by_1, increase_ppu_address_by_hex, $06, $01
	.BYTE $D1 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $01
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $04, $03
	.BYTE $D0, $7E, $BC, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $09
	.BYTE $BD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $01
	.BYTE $D1 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $D7 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $D6, $00 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $12, $03
	.BYTE $D0, $7E, $BF, $C3, $C2, $C4, $C5, $C5
	.BYTE $C3, $C2, $C3, $C5, $C2, $C4, $7E, $7E
	.BYTE $00, $D1 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $04
	.BYTE $DB ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $D6, $00 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $03
	.BYTE $D0, $7E, $C0, $C4, $C5, $C3, $C2, $C3
	.BYTE $C5, $BD, $C0, $BF, $C5, $C3, $7E, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $DF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $08, $03
	.BYTE $D0, $7E, $C3, $C5, $C2, $C3, $BD, $C3 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $00
	.BYTE $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $E7 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $05, $03
	.BYTE $D0, $7E, $C0, $BF, $C0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $07
	.BYTE $C1, $C0, $C2, $C4, $C5, $7E, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $EF ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $03
	.BYTE $D0, $7E, $BF, $C3, $C2, $C4, $C2, $C4
	.BYTE $C3, $C2, $C2, $C4 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $10, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0D, $03
	.BYTE $D0, $7E, $C0, $C4, $C5, $C3, $C5, $C3
	.BYTE $C5, $BD, $C5, $C3, $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $05
	.BYTE $C8 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $03
	.BYTE $D0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $1B, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $BD ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $11, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, write_ppu_address_direct, $01, $23C0
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE topleft_palette_0 | topright_palette_0 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $05
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_1
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_1 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $05
	.BYTE topleft_palette_2 | topright_palette_1 | bottomleft_palette_2 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_1 | bottomleft_palette_1 | bottomright_palette_1
	.BYTE topleft_palette_1 | topright_palette_2 | bottomleft_palette_1 | bottomright_palette_2
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2
	.BYTE 0 ;end

screen_set_91:
	screen_set write_hex_direct, write_ppu_address_direct, $02, $2282
	.BYTE $D0, $7E ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $19, $00
	.BYTE $C6 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $02
	.BYTE $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $03
	.BYTE $D0, $7E, $BC, $7E, $C0, $BD, $BE, $C1
	.BYTE $7E, $C5, $C3, $BD ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $0E
	.BYTE $C7, $BC, $7E, $C3, $BD, $C0, $BD, $C3
	.BYTE $BD, $BE, $C1, $7E, $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $10, $03
	.BYTE $D0, $7E, $BF, $C3, $C2, $C4, $C5, $C5
	.BYTE $C3, $C2, $C3, $C5, $C2, $C4, $7E, $C7 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $1D, $03
	.BYTE $D0, $7E, $C0, $C4, $C5, $C3, $C2, $C3
	.BYTE $C5, $BD, $C0, $BF, $C5, $C3, $7E, $C7
	.BYTE $BC, $7E, $BD, $BE, $C0, $C2, $C4, $C5
	.BYTE $C0, $C2, $7E, $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0C, $03
	.BYTE $D0, $7E, $BF, $C3, $C2, $C4, $C2, $C4
	.BYTE $C3, $C2, $C2, $C4 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $09
	.BYTE $C7, $BF, $C3, $C2, $C4, $C5, $C5, $C3
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $19, $03
	.BYTE $D0, $7E, $C0, $C4, $C5, $C3, $C5, $C3
	.BYTE $C5, $BD, $C5, $C3, $C2, $7E, $7E, $C7
	.BYTE $C0, $C4, $C5, $C3, $C2, $C3, $C5, $BD
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $03
	.BYTE $D0 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $C7 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $03
	.BYTE $D0, $7E ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $BD ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $C7 ;tileset hex

	screen_set increase_hex_value_by_1, set_current_ppu_address, $08
	.BYTE $BD ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $C2 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $7E ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $1D, $03
	.BYTE $D0, $7E, $BF, $C3, $C2, $C4, $C5, $C5
	.BYTE $C3, $C2, $C3, $C5, $C2, $C4, $7E, $C7
	.BYTE $BF, $C3, $C2, $C4, $C5, $C5, $C3, $C2
	.BYTE $C3, $C5, $7E, $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $1D, $03
	.BYTE $D0, $7E, $C0, $C4, $C5, $C3, $C2, $C3
	.BYTE $C5, $BD, $C0, $BF, $C5, $C3, $7E, $C7
	.BYTE $C0, $C4, $C5, $C3, $C2, $C3, $C5, $BD
	.BYTE $C0, $BF, $7E, $7E, $7A ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $01, $29
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_2

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_2 | bottomright_palette_2

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE topleft_palette_0 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_0

	screen_set copy_hex_value, increase_ppu_address_by_hex, $07, $00
	.BYTE topleft_palette_2 | topright_palette_2 | bottomleft_palette_0 | bottomright_palette_0
	.BYTE 0 ;end

.INCLUDE "constants/charmap/common.asm"

screen_set_92:
	screen_set write_hex_direct, write_ppu_address_direct, $13, $22C4
	.BYTE "TRIUMPHANT AT LAST,"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $14, $2D
	.BYTE "MEGAMAN ARRESTED THE"
	.BYTE 0 ;end

screen_set_93:
	screen_set write_hex_direct, write_ppu_address_direct, $15, $22C4
	.BYTE "NOTORIOUS DR.WILY AND"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $17, $2B
	.BYTE "BROUGHT HIM TO JUSTICE."
	.BYTE 0 ;end

screen_set_94:
	screen_set write_hex_direct, write_ppu_address_direct, $13, $22C4
	.BYTE "SENTENCED TO PRISON"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0F, $2D
	.BYTE "FOR HIS CRIMES,"
	.BYTE 0 ;end

screen_set_95:
	screen_set write_hex_direct, write_ppu_address_direct, $16, $22C4
	.BYTE "DR.WILY NOW RULES OVER"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $0E, $2A
	.BYTE "A PRISON CELL."
	.BYTE 0 ;end

screen_set_96:
	screen_set write_hex_direct, write_ppu_address_direct, $0D, $22C4
	.BYTE "AT LONG LAST,"

	screen_set write_hex_direct, increase_ppu_address_by_hex, $16, $33
	.BYTE "THE WORLD IS AT PEACE."
	.BYTE 0 ;end

screen_set_97:
	screen_set copy_hex_value, write_ppu_address_direct, $3F, $2280
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $2F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $05, $00
	.BYTE $2F ;tileset hex
	.BYTE 0 ;end

screen_set_98:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $2018
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $10
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex
	.BYTE 0 ;end

screen_set_99:
	screen_set copy_hex_value, write_ppu_address_direct, $0A, $20CC
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex
	.BYTE 0 ;end

screen_set_9a:
	screen_set copy_hex_value, write_ppu_address_direct, $0E, $214C
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $16
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $18
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $1A
	.BYTE $9F ;tileset hex
	.BYTE 0 ;end

screen_set_9b:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $2018
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $10
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $9F, $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $16
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $18
	.BYTE $9F ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $1A
	.BYTE $9F ;tileset hex
	.BYTE 0 ;end

screen_set_9c:
screen_set_9d:
	screen_set copy_hex_value, write_ppu_address_direct, $06, $21D8
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $1A
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $01 ;tileset hex
	.BYTE 0 ;end

screen_set_9e:
	screen_set copy_hex_value, write_ppu_address_direct, $0C, $2254
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex
	.BYTE 0 ;end

screen_set_9f:
	screen_set copy_hex_value, write_ppu_address_direct, $0C, $22D4
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex
	.BYTE 0 ;end

screen_set_a0:
	screen_set copy_hex_value, write_ppu_address_direct, $06, $21D8
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $1A
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $08, $18
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $16
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex
	.BYTE 0 ;end

screen_set_a1:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $201C
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $10
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex
	.BYTE 0 ;end

screen_set_a2:
	screen_set copy_hex_value, write_ppu_address_direct, $0A, $20D0
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex
	.BYTE 0 ;end

screen_set_a3:
	screen_set copy_hex_value, write_ppu_address_direct, $0E, $2150
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $16
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $18
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $1A
	.BYTE $01 ;tileset hex
	.BYTE 0 ;end

screen_set_a4:
	screen_set copy_hex_value, write_ppu_address_direct, $04, $201C
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $04, $1C
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0C, $14
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $10
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set write_hex_direct, increase_ppu_address_by_hex, $02, $02
	.BYTE $01, $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0E, $12
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $12
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $0A, $16
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $18
	.BYTE $01 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $06, $1A
	.BYTE $01 ;tileset hex
	.BYTE 0 ;end

screen_set_a5:
screen_set_a6:
screen_set_a7:
	screen_set write_hex_direct, write_ppu_address_direct, $3F, $2140
	.BYTE $51, $50, $51, $50, $51, $63, $64, $50
	.BYTE $51, $50, $51, $50, $51, $50, $51, $63
	.BYTE $64, $50, $51, $50, $51, $50, $51, $50
	.BYTE $51, $63, $64, $50, $51, $50, $51, $50
	.BYTE $53, $52, $53, $52, $53, $73, $74, $52
	.BYTE $53, $52, $53, $52, $53, $52, $53, $73
	.BYTE $74, $52, $53, $52, $53, $52, $53, $52
	.BYTE $53, $73, $74, $52, $53, $52, $53 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $52 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $10 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $10 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $3F, $00
	.BYTE $10 ;tileset hex

	screen_set copy_hex_value, increase_ppu_address_by_hex, $03, $00
	.BYTE $10 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $3F
	.BYTE $55, $54, $55, $54, $55, $07, $08, $54
	.BYTE $55, $54, $55, $54, $55, $54, $55, $07
	.BYTE $08, $54, $55, $54, $55, $54, $55, $54
	.BYTE $55, $07, $08, $54, $55, $54, $55, $54
	.BYTE $57, $56, $57, $56, $57, $09, $0A, $56
	.BYTE $57, $56, $57, $56, $57, $56, $57, $09
	.BYTE $0A, $56, $57, $56, $57, $56, $57, $56
	.BYTE $57, $09, $0A, $56, $57, $56, $57 ;tileset hex

	screen_set write_hex_direct, set_current_ppu_address, $01
	.BYTE $56 ;tileset hex
	.BYTE 0 ;end
