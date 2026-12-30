	;frameset, palette, gfx, collision, hp, damage
	.BYTE $BA, $00, $26, $01, 2, 0 | object_megaman_none_and_weapon_hit

_objects_cyber_gabyoall_jet_ai:
	JSR _set_object_parameter
	track_queue track_power_slam_up
	JSR _set_object_toward
	LDA #$06
	STA airq_ycoord_speed_fraction_1, X
	JSR @check_alive

@loop_1:
	JSR _read_next_data_objects_ai
	JSR @check_alive
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDY #$BB
	JSR _frameset

@loop_2:
	JSR _read_next_data_objects_ai
	JSR @check_alive
	JMP @loop_2

@check_alive:
	LDA airq_ycoord_speed_1, X
	TAY
	LDA aobject_hp, Y
	BMI @killed
	LDA #$03
	JSR _run_trajectory_with_objects
	LDA aobject_toward, Y
	STA aobject_toward, X
	JSR _set_object_toward
	RTS

@killed:
	JSR _run_objects_ai_hidden
