	;frameset, palette, gfx, collision, hp, damage
	.BYTE $4F, $10, $0A, $05, 3, 4 | object_megaman_damaged_and_weapon_damage_1

_objects_teck_ai:
	JSR _set_object_parameter
	LDA z:zcurrent_stage
	BEQ @is_blizzard
	LDA #$D4
	JSR _load_palette

@is_blizzard:
	LDA #$28
	STA airq_ycoord_speed_3, X

@mainloop:
	JSR _check_distance_and_set_face

@mainloop_no_face:
	JSR _check_weapon_damage_killed
	LDA #$40
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BNE @arrived_2
	JSR _check_weapon_damage_killed
	LDA z:znmi_frame
	AND #%00011111
	BNE @32_frames
	track_queue track_teck

@32_frames:
	LDY #$01
	JSR _set_object_toward_speed
	JSR _object_moving_without_reset_xycoord_speed_low
	LDA aobject_toward, X
	LSR
	LSR
	LSR
	STA airq_ycoord_speed_3, X
	TAY
	LDA @tsa_collision_offset, Y
	STA z:z00
	LDA #$EB
	STA z:z01
	LDA #$00
	STA z:zbankswitch_index
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @arrived_1
	LDY airq_ycoord_speed_3, X
	LDA @tsa_collision_offset, Y
	STA z:z00
	LDA #$00
	STA z:z01
	STA z:zbankswitch_index
	JSR _tsa
	LDA z:zbankswitch_index
	AND #%00000001
	BEQ @mainloop_no_face

@arrived_1:
	JSR _switch_toward
	JMP @mainloop_no_face

@arrived_2:
@shoot_loop:
	JSR _check_weapon_damage_killed
	LDY #$50
	JSR _frameset
	LDA #$19
	STA airq_ycoord_speed_fraction_1, X

@close_loop:
	JSR _check_weapon_damage_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @close_loop
	LDY #objects_bullet
	JSR _set_object
	BCS @exist
	LDY z:zcurrent_objects_index_handle
	LDA #$08
	STA aobject_toward, X
	LDA #$07
	STA airq_ycoord_speed_1, X
	LDA #$00
	JSR _run_trajectory_with_objects

@exist:
	LDX z:zcurrent_objects_index_handle
	LDA #$14
	STA airq_ycoord_speed_fraction_1, X
	LDY #$4E
	JSR _frameset

@open_loop:
	JSR _check_weapon_damage_killed
	LDA #$40
	STA z:z00
	LDA #$00
	STA z:z01
	JSR _check_distance
	LDA z:zbankswitch_index
	BEQ @not_arrived
	DEC airq_ycoord_speed_fraction_1, X
	BNE @open_loop
	BEQ @shoot_loop

@not_arrived:
	LDY #$4F
	JSR _frameset
	JMP @mainloop
	RTS

;unknown
	.BYTE $A0, $00, $FF

@tsa_collision_offset:
	.BYTE +14, -14
