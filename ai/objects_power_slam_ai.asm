	;frameset, palette, gfx, collision, hp, damage
	.BYTE $11, $4D, $32, $26, 11, 5 | object_megaman_damaged_and_weapon_damage_1

_objects_power_slam_ai:
	JSR _set_object_parameter

@mainloop:
	LDY #$11
	JSR _frameset
	LDA #$1E
	STA airq_ycoord_speed_fraction_1, X

@pause:
	JSR _check_weapon_damage_explosion
	JSR _check_distance_and_set_face
	DEC airq_ycoord_speed_fraction_1, X
	BNE @pause
	LDY #$15
	JSR _frameset
	LDA #$0F
	STA airq_ycoord_speed_fraction_1, X

@launching:
	JSR _check_weapon_damage_explosion
	DEC airq_ycoord_speed_fraction_1, X
	BNE @launching
	LDY #$12
	JSR _frameset
	track_queue track_power_slam_up
	LDA #$10
	STA airq_ycoord_speed_fraction_1, X

@go_up:
	JSR _check_weapon_damage_explosion
	JSR @set_speed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @go_up

@not_arrived:
	JSR _check_weapon_damage_explosion
	JSR @set_speed
	LDA z:zoam_gfx_queue_index_ram
	AND #%00000001
	BNE @pause_go_up
	LDA z:zbankswitch_index
	AND #%00000001
	BNE @pause_go_up
	LDA aobject_ycoord_low, X
	CMP #$20
	BCC @pause_go_up
	LDA #$08
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BEQ @not_arrived

@pause_go_up:
	LDA #$0A
	STA airq_ycoord_speed_fraction_1, X
	LDY #$11
	JSR _frameset

@prepare_down:
	JSR _check_weapon_damage_explosion
	DEC airq_ycoord_speed_fraction_1, X
	BNE @prepare_down
	track_queue track_power_slam_down
	LDY #objects_power_slam_down
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	LDA aobject_toward, Y
	STA aobject_toward, X
	LDA #$03
	JSR _run_trajectory_with_objects
	LDX z:zcurrent_objects_index_handle

@exist:
@go_down:
	JSR _check_weapon_damage_explosion
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	LDA #$00
	STA z:zobject_xcoord_speed_high
	STA z:zobject_xcoord_speed_low
	LDA #$06
	STA z:zobject_ycoord_speed_high
	JSR _object_tsa_collision_without_gravity
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @go_down
	LDY #$14
	JSR _frameset
	LDA #$1A
	STA airq_ycoord_speed_fraction_1, X
	track_queue track_power_slam_landing

@landing:
	JSR _check_weapon_damage_explosion
	DEC airq_ycoord_speed_fraction_1, X
	BNE @landing
	JMP @mainloop

@set_speed:
	LDA #<@collision_offset_table
	STA z:z08
	LDA #>@collision_offset_table
	STA z:z09
	LDY #$00
	JSR _set_object_toward_speed
	LDA #$FE
	STA z:zobject_ycoord_speed_high
	JSR _object_tsa_collision_without_gravity
	RTS

@collision_offset_table:
	.BYTE +16,  +6, +16,  -6, -16,  +6, -16,  -6
	.BYTE +16, +19, -16, +19, +16, -19, -16, -19
