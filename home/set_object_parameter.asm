_set_object_parameter:
	PLA
	STA z:z0A
	PLA
	STA z:z0B
	PHA
	LDA z:z0A
	PHA

_set_object_parameter_new_pointer:
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDY #$FD
	DEC z:z0B
	LDA (z0A), Y
	STA aobject_damage_set, X
	DEY
	LDA (z0A), Y
	STA aobject_hp, X
	DEY
	LDA (z0A), Y
	STA aobject_collision_index, X
	DEY
	DEY
	LDA (z0A), Y
	BEQ @undo
	JSR _load_palette

@undo:
	DEY
	LDA (z0A), Y
	TAY
	JSR _frameset
	RTS
