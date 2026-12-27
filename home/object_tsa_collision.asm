_object_tsa_collision_with_40_gravity:
	LDA #$40
	BNE _object_tsa_collision_with_gravity_common

_object_tsa_collision_with_2a_gravity:
	LDA #$2A

_object_tsa_collision_with_gravity_common:
	STA z:z00
	JSR _run_with_gravity

_object_tsa_collision_without_gravity:
	JSR _object_moving_without_reset_xycoord_speed_low
	LDA z:zobject_ycoord_speed_high
	STA z:z06
	LDY #$00
	STY z:z07
	STY z:zbankswitch_index
	LDA z:zobject_xcoord_speed_high
	BPL @run_right
	LDY #$04
	STY z:z07

@run_right:
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	INY
	STY z:z07
	JSR _tsa
	LDY z:z07
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	STA z:zoam_gfx_queue_index_ram
	BEQ @not_hit_block_horizontal
	AND #%00000001
	BEQ @not_hit_block_horizontal
	JSR _object_left_hit_block
	LDX z:zcurrent_objects_index_handle
	JSR _object_moving

@not_hit_block_horizontal:
	LDA #$00
	STA z:zbankswitch_index
	LDY #$08
	STY z:z07
	LDA z:z06
	BPL @run_down
	LDY #$0C
	STY z:z07

@run_down:
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	INY
	STY z:z07
	JSR _tsa
	LDY z:z07
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	BEQ @not_hit_block_vertical
	AND #%00000001
	BEQ @not_hit_block_vertical
	JSR _object_hit_block_vertical
	LDX z:zcurrent_objects_index_handle
	LDA airq_ycoord_speed_2, X
	BMI @up
	LDA #$00
	STA airq_ycoord_speed_fraction_2, X

@up:
	LDA #$00
	STA airq_ycoord_speed_2, X
	JSR _object_moving

@not_hit_block_vertical:
	LDX z:zcurrent_objects_index_handle
	RTS

_run_with_gravity:
	LDA airq_ycoord_speed_fraction_2, X
	ORA #$01
	CLC
	ADC z:z00
	STA airq_ycoord_speed_fraction_2, X
	STA z:zobject_ycoord_speed_low
	LDA #$00
	ADC airq_ycoord_speed_2, X
	BMI @not_max
	CMP #$08
	BCC @not_max
	LDA #$07

@not_max:
	STA airq_ycoord_speed_2, X
	STA z:zobject_ycoord_speed_high
	RTS

_check_object_hit:
	LDA aobject_ycoord_low, X
	STA z:z02
	LDA aobject_ycoord_high, X
	STA z:z03
	LDA aobject_xcoord_low, X
	STA z:z00
	LDA aobject_xcoord_high, X
	STA z:z01
	LDY #$15

_check_object_hit_loop:
	LDA aobject_id, Y
	BEQ _object_no_hit_object
	LDA aobject_collision_index, X
	STA z:z08
	LDA aobject_collision_index, Y
	STA z:z0A
	JSR _object_hit_to_object
	LDA z:zbankswitch_index
	BEQ _object_no_hit_object
	LDA aobject_damage_set, Y
	SEC
	RTS

_object_no_hit_object:
	DEY
	CPY #$07
	BNE _check_object_hit_loop
	CLC
	RTS
