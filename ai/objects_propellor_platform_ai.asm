	;frameset, palette, gfx, collision, hp, damage
	.BYTE $0C, $D5, $2F, $24, 2, 0 | object_megaman_block_and_weapon_damage

_objects_propellor_platform_ai:
	JSR _set_object_parameter

@mainloop:
	JSR _set_object_killed
	LDA aobject_damege_by_weapon, X
	AND #object_megaman_damaged_and_weapon_damage_1
	BNE @got_hit
	LDA aobject_damege_by_weapon, X
	BNE @hit
	JMP @mainloop

@got_hit:
	LDY #$32
	JSR _frameset
	LDA #$02
	STA airq_ycoord_speed_fraction_1, X

@loop_1:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_1
	LDY #$0D
	JSR _frameset
	LDA #$25
	STA aobject_collision_index, X

@already_hit_loop:
	LDA #object_megaman_block_and_weapon_none
	STA aobject_damage_set, X
	LDA #$00
	STA aobject_damege_by_weapon, X
	JSR _set_object_killed
	JMP @already_hit_loop

@hit:
	LDA #$00
	STA aobject_damege_by_weapon
	JSR _set_object_killed
	LDA #$00
	STA aobject_damege_by_weapon
	JSR _set_object_killed
	LDA #$00
	STA aobject_damage_set, X
	LDA #$08
	STA airq_ycoord_speed_fraction_1, X

@loop_2:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @loop_2
	LDA #object_megaman_block_and_weapon_damage
	STA aobject_damage_set, X
	JMP @mainloop
