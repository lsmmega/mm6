;beat letter flags
	got_letter_b = 1 << 2
	got_letter_e = 1 << 2
	got_letter_a = 1 << 2
	got_letter_t = 1 << 2

;energy balancer
	got_energy_balancer = 1

;objects default flags zero set
	objects_visible            = 0
	objects_frameset_run       = 0
	objects_foreground         = 0
	objects_horizontal_regular = 0
	objects_vertical_regular   = 0

;objects default flags set
	objects_invisible          = 1 << 0
	objects_frameset_stop      = 1 << 1
	objects_background         = 1 << 5
	objects_horizontal_reverse = 1 << 6
	objects_vertical_reverse   = 1 << 7

;palettes set flags
	palettes_set_black_common = 1 << 6
	palettes_set_end          = 1 << 7

;rematch flags
	rematch_blizzardman_done = 1 << 0
	rematch_windman_done     = 1 << 1
	rematch_plantman_done    = 1 << 2
	rematch_flameman_done    = 1 << 3
	rematch_yamatoman_done   = 1 << 4
	rematch_tomahawkman_done = 1 << 5
	rematch_knightman_done   = 1 << 6
	rematch_centaurman_done  = 1 << 7

;regular stage clear flags
	stage_blizzardman_clear = 1 << 0
	stage_windman_clear     = 1 << 0
	stage_plantman_clear    = 1 << 0
	stage_flameman_clear    = 1 << 0
	stage_yamatoman_clear   = 1 << 1
	stage_tomahawkman_clear = 1 << 1
	stage_knightman_clear   = 1 << 1
	stage_centaurman_clear  = 1 << 1
