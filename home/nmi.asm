nmi:
	PHA
	PHX
	PHY
	LDA z:znmi_wait
	BEQ @no_halt
	LDA z:zppu_mask
	BNE @rendering
	JMP @halt

@rendering:
	JMP @rendering_jmp

@no_halt:
	LDA z:zppu_ctrl
	AND #~(all_nametable | draw_vertical | nmi_enable)
	STA PPU_CTRL
	LDA #$00
	STA PPU_MASK
	LDA z:znametable_arrangement
	STA nametable_arrangement
	LDA #$00
	STA PPU_OAM_ADDR
	LDA #oam_hi_addr
	STA OAM_DMA
	LDA z:zdraw_screen_flag
	BNE @draw_screen
	LDA z:zscreen_tiles
	BNE @screen_tiles
	LDA z:zfade_in_out_flag
	BNE @fade_in_out
	JSR _draw_tiles
	JMP @no_update

@fade_in_out:
	JSR _fade_in_out

@screen_tiles:
	JSR _screen_tiles

@draw_screen:
	JSR _draw_screen

@no_update:
	LDA PPU_STATUS
	LDA z:zscreen_xcoord
	CLC
	ADC ascreen_xcoord_offset
	STA acurrent_screen_xcoord
	STA PPU_SCROLL
	LDA z:zscreen_xcoord_high
	STA acurrent_screen
	LDA z:zscreen_ycoord
	CLC
	ADC ascreen_ycoord_offset
	STA PPU_SCROLL
	LDA astart_irq_index
	STA airq_index
	LDA airq_scanline
	STA irq_latch
	STA irq_reload
	LDY z:zirq_flag
	STA irq_disable, Y
	LDA z:zppu_mask
	AND #~(background_leftmost_enable | sprites_leftmost_enable)
	STA PPU_MASK
	LDA z:zscreen_horizontal_flag
	AND #nametable_top_right
	ASL
	ORA z:zppu_ctrl
	ORA z:zscreen_vertical_flag
	STA PPU_CTRL
	INC z:znmi_frame
	LDX #$03

@loop:
	LDA z:zthread_flag, X
	CMP #$01
	BNE @nz
	DEC z:zthread_timer, X
	BNE @nz
	LDA #$04
	STA z:zthread_flag, X

@nz:
	DEX
	BPL @loop
	LDA #$88
	STA z:znmi_wait
	JSR _joy

@halt:
	LDA z:zirq_flag
	BEQ @disable_1
	LDA airq_scanline
	CMP #$70
	BCC @l70

@disable_1:
	JSR _audio_bankswitch

@l70:
	JSR _random
	PLY
	PLX
	PLA
	RTI

@rendering_jmp:
	LDA z:zirq_flag
	BEQ @disable_2
	LDA astart_irq_index
	STA airq_index
	LDA airq_scanline
	STA irq_latch
	STA irq_reload
	LDY z:zirq_flag
	STA irq_disable, Y
	LDA PPU_STATUS
	LDA z:zscreen_xcoord
	CLC
	ADC ascreen_xcoord_offset
	STA acurrent_screen_xcoord
	STA PPU_SCROLL
	LDA z:zscreen_xcoord_high
	STA acurrent_screen
	LDA z:zscreen_ycoord
	CLC
	ADC ascreen_ycoord_offset
	STA PPU_SCROLL

@disable_2:
	LDA z:zscreen_horizontal_flag
	AND #nametable_top_right
	ASL
	ORA z:zppu_ctrl
	ORA z:zscreen_vertical_flag
	STA PPU_CTRL
	JMP @halt
