	;frameset, palette, gfx, collision, hp, damage
	.BYTE $68, $00, $10, $17, 0, 0 | object_megaman_block_and_weapon_recoiled

_objects_count_bomb_up_ai:
	JSR _set_object_parameter
	LDA #$00
	STA aobject_toward, X
	STA aobject_damege_by_weapon, X

_objects_count_bomb_main:
	JSR _set_object_killed
	LDA aobject_damege_by_weapon, X
	BEQ _objects_count_bomb_main
	LDA #$01
	STA z:zlast_hit_tsa
	LDA aobject_toward, X
	TAY
	LDA @lo_jumptable, Y
	STA z:z08
	LDA @hi_jumptable, Y
	STA z:z09
	JMP (z08)

@lo_jumptable:
	.LOBYTES @up
	.LOBYTES @down
	.LOBYTES @left
	.LOBYTES @right

@hi_jumptable:
	.HIBYTES @up
	.HIBYTES @down
	.HIBYTES @left
	.HIBYTES @right

@up:
	LDA aobject_damege_by_weapon, X
	CMP #$20
	BNE @hit_not_count
	LDA aobject_ycoord_low
	CMP aobject_ycoord_low, X
	BCC @hit_and_count

@hit_not_count:
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _objects_count_bomb_main

@hit_and_count:
	JSR _set_object_killed
	LDA aobject_toward, X
	TAY
	LDA @toward_frameset_table, Y
	TAY
	JSR _frameset
	LDA #$08
	STA airq_ycoord_speed_fraction_1, X
	INC aobject_ycoord_low
	INC aobject_ycoord_low

@prepare_countdown:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @prepare_countdown
	JMP @countdown

@down:
	LDA aobject_damege_by_weapon, X
	CMP #$20
	BNE @hit_not_count
	LDA aobject_ycoord_low
	CMP aobject_ycoord_low, X
	BCS @hit_and_count
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _objects_count_bomb_main

@left:
	LDA aobject_damege_by_weapon, X
	CMP #$40
	BNE @hit_not_count
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	CMP #$0C
	BEQ @hit_and_count
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _objects_count_bomb_main

@right:
	LDA aobject_damege_by_weapon, X
	CMP #$40
	BNE @hit_not_count
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	CMP #$04
	BEQ @hit_and_count
	LDA #$00
	STA aobject_damege_by_weapon, X
	JMP _objects_count_bomb_main

@countdown:
	track_queue track_count_bomb
	LDA aobject_toward, X
	TAY
	LDA @countdown_frameset_table, Y
	TAY
	JSR _frameset
	LDA #$38
	STA airq_ycoord_speed_fraction_1, X

@countdown_anim:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @countdown_anim
	LDA aobject_toward, X
	TAY
	LDA @explosion_frameset_table, Y
	TAY
	JSR _frameset
	LDA #$20
	STA airq_ycoord_speed_fraction_1, X

@explosion_anim:
	JSR _set_object_killed
	DEC airq_ycoord_speed_fraction_1, X
	BNE @explosion_anim
	track_queue track_enemy_hit
	callasmy asm_object_set, objects_explosion
	LDA #$44
	STA airq_ycoord_speed_fraction_2, X
	JMP _run_objects_ai_done

@countdown_frameset_table:
	.BYTE $6A, $72, $6E, $76

@toward_frameset_table:
	.BYTE $69, $71, $6D, $75

@explosion_frameset_table:
	.BYTE $6B, $73, $6F, $77
