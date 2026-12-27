_run_trajectory_1:
	STY z:z00
	JSR _set_trajectory
	LDY z:z00
	LDA aobject_toward, Y
	CMP #$04
	BNE _run_trajectory_regular
	BEQ _run_trajectory_all

_run_trajectory_2:
	STY z:z00
	JSR _set_trajectory
	LDY z:z00
	LDA aobject_toward, Y
	CMP #$01
	BNE _run_trajectory_regular

_run_trajectory_all:
	LDA z:z03
	CLC
	ADC aobject_ycoord_low, Y
	STA aobject_ycoord_low, X
	LDA z:z04
	ADC aobject_ycoord_high, Y
	STA aobject_ycoord_high, X
	LDA aobject_xcoord_low, Y
	SEC
	SBC z:z01
	STA aobject_xcoord_low, X
	LDA aobject_xcoord_high, Y
	SBC z:z02
	STA aobject_xcoord_high, X
	RTS

_run_trajectory_with_objects:
	STY z:z00
	JSR _set_trajectory
	LDY z:z00

_run_trajectory_regular:
	LDA z:z03
	CLC
	ADC aobject_ycoord_low, Y
	STA aobject_ycoord_low, X
	LDA z:z04
	ADC aobject_ycoord_high, Y
	STA aobject_ycoord_high, X
	CLC
	LDA aobject_xcoord_low, Y
	ADC z:z01
	STA aobject_xcoord_low, X
	LDA aobject_xcoord_high, Y
	ADC z:z02
	STA aobject_xcoord_high, X
	RTS

_set_trajectory:
	ASL
	TAY
	LDA #$00
	STA z:z02
	STA z:z04
	LDA set_trajectory_coord_offset_table, Y
	STA z:z01
	BPL @not_dec_xhigh
	DEC z:z02

@not_dec_xhigh:
	INY
	LDA set_trajectory_coord_offset_table, Y
	STA z:z03
	BPL @not_dec_yhigh
	DEC z:z04

@not_dec_yhigh:
	RTS

set_trajectory_coord_offset_table:
;xcoord, ycoord, each 2 bytes
	.BYTE  +0, +24
	.BYTE  -4, -16
	.BYTE -24,  +8
	.BYTE  +0,  +0
	.BYTE -17,  -1
	.BYTE -20,  +0
	.BYTE +16,  +0
	.BYTE  +0, +16
	.BYTE  +0, -16
	.BYTE +12, -12
	.BYTE +12, +12
	.BYTE -10,  -2
	.BYTE -20,  +0
	.BYTE  +0, -24
	.BYTE +16,  -4
	.BYTE  +8,  +4
	.BYTE -18,  +0
	.BYTE +16,  +0
	.BYTE +32,  +0
	.BYTE +48,  +0
	.BYTE  +8,  -4
	.BYTE  -8,  -4
	.BYTE +16,  +0
	.BYTE -16,  +0
	.BYTE  +0, +16
	.BYTE +16,  -8
	.BYTE -16,  -8
	.BYTE -32,  +4
	.BYTE -48,  +8
	.BYTE  +0, -20
	.BYTE -20,  +0
	.BYTE  +0, +20
	.BYTE +20,  +0
	.BYTE -14,  +6
	.BYTE -16,  +0
	.BYTE -10, -12
	.BYTE  +0, +14
	.BYTE +64, +96
	.BYTE +64, -96
	.BYTE -32,  +0
	.BYTE -32,  +0
	.BYTE -22,  +4
	.BYTE -28,  -6
	.BYTE -28,  -8
	.BYTE -28, -10
	.BYTE -24, +60
	.BYTE -16, -24
	.BYTE -16, +24
	.BYTE -12,  -8
	.BYTE -18,  +0
	.BYTE -12, -12
	.BYTE -12, +12
	.BYTE +19,  -8
	.BYTE  -8, +35
	.BYTE  +0, -20
	.BYTE -16,  -2
	.BYTE  +0,  -6
	.BYTE  -8,  +6
	.BYTE  -8,  +6
	.BYTE  +0,  +5
	.BYTE  -4, -14
	.BYTE  +0, -16
	.BYTE  +0,  -8
	.BYTE  +0,  +8
	.BYTE +20,  -8
	.BYTE  -8, +21
	.BYTE  +0, -32
	.BYTE +32,  +0
	.BYTE  +0, +32
	.BYTE -32,  +0
	.BYTE -18,  -7
	.BYTE  +0, -52
