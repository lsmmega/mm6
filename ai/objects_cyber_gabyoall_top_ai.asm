	;frameset, palette, gfx, collision, hp, damage
	.BYTE $B9, $2C, $26, $1C, 2, 3 | object_megaman_damaged_and_weapon_recoiled

_objects_cyber_gabyoall_top_ai:
	JSR _set_object_parameter
	LDA #objects_vertical_reverse
	STA aobject_flag, X
	LDA z:zcurrent_stage
	CMP #stage_knightman
	BNE @not_knight
	LDA #$EB
	JSR _load_palette

@not_knight:
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	STA aobject_toward, X

@not_init:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	LDA #$FF
	STA z:zobject_ycoord_speed_high
	LDA #$00
	STA z:zobject_ycoord_speed_low
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	JSR _object_tsa_collision_without_gravity
	LDA z:zbankswitch_index
	BEQ @not_init
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X
	STA airq_ycoord_speed_1, X

@mainloop:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	LDA aobject_damege_by_weapon, X
	BEQ @continue_1

@jmp_set_pause_timer:
	JMP @set_pause_timer

@continue_1:
	LDY #$04
	JSR _set_object_toward_speed_without_index_handle
	JSR @regular_collision
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @hit_up
	JSR @switch_toward_2

@hit_up:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	LDA aobject_damege_by_weapon, X
	BNE @jmp_set_pause_timer
	JSR @jet_collision
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_hit_block
	JSR @switch_toward_2

@not_hit_block:
	JSR @check_distance
	LDA z:zbankswitch_index
	BEQ @mainloop
	LDY #$B8
	JSR _frameset

@exist:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	LDY #objects_cyber_gabyoall_jet
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	TXA
	STA airq_ycoord_speed_fraction_2, Y
	TYA
	STA airq_ycoord_speed_1, X
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDX z:zcurrent_objects_index_handle
	LDA #$02
	STA airq_ycoord_speed_1, X
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X

@run_jet:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	JSR @check_distance
	LDA z:zbankswitch_index
	BEQ @not_jet
	LDA aobject_damege_by_weapon, X
	BNE @weapon_hit
	LDY #$00
	JSR _set_object_toward_speed_without_index_handle
	JSR @regular_collision
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @jet
	JSR @jet_collision
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @jet
	JMP @run_jet

@weapon_hit:
	LDY #$B9
	JSR _frameset
	LDA airq_ycoord_speed_fraction_2, X
	TAY
	LDA #$00
	STA aobject_id, Y

@set_pause_timer:
	CMP #3 | object_megaman_damaged_and_weapon_damage_1
	BNE @pause_4_frames
	LDA z:zcharge_shot_timer
	BNE @pause_4_frames
	LDA #$3C
	STA airq_ycoord_speed_fraction_1, X
	BNE @continue_2

@pause_4_frames:
	LDA #$04
	STA airq_ycoord_speed_fraction_1, X

@continue_2:
@loop:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP @mainloop

@switch_toward_1:
	JSR @switch_toward_2
	LDY #$00
	JSR _set_object_toward_speed_without_index_handle

@jmp_mainloop:
	JMP @mainloop

@jet:
	JSR @switch_toward_2

@not_jet:
	LDA airq_ycoord_speed_fraction_2, X
	TAY
	LDA #$00
	STA aobject_id, Y
	LDY #$B9
	JSR _frameset

@jet_mainloop:
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	LDA aobject_damege_by_weapon, X
	BNE @set_pause_timer
	LDA airq_ycoord_speed_1, X
	BEQ @jmp_mainloop
	LDY #$01
	JSR _object_horizontal_speed_down
	LDA #$00
	STA z:zobject_ycoord_speed_high
	STA z:zobject_ycoord_speed_low
	JSR _object_moving_without_reset_xycoord_speed_low
	LDA #$00
	JSR _check_specific_weapon_damage_killed
	JSR @check_pow
	LDA aobject_damege_by_weapon, X
	BNE @set_pause_timer
	JSR @regular_collision
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @switch_toward_1
	JSR @jet_collision
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @switch_toward_1
	JMP @jet_mainloop

@jet_collision:
	LDA #$00
	STA z:zbankswitch_index
	LDA aobject_toward, X
	LSR
	LSR
	AND #%00000010
	TAY
	LDA @jet_collision_offset_table, Y
	STA z:z00
	INY
	LDA @jet_collision_offset_table, Y
	STA z:z01
	JSR _tsa
	RTS

@regular_collision:
	LDA aobject_toward, X
	LSR
	LSR
	AND #%00000010
	TAY
	LDA #$00
	STA z:zbankswitch_index
	LDA @regular_collision_offset_table, Y
	STA z:z00
	INY
	LDA @regular_collision_offset_table, Y
	STA z:z01
	JSR _tsa
	RTS

@check_distance:
	LDA aobject_ycoord_low, X
	STA airq_ycoord_speed_fraction_3, X
	SEC
	SBC #$03
	STA aobject_ycoord_low, X
	LDA #$00
	STA z:z00
	LDA #$04
	STA z:z01
	JSR _check_distance
	LDA airq_ycoord_speed_fraction_3, X
	STA aobject_ycoord_low, X
	RTS

@switch_toward_2:
	LDA aobject_toward, X
	EOR #%00001000
	STA aobject_toward, X
	RTS

@check_pow:
	LDA aobject_damege_by_weapon, X
	CMP #4 | object_megaman_damaged_and_weapon_damage_1
	BEQ @pow_fully
	RTS

@pow_fully:
	JMP _check_weapon_damage_killed

;unknown
	.BYTE $02, $FE, $00, $00

@collision_offset_table:
	.BYTE $10, $08, $F0, $08, $F8, $04, $F8, $FC
	.BYTE $F0, $F9, $F0, $F9, $08, $F9, $F8, $F9

@regular_collision_offset_table:
	.BYTE +10, -10, -10, -10

@jet_collision_offset_table:
	.BYTE +10, +2, -10, +2
