_asm_object_set:
	TYA
	STA aobject_id, X
	LDA objects_ai_lo_pointers, Y
	STA aobject_lo_pointer, X
	LDA objects_ai_hi_pointers, Y
	STA aobject_hi_pointer, X
	LDA objects_ai_bank_pointers, Y
	STA aobject_bank, X
	TYA
	LSR
	LSR
	LSR
	LSR
	TAY
	LDA objects_frameset_bank_table, Y
	STA aobject_frameset_bank, X
	LDA #$01
	STA aobject_flag, X
	LDA #$00
	STA airq_ycoord_speed_fraction_2, X
	STA airq_ycoord_speed_2, X
	STA airq_ycoord_speed_fraction_3, X
	STA airq_ycoord_speed_3, X
	STA aweapon_damage_set, X
	STA aobject_damege_by_weapon, X
	STA aobject_ycoord_high, X
	RTS
