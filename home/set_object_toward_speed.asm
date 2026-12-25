_unknown_set_object_toward_before_speed:
	STA aobject_toward, X

_set_object_toward_speed_without_index_handle:
	JSR _set_object_toward_speed
	JMP _object_moving_without_index_handle

_set_object_toward_speed_without_gravity:
	JSR _set_object_toward_speed
	JMP _object_tsa_collision_without_gravity

_set_object_toward_speed:
	LDA @object_toward_speed_lo_pointers, Y
	STA z:z01
	LDA @object_toward_speed_hi_pointers, Y
	STA z:z02
	LDA aobject_toward, X
	TAY
	LDA (z01), Y
	STA z:zobject_ycoord_speed_high
	INY
	INY
	INY
	INY
	LDA (z01), Y
	STA z:zobject_xcoord_speed_high
	TYA
	CLC
	ADC #$10
	TAY
	LDA (z01), Y
	STA z:zobject_ycoord_speed_low
	INY
	INY
	INY
	INY
	LDA (z01), Y
	STA z:zobject_xcoord_speed_low
	RTS

@object_toward_speed_lo_pointers:
	.LOBYTES @object_toward_speed_table_00
	.LOBYTES @object_toward_speed_table_01
	.LOBYTES @object_toward_speed_table_02
	.LOBYTES @object_toward_speed_table_03
	.LOBYTES @object_toward_speed_table_04
	.LOBYTES @object_toward_speed_table_05
	.LOBYTES @object_toward_speed_table_06
	.LOBYTES @object_toward_speed_table_07
	.LOBYTES @object_toward_speed_table_08
	.LOBYTES @object_toward_speed_table_09
	.LOBYTES @object_toward_speed_table_0a
	.LOBYTES @object_toward_speed_table_0b
	.LOBYTES @object_toward_speed_table_0c
	.LOBYTES @object_toward_speed_table_0d
	.LOBYTES @object_toward_speed_table_0e

@object_toward_speed_hi_pointers:
	.HIBYTES @object_toward_speed_table_00
	.HIBYTES @object_toward_speed_table_01
	.HIBYTES @object_toward_speed_table_02
	.HIBYTES @object_toward_speed_table_03
	.HIBYTES @object_toward_speed_table_04
	.HIBYTES @object_toward_speed_table_05
	.HIBYTES @object_toward_speed_table_06
	.HIBYTES @object_toward_speed_table_07
	.HIBYTES @object_toward_speed_table_08
	.HIBYTES @object_toward_speed_table_09
	.HIBYTES @object_toward_speed_table_0a
	.HIBYTES @object_toward_speed_table_0b
	.HIBYTES @object_toward_speed_table_0c
	.HIBYTES @object_toward_speed_table_0d
	.HIBYTES @object_toward_speed_table_0e

@object_toward_speed_table_00:
;high
	.BYTE -2, -2, -2, -1, +0, +0, +1, +1
	.BYTE +2, +1, +1, +0, +0, -1, -2, -2
	.BYTE -2, -2, -2, -1

;low
	.BYTE $00, $27, $96, $3D, $00, $C3, $6A, $D9
	.BYTE $00, $D9, $6A, $C3, $00, $3D, $96, $27
	.BYTE $00, $27, $96, $3D

@object_toward_speed_table_01:
;high
	.BYTE -1, -1, -1, -1, +0, +0, +0, +0
	.BYTE +0, +0, +0, +0, +0, -1, -1, -1
	.BYTE -1, -1, -1, -1

;low
	.BYTE $80, $8A, $A6, $D0, $00, $30, $5A, $76
	.BYTE $80, $76, $5A, $30, $00, $D0, $A6, $8A
	.BYTE $80, $8A, $A6, $D0

@object_toward_speed_table_02:
;high
	.BYTE -1, -1, -1, -1, +0, +0, +0, +0
	.BYTE +0, +0, +0, +0, +0, -1, -1, -1
	.BYTE -1, -1, -1, -1

;low
	.BYTE $B0, $B7, $C8, $E2, $00, $1E, $38, $49
	.BYTE $50, $49, $38, $1E, $00, $E2, $C8, $B7
	.BYTE $B0, $B7, $C8, $E2

@object_toward_speed_table_03:
;high
	.BYTE -1, -1, -1, -1, +0, +0, +0, +0
	.BYTE +0, +0, +0, +0, +0, -1, -1, -1
	.BYTE -1, -1, -1, -1

;low
	.BYTE $A0, $A8, $BD, $DC, $00, $24, $43, $58
	.BYTE $60, $58, $43, $24, $00, $DC, $BD, $A8
	.BYTE $A0, $A8, $BD, $DC

@object_toward_speed_table_04:
;high
	.BYTE -1, -1, -1, -1, +0, +0, +0, +0
	.BYTE +1, +0, +0, +0, +0, -1, -1, -1
	.BYTE -1, -1, -1, -1

;low
	.BYTE $00, $14, $4B, $9F, $00, $61, $B5, $EC
	.BYTE $00, $EC, $B5, $61, $00, $9F, $4B, $14
	.BYTE $00, $14, $4B, $9F

@object_toward_speed_table_05:
;high
	.BYTE -2, -2, -1, -1, +0, +0, +0, +1
	.BYTE +1, +1, +0, +0, +0, -1, -1, -2
	.BYTE -2, -2, -1, -1

;low
	.BYTE $B0, $CA, $13, $80, $00, $80, $ED, $36
	.BYTE $50, $36, $ED, $80, $00, $80, $13, $CA
	.BYTE $B0, $CA, $13, $80

@object_toward_speed_table_06:
;high
	.BYTE -2, -2, -2, -1, +0, +0, +1, +1
	.BYTE +1, +1, +1, +0, +0, -1, -2, -2
	.BYTE -2, -2, -2, -1

;low
	.BYTE $80, $9E, $F1, $6E, $00, $92, $0F, $62
	.BYTE $80, $62, $0F, $92, $00, $6E, $F1, $9E
	.BYTE $80, $9E, $F1, $6E

@object_toward_speed_table_07:
;high
	.BYTE -3, -3, -3, -2, +0, +1, +2, +2
	.BYTE +3, +2, +2, +1, +0, -2, -3, -3
	.BYTE -3, -3, -3, -2

;low
	.BYTE $00, $3B, $E1, $DB, $00, $25, $1F, $C5
	.BYTE $00, $C5, $1F, $25, $00, $DB, $E1, $3B
	.BYTE $00, $3B, $E1, $DB

@object_toward_speed_table_08:
;high
	.BYTE -4, -4, -3, -2, +0, +1, +2, +3
	.BYTE +4, +3, +2, +1, +0, -2, -3, -4
	.BYTE -4, -4, -3, -2

;low
	.BYTE $00, $4E, $2C, $79, $00, $87, $D4, $B2
	.BYTE $00, $B2, $D4, $87, $00, $79, $2C, $4E
	.BYTE $00, $4E, $2C, $79

@object_toward_speed_table_09:
;high
	.BYTE -1, -1, -1, -1, +0, +0, +0, +0
	.BYTE +0, +0, +0, +0, +0, -1, -1, -1
	.BYTE -1, -1, -1, -1

;low
	.BYTE $40, $4F, $79, $B7, $00, $49, $87, $B1
	.BYTE $C0, $B1, $87, $49, $00, $B7, $79, $4F
	.BYTE $40, $4F, $79, $B7

@object_toward_speed_table_0a:
;high
	.BYTE -3, -3, -2, -1, +0, +0, +1, +2
	.BYTE +2, +2, +1, +0, +0, -1, -2, -3
	.BYTE -3, -3, -2, -1

;low
	.BYTE $80, $B1, $3C, $0C, $00, $F4, $C4, $4F
	.BYTE $80, $4F, $C4, $F4, $00, $0C, $3C, $B1
	.BYTE $80, $B1, $3C, $0C

@object_toward_speed_table_0b:
;high
	.BYTE -2, -2, -2, -1, +0, +0, +1, +1
	.BYTE +1, +1, +1, +0, +0, -1, -2, -2
	.BYTE -2, -2, -2, -1

;low
	.BYTE $40, $63, $C4, $55, $00, $AB, $3C, $9D
	.BYTE $C0, $9D, $3C, $AB, $00, $55, $C4, $63
	.BYTE $40, $63, $C4, $55

@object_toward_speed_table_0c:
;high
	.BYTE -8, -8, -6, -4, +0, +3, +5, +7
	.BYTE +8, +7, +5, +3, +0, -4, -6, -8
	.BYTE -8, -8, -6, -4

;low
	.BYTE $00, $9C, $58, $F1, $00, $0F, $A8, $64
	.BYTE $00, $64, $A8, $0F, $00, $F1, $58, $9C
	.BYTE $00, $9C, $58, $F1

@object_toward_speed_table_0d:
;high
	.BYTE -6, -6, -5, -3, +0, +2, +4, +5
	.BYTE +6, +5, +4, +2, +0, -3, -5, -6
	.BYTE -6, -6, -5, -3

;low
	.BYTE $00, $75, $C2, $B5, $00, $4B, $3E, $8B
	.BYTE $00, $8B, $3E, $4B, $00, $B5, $C2, $75
	.BYTE $00, $75, $C2, $B5

@object_toward_speed_table_0e:
;high
	.BYTE -6, -6, -4, -3, +0, +2, +3, +5
	.BYTE +5, +5, +3, +2, +0, -3, -4, -6
	.BYTE -6, -6, -4, -3

;low
	.BYTE $6F, $DB, $10, $DF, $00, $21, $F0, $25
	.BYTE $91, $25, $F0, $21, $00, $DF, $10, $DB
	.BYTE $6F, $DB, $10, $DF
