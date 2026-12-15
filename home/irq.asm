_irq_jump:
	LDA airq_index
	ASL
	TAX
	LDA @jumptable,  X
	STA z:zirq_pointer
	LDA @jumptable + 1,  X
	STA z:zirq_pointer + 1
	JMP (zirq_pointer)

@jumptable:
	.WORD _irq_00
	.WORD _irq_blizzard_1
	.WORD _irq_blizzard_2
	.WORD _irq_blizzard_3
	.WORD _irq_switch_rush_adaptor_1
	.WORD _irq_switch_rush_adaptor_2
	.WORD _irq_06
	.WORD _irq_groilla_tank_power_piston_tank_csii
	.WORD _irq_title_screen_1 ;used for rockman
	.WORD _irq_title_screen_2 ;used for rockman
	.WORD _irq_title_screen_3 ;used for rockman
	.WORD _irq_title_screen_4 ;used for rockman
	.WORD _irq_tomahawk_1
	.WORD _irq_tomahawk_2
	.WORD _irq_tomahawk_3
	.WORD _irq_tomahawk_4
	.WORD _irq_tomahawk_5
	.WORD _irq_knight_1
	.WORD _irq_knight_2
	.WORD _irq_x_crusher_2
	.WORD _irq_centaur_1
	.WORD _irq_centaur_2
	.WORD _irq_x_crusher_1
	.WORD _irq_get_weapon_1
	.WORD _irq_get_weapon_2
	.WORD _irq_wily_machine_6
	.WORD _irq_metonger_z

irq:
	PHA
	PHX
	PHY
	STA irq_disable
	STA irq_enable
	JSR _irq_jump
	INC airq_index
	PLY
	PLX
	PLA
	RTI

_irq_loop:
	DEX
	BNE _irq_loop
	RTS

_irq_00:
	LDX #$04

@loop:
	NOP
	DEX
	BNE @loop
	LDA airq_ppu_hi_address
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA z:zppu_ctrl
	AND #~(all_nametable | sprite_table_right | background_table_right)
	ORA #background_table_right
	STA PPU_CTRL
	LDA z:zppu_mask
	AND #~sprite_enable
	STA PPU_MASK
	STA irq_disable
	RTS

_irq_blizzard_1:
	LDX #$04
	JSR _irq_loop
	LDA airq_blizzard_scanline_1
	STA irq_latch
	LDA #$28
	STA PPU_ADDRESS
	LDA #$E0
	STA PPU_ADDRESS
	LDA #$8D
	SEC
	SBC airq_blizzard_scanline_1
	STA airq_blizzard_scanline_2
	RTS

_irq_blizzard_2:
	LDA airq_blizzard_scanline_2
	STA irq_latch
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$20
	STA PPU_ADDRESS
	LDA #$E0
	STA PPU_ADDRESS
	LDA z:zscreen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL

_irq_audio_handle:
	JSR _audio_bankswitch
	RTS

_irq_blizzard_3:
	LDX #$03
	JSR _irq_loop
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$23
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA z:zscreen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	RTS

_irq_switch_rush_adaptor_1:
	LDA #$68
	STA irq_latch
	LDA #$00
	SEC
	SBC z:zscreen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL
	LDA z:zscreen_vertical_flag
	EOR #nametable_top_right
	ORA z:zppu_ctrl
	STA PPU_CTRL
	JSR _audio_bankswitch
	RTS

_irq_switch_rush_adaptor_2:
	LDA z:zscreen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL
	LDA z:zppu_ctrl
	STA PPU_CTRL
	STA irq_disable
	RTS

_irq_06:
	LDA #$AE
	STA irq_latch
	LDA airq_screen_coord_1
	STA PPU_SCROLL
	STA PPU_SCROLL
	JMP _irq_audio_handle

_irq_groilla_tank_power_piston_tank_csii:
	LDX #$03
	JSR _irq_loop
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$23
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	RTS

_irq_title_screen_1:
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA airq_ycoord_speed_fraction_1 + $03
	STA irq_latch
	LDA airq_ycoord_speed_3
	STA airq_screen_coord_2
	LDA airq_ycoord_speed_1 + $02
	STA airq_ycoord_speed_1 + $01
	LDA airq_ycoord_speed_fraction_2 + $02
	STA airq_ycoord_speed_fraction_2 + $01
	RTS

_irq_title_screen_2:
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$01
	STA irq_latch
	LDA airq_ycoord_speed_1 + $01
	STA PPU_ADDRESS
	LDA airq_ycoord_speed_fraction_2 + $01
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_SCROLL
	STA PPU_SCROLL
	DEC airq_screen_coord_2
	BNE @nz
	STA irq_disable

@nz:
	DEC airq_index
	RTS

_irq_title_screen_3:
	LDA #$30
	STA irq_latch
	LDA z:zppu_ctrl
	ORA #nametable_top_right
	STA PPU_CTRL
	LDA airq_ycoord_speed_fraction_2 + $01
	STA PPU_SCROLL
	STA PPU_SCROLL
	RTS

_irq_title_screen_4:
	LDA #$01
	STA irq_latch
	LDA z:zppu_ctrl
	AND #~nametable_top_right
	STA PPU_CTRL
	LDA airq_ycoord_speed_2 + $01
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	RTS

_irq_tomahawk_1:
	LDA #$30
	STA irq_latch
	LDA acurrent_screen
	STA airq_screen_coord_2
	LDA acurrent_screen_xcoord
	LSR airq_screen_coord_2
	ROR
	STA PPU_SCROLL
	STA PPU_SCROLL
	RTS

_irq_tomahawk_2:
_irq_tomahawk_5:
	LDA acurrent_screen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	JMP _irq_audio_handle

_irq_tomahawk_3:
	LDA #$01
	STA irq_latch
	LDA #$00
	STA PPU_SCROLL
	STA PPU_SCROLL
	LDA #$14
	STA airq_screen_coord_2
	LDA z:znmi_frame
	AND #%00000100
	LSR
	LSR
	STA airq_screen_coord_3
	RTS

_irq_tomahawk_4:
	LDA #$02
	STA irq_latch
	LDA airq_screen_coord_3
	STA PPU_SCROLL
	STA PPU_SCROLL
	EOR #%00000001
	STA airq_screen_coord_3
	DEC airq_screen_coord_2
	BEQ @z
	DEC airq_index

@z:
	RTS

_irq_knight_1:
	LDA ascreen_ycoord_offset
	CLC
	ADC #$08
	STA irq_latch
	LDA #$28
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA z:zirq_flag
	BEQ @disable
	LDA airq_ycoord_speed_fraction_2 + $16
	CLC
	ADC airq_ycoord_speed_fraction_1 + $16
	STA airq_ycoord_speed_fraction_2 + $16
	LDA ascreen_ycoord_offset
	ADC airq_ycoord_speed_1 + $16
	STA ascreen_ycoord_offset
	BMI @arrived
	BNE @not_arrived

@arrived:
	LDA z:zscreen_xcoord_high
	CMP #$06
	BEQ @stop
	track_queue track_spike_ceiling_up
	LDA #$00
	STA airq_ycoord_speed_fraction_1 + $16
	LDA #$04
	STA airq_ycoord_speed_1 + $16
	BNE @run_loop

@not_arrived:
	CMP #$40
	BCC @run_loop
	DEC ascreen_ycoord_offset
	track_queue track_spike_ceiling_down
	LDA #$D4
	STA airq_ycoord_speed_fraction_1 + $16
	LDA #$FF
	STA airq_ycoord_speed_1 + $16

@run_loop:
	LDA z:zscreen_xcoord_high
	CMP #$06
	BNE @not_stop
	track_queue track_spike_ceiling_end
	LDA #$00
	STA airq_ycoord_speed_fraction_1 + $16
	LDA #$FC
	STA airq_ycoord_speed_1 + $16

@not_stop:
	LDA #$B0
	SEC
	SBC ascreen_ycoord_offset
	STA airq_scanline

@disable:
	RTS

@stop:
	LDA #$00
	STA z:zirq_flag
	STA z:zscroll_direction
	STA ascreen_ycoord_offset
	RTS

_irq_knight_2:
_irq_x_crusher_2:
	LDX #$03
	JSR _irq_loop
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$22
	STA PPU_ADDRESS
	LDA #$E0
	STA PPU_ADDRESS
	LDA z:zscreen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	RTS

_irq_centaur_1:
	LDA ascreen_ycoord_offset
	CLC
	ADC #$08
	STA irq_latch
	LDA #$28
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA z:zirq_flag
	BEQ @disable
	LDA z:znmi_frame
	LSR
	BCC @even
	LDA z:zthread_flag + 2
	BMI @pause
	LDA ascreen_ycoord_offset
	CLC
	ADC airq_ycoord_speed_1 + $16
	STA ascreen_ycoord_offset
	CMP #$03
	BCS @check_upper
	LDA #$03
	STA ascreen_ycoord_offset
	LDA #$01
	STA airq_ycoord_speed_1 + $16
	BNE @loop_run

@check_upper:
	CMP #$40
	BCC @loop_run
	LDA #$FF
	STA airq_ycoord_speed_1 + $16

@loop_run:
	LDA #$70
	SEC
	SBC ascreen_ycoord_offset
	STA airq_scanline

@even:
	LDA airq_scanline
	SEC
	SBC #$06
	STA airq_screen_coord_2
	LDX #$15

@loop:
	LDA aobject_id, X
	CMP #objects_water
	BNE @not_water
	LDA airq_screen_coord_2
	STA aobject_ycoord_low, X
	LDA aobject_flag + 6
	ORA #y_flip
	STA aobject_flag + 6

@not_water:
	DEX
	BNE @loop

@pause:
	LDA #$00
	STA airq_ycoord_speed_fraction_2 + $16
	RTS

@disable:
	LDA #$00
	STA ascreen_ycoord_offset
	RTS

_irq_centaur_2:
	LDX #$03
	JSR _irq_loop
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$21
	STA PPU_ADDRESS
	LDA #$E0
	STA PPU_ADDRESS
	LDA z:zscreen_xcoord
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	JMP _irq_audio_handle

_irq_x_crusher_1:
	LDA #$0B
	STA irq_latch
	LDX #$02
	JSR _irq_loop
	LDA #$20
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA #$12
	STA airq_index
	RTS

_irq_get_weapon_1:
	LDA #$6E
	STA irq_latch
	LDA PPU_STATUS
	LDA airq_screen_coord_2
	STA PPU_SCROLL
	STA PPU_SCROLL
	JMP _irq_audio_handle

_irq_get_weapon_2:
	LDA PPU_STATUS
	LDA #$00
	STA PPU_SCROLL
	STA PPU_SCROLL
	STA irq_disable
	RTS

_irq_wily_machine_6:
	LDX #$03
	JSR _irq_loop
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$23
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA airq_screen_coord_2
	STA PPU_SCROLL
	STA PPU_SCROLL
	LDA z:znmi_frame
	LSR
	BCC _irq_wily_machine_6_even

_irq_metonger_z_4_frames:
	LDA airq_screen_coord_2
	CLC
	ADC airq_screen_coord_3
	STA airq_screen_coord_2
	LDA airq_ycoord_speed_fraction_1
	BNE @nz
	LDA airq_screen_coord_3
	EOR #%11111111
	STA aconveyor_speed
	INC aconveyor_speed

@nz:
_irq_wily_machine_6_even:
	STA irq_disable
	RTS

_irq_metonger_z:
	LDX #$03
	JSR _irq_loop
	NOP
	NOP
	NOP
	NOP
	NOP
	LDA #$23
	STA PPU_ADDRESS
	LDA #$00
	STA PPU_ADDRESS
	LDA airq_screen_coord_2
	STA PPU_SCROLL
	STA PPU_SCROLL
	LDA aobject_id + $08
	BEQ @skip
	LDA z:znmi_frame
	AND #%00000011
	BEQ _irq_metonger_z_4_frames
	STA irq_disable

@skip:
	RTS
