_check_energy_balancer:
	LDA acurrent_weapon
	STA airq_ycoord_speed_1, X
	BNE @skip
	LDA aenergy_balancer_flag
	BEQ @skip
	LDA #$FF
	STA z:z00
	LDY #$09

@loop:
	LDA aweapon_energy, Y
	CMP #$80
	BEQ @not_got
	CLC
	ADC #$01
	CMP z:z00
	BCS @max
	STA z:z00
	STY z:z01

@not_got:
@max:
	DEY
	BNE @loop
	LDA z:z01
	STA airq_ycoord_speed_1, X

@skip:
	RTS

_life_capsule_refill:
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDA #$01
	STA aobject_flag, X
	LDA aobject_hp
	CLC
	ADC #$01
	CMP #$1C
	BCS @max
	STA aobject_hp
	track_queue track_refill
	JSR _draw_sprites
	JSR _draw_bar
	thread_timer 4
	LDX z:zcurrent_objects_index_handle
	RTS

@max:
	JMP _run_objects_ai_hidden

_weapon_capsule_refill:
	LDA #$00
	STA aobject_damege_by_weapon, X
	LDA #$01
	STA aobject_flag, X
	LDY airq_ycoord_speed_1, X
	BEQ @is_buster
	LDA aweapon_energy, Y
	CLC
	ADC #$01
	CMP #$1C
	BCS @max
	STA aweapon_energy, Y
	track_queue track_refill
	JSR _draw_sprites
	JSR _draw_bar
	thread_timer 4
	LDX z:zcurrent_objects_index_handle
	RTS

@is_buster:
@max:
	JMP _run_objects_ai_hidden
