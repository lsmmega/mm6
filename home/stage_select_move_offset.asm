stage_select_cursor_base_xcoord_table:
	.BYTE $30, $80, $D0

stage_select_cursor_base_ycoord_table:
	.BYTE $2F, $6F, $AF

stage_select_move_row_offset:
	.BYTE 0, 1, 2, 0
	.BYTE 0, 0, 0, 2

adc_sbc_1_common:
	.BYTE +0, +1, -1, +0

stage_select_stage_row:
	.BYTE stage_blizzardman, stage_windman, stage_flameman, -1
	.BYTE stage_plantman, -1, stage_tomahawkman, -1
	.BYTE stage_yamatoman, stage_knightman, stage_centaurman, -1
	.BYTE -1, -1, -1, -1
