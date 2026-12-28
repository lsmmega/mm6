	;frameset, palette, gfx, collision, hp, damage
	.BYTE $48, $00, $00, $00, 1, 2 | object_megaman_damaged_and_weapon_damage_1

_objects_squidon_ice_ai:
	JSR _set_object_parameter
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X
	LDA #$FF
	STA airq_ycoord_speed_1, X
	LDA aobject_toward, X
	CMP #$04
	BNE @on_left
	LDA #$00
	STA airq_ycoord_speed_fraction_1, X
	LDA #$01
	STA airq_ycoord_speed_1, X

@on_left:
@mainloop:
	LDA aobject_xcoord_low, X
	STA adraw_route_track_queue_flags
	LDA aobject_ycoord_low, X
	STA acurrent_draw_route_oam_index
	LDA airq_ycoord_speed_fraction_1, X
	STA z:zobject_xcoord_speed_low
	LDA airq_ycoord_speed_1, X
	STA z:zobject_xcoord_speed_high
	LDA #<squidon_ice_collision_offset_table
	STA z:z08
	LDA #>squidon_ice_collision_offset_table
	STA z:z09
	JSR _object_tsa_collision_with_2a_gravity
	LDA z:zbankswitch_index
	BEQ @not_hit_block
	LDA z:zoam_gfx_queue_index_ram
	BEQ @not_hit_block
	JMP _objects_enemies_killed_ai

@not_hit_block:
	JSR _check_weapon_damage_killed
	JMP @mainloop

_check_squidon_missile_damage:
	LDA airq_ycoord_speed_1, X
	STA z:z03
	JSR _set_object_edge_flags
	BCC @not_oob
	LDX z:z03
	DEC airq_ycoord_speed_1, X
	JMP _run_objects_ai_hidden

@not_oob:
	LDA aobject_damege_by_weapon, X
	BEQ @continue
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
	LDX z:z03
	DEC airq_ycoord_speed_1, X
	LDX z:zcurrent_objects_index_handle
	JMP _objects_enemies_killed_ai

@continue:
	LDY z:z03
	LDA aobject_id, Y
	BNE @nz
	JMP _objects_enemies_killed_ai

@nz:
	JMP _read_next_data_objects_ai
