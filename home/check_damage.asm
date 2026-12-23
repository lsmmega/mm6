_check_weapon_damage_killed:
	LDX z:zcurrent_objects_index_handle
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	JSR _set_object_edge_flags
	BCS @hidden
	LDA aobject_damege_by_weapon, X
	BEQ @continue
	LDA aobject_flag, X
	ORA #objects_invisible
	STA aobject_flag, X
	JSR _specific_weapon_ai
	LDA aobject_damege_by_weapon, X
	AND #%00001111
	STA z:z00
	track_queue track_enemy_hit
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDA aobject_hp, X
	SEC
	SBC z:z00
	STA aobject_hp, X
	BPL @continue
	callasmy asm_object_set, objects_enemies_killed
	JMP _run_objects_ai_done

@continue:
	JMP _read_next_data_objects_ai

@hidden:
	JMP _run_objects_ai_hidden

_check_weapon_damage_explosion:
	LDX z:zcurrent_objects_index_handle
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	JSR _set_object_edge_flags
	BCS @hidden
	LDA aobject_damege_by_weapon, X
	BEQ @continue
	JSR _specific_weapon_ai
	LDA aobject_damege_by_weapon, X
	AND #%00001111
	STA z:z00
	LDA aobject_flag, X
	ORA #objects_invisible
	STA aobject_flag, X
	track_queue track_enemy_hit
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDA aobject_hp, X
	SEC
	SBC z:z00
	STA aobject_hp, X
	BPL @continue
	LDA #$FF
	STA aobject_hp, X
	callasmy asm_object_set, objects_explosion
	JMP _run_objects_ai_done

@continue:
	JMP _read_next_data_objects_ai

@hidden:
	JMP _run_objects_ai_hidden

_set_object_killed:
	LDX z:zcurrent_objects_index_handle
	LDA #$00
	STA aobject_damege_by_weapon, X
	JSR _set_object_edge_flags
	BCS @hidden
	JMP _read_next_data_objects_ai

@hidden:
	JMP _run_objects_ai_hidden

_set_object_parabolic_trajectory_damage:
	LDX z:zcurrent_objects_index_handle
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDA aobject_ycoord_high, X
	CMP #$FF
	BEQ @continue
	JSR _set_object_edge_flags
	BCS @hidden

@continue:
	JMP _read_next_data_objects_ai

@hidden:
	JMP _run_objects_ai_hidden

_set_object_shield:
	LDX z:zcurrent_objects_index_handle
	LDA aobject_damege_by_weapon, X
	BEQ @recoiled
	CMP #$14
	BNE @recoiled
	JMP _check_weapon_damage_killed

@recoiled:
	JSR _set_object_edge_flags
	BCS @hidden
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _read_next_data_objects_ai

@hidden:
	JMP _run_objects_ai_hidden

_check_specific_weapon_damage_killed:
	PHA
	LDX z:zcurrent_objects_index_handle
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	JSR _set_object_edge_flags
	BCS @hidden
	PLA
	TAY
	LDA aobject_damege_by_weapon, X
	BEQ @continue
	CMP #object_megaman_damaged_and_weapon_shield
	BEQ @continue
	LDA aobject_flag, X
	ORA #objects_invisible
	STA aobject_flag, X
	LDA @specific_damage_lo_pointers, Y
	STA z:z00
	LDA @specific_damage_hi_pointers, Y
	STA z:z01
	CPY #$00
	BEQ @run_specific_damage
	JSR _specific_weapon_ai
	LDA aobject_damege_by_weapon, X
	AND #%11110000
	CMP #object_megaman_damaged_and_weapon_damage_1
	BNE @run_specific_damage
	LDA aobject_damege_by_weapon, X
	AND #%00001111
	STA z:z00
	JMP @run_regular_damage

@run_specific_damage:
	LDA aobject_damege_by_weapon, X
	LSR
	LSR
	LSR
	LSR
	TAY
	LDA (z00), Y
	BEQ @continue
	BMI @kill_instant
	STA z:z00

@run_regular_damage:
	track_queue track_enemy_hit
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDA aobject_hp, X
	SEC
	SBC z:z00
	STA aobject_hp, X
	BPL @continue

@kill_instant:
	LDA #$FF
	STA aobject_hp, X
	track_queue track_enemy_hit
	callasmy asm_object_set, objects_enemies_killed
	JMP _run_objects_ai_done

@continue:
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _read_next_data_objects_ai

@hidden:
	PLA
	JMP _run_objects_ai_hidden

@specific_damage_lo_pointers:
	.LOBYTES @specfic_damage_table_1
	.LOBYTES @specfic_damage_table_2
	.LOBYTES @specfic_damage_table_3

@specific_damage_hi_pointers:
	.HIBYTES @specfic_damage_table_1
	.HIBYTES @specfic_damage_table_2
	.HIBYTES @specfic_damage_table_3

;bit7 = kill instant
@specfic_damage_table_1:
	.BYTE 0   ;object_megaman_none_and_weapon_hit
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_1
	.BYTE 0   ;object_megaman_block_and_weapon_recoiled
	.BYTE 0   ;object_megaman_damaged_and_weapon_shield
	.BYTE 0   ;object_megaman_damaged_and_weapon_penetrate
	.BYTE 0   ;object_megaman_block_and_weapon_none
	.BYTE 0   ;object_megaman_damaged_and_weapon_recoiled
	.BYTE $80 ;object_megaman_got_item_and_weapon_none
	.BYTE 0   ;object_megaman_damaged_block_and_weapon_recoiled
	.BYTE 0   ;object_megaman_block_and_weapon_damage
	.BYTE 0   ;object_megaman_none_and_weapon_damage
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_2
	.BYTE 0   ;object_megaman_damaged_and_weapon_undefined
	.BYTE 0   ;object_megaman_damaged_and_weapon_none
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_3
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_4

@specfic_damage_table_2:
	.BYTE 0   ;object_megaman_none_and_weapon_hit
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_1
	.BYTE 0   ;object_megaman_block_and_weapon_recoiled
	.BYTE 0   ;object_megaman_damaged_and_weapon_shield
	.BYTE 0   ;object_megaman_damaged_and_weapon_penetrate
	.BYTE 2   ;object_megaman_block_and_weapon_none
	.BYTE 2   ;object_megaman_damaged_and_weapon_recoiled
	.BYTE 1   ;object_megaman_got_item_and_weapon_none
	.BYTE $80 ;object_megaman_damaged_block_and_weapon_recoiled
	.BYTE 3   ;object_megaman_block_and_weapon_damage
	.BYTE 3   ;object_megaman_none_and_weapon_damage
	.BYTE 4   ;object_megaman_damaged_and_weapon_damage_2
	.BYTE 4   ;object_megaman_damaged_and_weapon_undefined
	.BYTE 3   ;object_megaman_damaged_and_weapon_none
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_3
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_4

@specfic_damage_table_3:
	.BYTE 0   ;object_megaman_none_and_weapon_hit
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_1
	.BYTE 0   ;object_megaman_block_and_weapon_recoiled
	.BYTE 0   ;object_megaman_damaged_and_weapon_shield
	.BYTE 0   ;object_megaman_damaged_and_weapon_penetrate
	.BYTE 2   ;object_megaman_block_and_weapon_none
	.BYTE 2   ;object_megaman_damaged_and_weapon_recoiled
	.BYTE $80 ;object_megaman_got_item_and_weapon_none
	.BYTE 1   ;object_megaman_damaged_block_and_weapon_recoiled
	.BYTE 3   ;object_megaman_block_and_weapon_damage
	.BYTE 3   ;object_megaman_none_and_weapon_damage
	.BYTE 3   ;object_megaman_damaged_and_weapon_damage_2
	.BYTE 4   ;object_megaman_damaged_and_weapon_undefined
	.BYTE 3   ;object_megaman_damaged_and_weapon_none
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_3
	.BYTE 0   ;object_megaman_damaged_and_weapon_damage_4

_specific_weapon_ai:
	LDA aobject_damege_by_weapon, X
	LSR
	LSR
	LSR
	LSR
	TAY
	LDA @lo_jumptable, Y
	STA z:z08
	LDA @hi_jumptable, Y
	STA z:z09
	JMP (z08)

@wind:
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	LDA aobject_hp, X
	SEC
	SBC #$02
	BPL @nothing

@blowing:
	STA aobject_hp, X
	JSR _read_next_data_objects_ai
	LDA #$FC
	STA z:zobject_ycoord_speed_high
	LDA #$00
	STA z:zobject_xcoord_speed_high
	JSR _object_moving
	JSR _set_object_edge_flags
	BCC @blowing
	JMP _run_objects_ai_hidden

@nothing:
	RTS

@lo_jumptable:
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @wind
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing
	.LOBYTES @nothing

@hi_jumptable:
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @wind
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
	.HIBYTES @nothing
