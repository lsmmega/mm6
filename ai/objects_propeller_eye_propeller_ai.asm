	;frameset, palette, gfx, collision, hp, damage
	.BYTE $86, $00, $19, $01, 3, 0 | object_megaman_none_and_weapon_hit

_objects_propeller_eye_propeller_ai:
	JSR _set_object_parameter

@loop:
	LDA airq_ycoord_speed_1, X
	TAY
	LDA aobject_hp, Y
	BMI @killed
	LDA #$03
	JSR _run_trajectory_with_objects
	JSR _set_object_killed
	JMP @loop

@killed:
	JMP _run_objects_ai_hidden
