	;frameset, palette, gfx, collision, hp, damage
	.BYTE $0D, $4E, $31, $01, 0, 0 | object_megaman_none_and_weapon_hit 

_objects_gabgyo_vertical_ai:
	JSR _set_object_parameter
	LDA #objects_invisible
	STA aobject_flag, X
	JMP @continue

@mainloop:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @mainloop

@continue:
@not_arrived:
	JSR _set_object_killed
	LDA #$1C
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BEQ @not_arrived

@exist:
	JSR _set_object_killed
	LDY #objects_gabgyo_out
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	TXA
	STA airq_ycoord_speed_3, Y
	LDA #$03
	JSR _run_trajectory_with_objects
	LDX z:zcurrent_objects_index_handle

@not_killed:
	JSR _set_object_killed
	LDY airq_ycoord_speed_3, X
	LDA aobject_id, Y
	BNE @not_killed
	LDA #$5A
	STA airq_ycoord_speed_fraction_1, X
	BNE @mainloop
