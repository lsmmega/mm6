;password index ram
.ENUM
	password_blizzard_tomahawk_b
	password_wind_yamato_e
	password_flame_centaur_a
	password_plant_knight_t
.ENDENUM

;password flag
	password_not_clear = 0

;bit0
	password_blizzard_clear = 1 << 0
	password_wind_clear     = 1 << 0
	password_flame_clear    = 1 << 0
	password_plant_clear    = 1 << 0

;bit1
	password_tomahawk_clear = 1 << 1
	password_yamato_clear   = 1 << 1
	password_centaur_clear  = 1 << 1
	password_knight_clear   = 1 << 1

;bit2
	password_got_b_plate = 1 << 2
	password_got_e_plate = 1 << 2
	password_got_a_plate = 1 << 2
	password_got_t_plate = 1 << 2
