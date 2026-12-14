_draw_bar:
	LDY z:zsprites_pointer
	LDA #$FF
	STA z:z05
	LDA aboss_exist_flag
	BEQ @skip_1
	LDA aobject_hp + $08
	STA z:z01
	LDA #$28
	STA z:z02
	LDA #$10
	STA z:z03
	LDA #oam_palette_3
	STA z:z04
	JSR _draw_bar_tiles

@skip_1:
	LDA aobject_hp
	STA z:z01
	LDA #$18
	STA z:z02
	LDA #$10
	STA z:z03
	LDA #oam_palette_1
	STA z:z04
	JSR _draw_bar_tiles
	LDX acurrent_weapon
	BEQ @skip_2
	LDA aweapon_energy, X
	STA z:z01
	LDA #$10
	STA z:z02
	LDA #oam_palette_0
	STA z:z04
	JMP _draw_bar_tiles

@skip_2:
	LDA #$28
	STA z:z03
	LDA z:zpower_measure
	LDX z:zcharge_shot_timer
	BEQ @skip_3
	DEX
	BNE @nz
	LDA z:zjet_restore_measure
	BNE @draw_jet_bar
	LDA z:znmi_frame
	AND #%00000001
	BNE @draw_jet_bar
	INC z:zjet_measure
	LDA z:zjet_measure
	CMP #$14
	BCC @draw_jet_bar
	DEC z:zjet_measure

@draw_jet_bar:
	LDA #$20
	STA z:z03
	LDA z:zjet_measure

@nz:
	STA z:z01
	LDA #$10
	STA z:z02
	LDA #oam_palette_0
	STA z:z04
	JSR _draw_bar_tiles

@skip_3:
	LDX z:zcurrent_objects_index_handle
	RTS

_draw_bar_tiles_odd:
	RTS

_draw_bar_tiles:
	TYA
	LSR
	BCS _draw_bar_tiles_odd
	LDA #$48
	STA z:z00
	LDA z:z01
	BMI @empty
	LSR
	LSR
	BEQ @mod4
	TAX

@loop:
	LDA #$84
	STA aoam_tiles, Y
	LDA z:z00
	STA aoam_y, Y
	SEC
	SBC #$08
	STA z:z00
	LDA z:z02
	STA aoam_x, Y
	LDA z:z04
	STA aoam_attributes, Y
	INY
	INY
	INY
	INY
	BEQ @max
	DEX
	BNE @loop

@mod4:
	LDA z:z01
	AND #%00000011
	CLC
	ADC #$81
	STA aoam_tiles, Y
	LDA z:z00
	STA aoam_y, Y
	SEC
	SBC #$08
	STA z:z00
	LDA z:z02
	STA aoam_x, Y
	LDA z:z04
	STA aoam_attributes, Y
	INY
	INY
	INY
	INY
	BEQ @max

@empty:
	LDA z:z00
	CMP z:z03
	BEQ @on_top
	LDA #$9F
	STA aoam_tiles, Y
	LDA z:z00
	STA aoam_y, Y
	SEC
	SBC #$08
	STA z:z00
	LDA z:z02
	STA aoam_x, Y
	LDA z:z04
	STA aoam_attributes, Y
	INY
	INY
	INY
	INY
	BEQ @max
	BNE @empty

@on_top:
	STY z:zsprites_pointer
	RTS

@max:
	INC z:zsprites_pointer
	RTS
