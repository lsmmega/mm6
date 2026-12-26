_item_tsa_collision:
	LDA #$F0
	STA airq_ycoord_speed_fraction_1, X
	LDA #$1E
	STA airq_ycoord_speed_1, X
	LDA aobject_index, X
	BMI @drop
	LDA aobject_ycoord_low, X
	CLC
	ADC ablizzard_marine_ycoord_offset_collision + 1
	STA aobject_ycoord_low, X
	LDA #$00
	STA z:zbankswitch_index
	STA z:z00
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	CMP #$06
	BNE @not_background
	LDA #objects_background
	STA aobject_flag, X
	JMP _set_object_parameter

@not_background:
	AND #%00000001
	BEQ @not_hit_block_1
	PLA
	STA z:z0A
	PLA
	STA z:z0B
	JSR _set_object_parameter_new_pointer
	LDA #$01
	STA aobject_flag, X
	INC z:z0B
	LDA z:z0B
	PHA
	LDA z:z0A
	PHA
	RTS

@drop:
@not_hit_block_1:
	LDA #$00
	STA z:zbankswitch_index
	STA z:z00
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @hit_block_1
	JMP _set_object_parameter

@hit_block_1:
	JMP _run_objects_ai_hidden

_run_item_alive:
	LDA aobject_index, X
	BPL @not_drop
	DEC airq_ycoord_speed_fraction_1, X
	BNE @item_exist
	INC airq_ycoord_speed_fraction_1, X
	DEC airq_ycoord_speed_1, X
	BEQ _item_is_invisible
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X
	LDA airq_ycoord_speed_1, X
	AND #%00000001
	ORA aobject_flag, X
	STA aobject_flag, X

@item_exist:
	LDA airq_ycoord_speed_3, X
	STA z:zobject_xcoord_speed_high
	LDA #$00
	STA z:zobject_xcoord_speed_low
	JSR _item_tsa_collision_with_gravity
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_hit_block_2
	LDA #$00
	STA airq_ycoord_speed_3, X
	JMP @continue

@not_drop:
	LDA z:znmi_frame
	AND #%00000111
	BNE @8_frames
	LDA #$00
	STA z:zbankswitch_index
	STA z:z00
	STA z:z01
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @hit_block_2
	LDA aobject_flag, X
	AND #~objects_invisible
	STA aobject_flag, X

@8_frames:
@hit_block_2:
	LDA ablizzard_marine_ycoord_offset_collision
	CLC
	ADC aobject_ycoord_low, X
	STA aobject_ycoord_low, X

@not_hit_block_2:
@continue:
	JSR _set_object_edge_flags
	BCS @oob
	JMP _read_next_data_objects_ai

@oob:
	JMP _run_objects_ai_hidden

_item_tsa_collision_with_gravity:
	LDA #$2A
	STA z:z00
	JSR _run_with_gravity
	JSR _object_moving_without_reset_xycoord_speed_low
	LDY #$08
	LDA z:zobject_ycoord_speed_high
	BPL @run_down
	LDY #$0C

@run_down:
	STY z:z07
	LDY #$00
	LDA z:zobject_xcoord_speed_high
	BPL @run_right
	LDY #$04

@run_right:
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	LDA #$00
	STA z:zbankswitch_index
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_hit_block_horizontal
	LDA #$00
	STA airq_ycoord_speed_3, X
	JSR _object_left_hit_block
	JSR _object_moving

@not_hit_block_horizontal:
	LDY z:z07
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	LDA #$00
	STA z:zbankswitch_index
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @hit_block_vertical
	LDY z:z07
	INY
	INY
	LDA (z08), Y
	STA z:z00
	INY
	LDA (z08), Y
	STA z:z01
	LDA #$00
	STA z:zbankswitch_index
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @not_hit_block_vertical

@hit_block_vertical:
	JSR _object_hit_block_vertical
	JSR _object_moving
	LDA #$00
	STA airq_ycoord_speed_2, X

@not_hit_block_vertical:
	RTS

small_item_collision_offset_table:
	.BYTE +4, +0, +4, +0, -3, +0, -3, +0 
	.BYTE -3, +4, +4, +4, -3, -4, +4, -4 

large_item_collision_offset_table:
	.BYTE +8, +0, +8, +0, -7, +0, -7, +0 
	.BYTE -7, +8, +8, +8, -7, -8, +8, -8
