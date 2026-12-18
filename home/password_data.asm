password_cursor_x_row:
	.BYTE $00, $01, $02, $03, $04, $05, $06, $06

password_cursor_y_row:
	.BYTE $00, $01, $02, $03, $04, $05, $00, $05

password_cursor_ycoord_offset:
	.BYTE $00, $06, $0C, $12, $18, $1E

password_cursor_xcoord_table:
	.BYTE $3C, $4C, $5C, $6C, $7C, $8C

password_cursor_ycoord_table:
	.BYTE $33, $43, $53, $63, $73, $83

password_energy_balancer_index_table:
;E5=1, E6=0, F5=2, F6=3
	.BYTE -1, +3, +2, -1, +0, -1, -1, -1
	.BYTE +1, -1, -1, -1, -1, -1, -1, -1

use_password_table_with_energy_balancer_index:
;E6, E5, F5, F6
	.BYTE $48, $00, $6C, $24

password_set_energy_balancer_flag_table:
;E6, E5, F5, F6
	.BYTE 0, 1, 0, 1

show_password_set_energy_balancer_xcoord_table:
;E6, E5, F5, F6
	.BYTE $8C, $7C, $7C, $8C

show_password_set_energy_balancer_ycoord_table:
;E6, E5, F5, F6
	.BYTE $73, $73, $83, $83

password_oam_to_ram_index_table:
;E5
	.BYTE password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_wind_yamato_e,   password_wind_yamato_e,   password_plant_knight_t, password_plant_knight_t
	.BYTE password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_wind_yamato_e,   password_wind_yamato_e,   password_plant_knight_t, password_plant_knight_t
	.BYTE password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_flame_centaur_a, password_flame_centaur_a, password_plant_knight_t, password_plant_knight_t
	.BYTE password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_flame_centaur_a, password_flame_centaur_a, password_plant_knight_t, password_plant_knight_t
	.BYTE password_wind_yamato_e,       password_wind_yamato_e,       password_flame_centaur_a, password_flame_centaur_a, -1, -1
	.BYTE password_wind_yamato_e,       password_wind_yamato_e,       password_flame_centaur_a, password_flame_centaur_a, -1, -1

;F6
	.BYTE password_plant_knight_t, password_plant_knight_t, password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_wind_yamato_e,   password_wind_yamato_e
	.BYTE password_plant_knight_t, password_plant_knight_t, password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_wind_yamato_e,   password_wind_yamato_e
	.BYTE password_wind_yamato_e,  password_wind_yamato_e,  password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_flame_centaur_a, password_flame_centaur_a
	.BYTE password_wind_yamato_e,  password_wind_yamato_e,  password_blizzard_tomahawk_b, password_blizzard_tomahawk_b, password_flame_centaur_a, password_flame_centaur_a
	.BYTE password_plant_knight_t, password_plant_knight_t, password_flame_centaur_a,     password_flame_centaur_a, -1, -1
	.BYTE password_plant_knight_t, password_plant_knight_t, password_flame_centaur_a,     password_flame_centaur_a, -1, -1

;E6
	.BYTE password_wind_yamato_e,       password_blizzard_tomahawk_b, password_flame_centaur_a,     password_wind_yamato_e,   password_plant_knight_t,      password_plant_knight_t
	.BYTE password_blizzard_tomahawk_b, password_wind_yamato_e,       password_blizzard_tomahawk_b, password_plant_knight_t,  password_wind_yamato_e,       password_plant_knight_t
	.BYTE password_flame_centaur_a,     password_wind_yamato_e,       password_blizzard_tomahawk_b, password_flame_centaur_a, password_blizzard_tomahawk_b, password_wind_yamato_e
	.BYTE password_flame_centaur_a,     password_blizzard_tomahawk_b, password_wind_yamato_e,       password_flame_centaur_a, password_blizzard_tomahawk_b, password_wind_yamato_e
	.BYTE password_plant_knight_t,      password_plant_knight_t,      password_blizzard_tomahawk_b, password_flame_centaur_a, -1, -1
	.BYTE password_plant_knight_t,      password_flame_centaur_a,     password_plant_knight_t,      password_flame_centaur_a, -1, -1

;F5
	.BYTE password_flame_centaur_a, password_blizzard_tomahawk_b, password_plant_knight_t,  password_plant_knight_t,      password_plant_knight_t, password_blizzard_tomahawk_b
	.BYTE password_wind_yamato_e,   password_flame_centaur_a,     password_wind_yamato_e,   password_blizzard_tomahawk_b, password_wind_yamato_e,  password_wind_yamato_e
	.BYTE password_flame_centaur_a, password_blizzard_tomahawk_b, password_plant_knight_t,  password_plant_knight_t,      password_plant_knight_t, password_blizzard_tomahawk_b
	.BYTE password_wind_yamato_e,   password_flame_centaur_a,     password_wind_yamato_e,   password_blizzard_tomahawk_b, password_wind_yamato_e,  password_wind_yamato_e
	.BYTE password_flame_centaur_a, password_blizzard_tomahawk_b, password_plant_knight_t,  password_plant_knight_t, -1, -1
	.BYTE password_flame_centaur_a, password_flame_centaur_a,     password_flame_centaur_a, password_blizzard_tomahawk_b, -1, -1

password_clear_flag_table:
;E5
	.BYTE password_not_clear,                             password_blizzard_clear,                                                  password_got_e_plate,                          password_wind_clear | password_got_e_plate,                           password_not_clear,                           password_plant_clear
	.BYTE password_tomahawk_clear,                        password_blizzard_clear | password_tomahawk_clear,                        password_yamato_clear | password_got_e_plate,  password_wind_clear | password_yamato_clear | password_got_e_plate,   password_knight_clear,                        password_plant_clear | password_knight_clear
	.BYTE password_got_b_plate,                           password_blizzard_clear | password_got_b_plate,                           password_not_clear,                            password_flame_clear,                                                 password_got_t_plate,                         password_plant_clear | password_got_t_plate
	.BYTE password_tomahawk_clear | password_got_b_plate, password_blizzard_clear | password_tomahawk_clear | password_got_b_plate, password_centaur_clear,                        password_flame_clear | password_centaur_clear,                        password_knight_clear | password_got_t_plate, password_plant_clear | password_knight_clear | password_got_t_plate
	.BYTE password_not_clear,                             password_wind_clear,                                                      password_got_a_plate,                          password_flame_clear | password_got_a_plate,                          password_not_clear,                           password_not_clear
	.BYTE password_yamato_clear,                          password_wind_clear | password_yamato_clear,                              password_centaur_clear | password_got_a_plate, password_flame_clear | password_centaur_clear | password_got_a_plate, password_not_clear,                           password_not_clear

;F6
	.BYTE password_not_clear,                           password_plant_clear,                                                password_not_clear,                             password_blizzard_clear,                                                  password_got_e_plate,                         password_wind_clear | password_got_e_plate
	.BYTE password_knight_clear,                        password_plant_clear | password_knight_clear,                        password_tomahawk_clear,                        password_blizzard_clear | password_tomahawk_clear,                        password_yamato_clear | password_got_e_plate, password_wind_clear | password_yamato_clear | password_got_e_plate
	.BYTE password_not_clear,                           password_wind_clear,                                                 password_got_b_plate,                           password_blizzard_clear | password_got_b_plate,                           password_not_clear,                           password_flame_clear
	.BYTE password_yamato_clear,                        password_wind_clear | password_yamato_clear,                         password_tomahawk_clear | password_got_b_plate, password_blizzard_clear | password_tomahawk_clear | password_got_b_plate, password_centaur_clear,                       password_flame_clear | password_centaur_clear  
	.BYTE password_got_t_plate,                         password_plant_clear | password_got_t_plate,                         password_got_a_plate,                           password_flame_clear | password_got_a_plate,                              password_not_clear,                           password_not_clear
	.BYTE password_knight_clear | password_got_t_plate, password_plant_clear | password_knight_clear | password_got_t_plate, password_centaur_clear | password_got_a_plate,  password_flame_clear | password_centaur_clear | password_got_a_plate,     password_not_clear,                           password_not_clear

;E6
	.BYTE password_not_clear,                                                  password_blizzard_clear | password_tomahawk_clear,                    password_centaur_clear | password_got_a_plate,                            password_got_e_plate,                          password_plant_clear,                           password_knight_clear
	.BYTE password_not_clear,                                                  password_wind_clear,                                                  password_got_b_plate,                                                     password_not_clear,                            password_wind_clear | password_got_e_plate,     password_plant_clear | password_knight_clear
	.BYTE password_got_a_plate,                                                password_yamato_clear,                                                password_blizzard_clear,                                                  password_not_clear,                            password_blizzard_clear | password_got_b_plate, password_yamato_clear | password_got_e_plate
	.BYTE password_flame_clear | password_got_a_plate,                         password_tomahawk_clear | password_got_b_plate,                       password_wind_clear | password_yamato_clear,                              password_flame_clear,                          password_tomahawk_clear,                        password_wind_clear | password_yamato_clear | password_got_e_plate
	.BYTE password_knight_clear | password_got_t_plate,                        password_got_t_plate,                                                 password_blizzard_clear | password_tomahawk_clear | password_got_b_plate, password_centaur_clear,                        password_not_clear,                             password_not_clear
	.BYTE password_plant_clear | password_knight_clear | password_got_t_plate, password_flame_clear | password_centaur_clear | password_got_a_plate, password_plant_clear | password_got_t_plate,                              password_flame_clear | password_centaur_clear, password_not_clear,                             password_not_clear

;F5
	.BYTE password_flame_clear,                          password_not_clear,                          password_not_clear,                                                   password_plant_clear,                              password_knight_clear,                                               password_tomahawk_clear | password_got_b_plate
	.BYTE password_not_clear,                            password_not_clear,                          password_wind_clear,                                                  password_blizzard_clear | password_tomahawk_clear, password_yamato_clear,                                               password_yamato_clear | password_got_e_plate 
	.BYTE password_centaur_clear,                        password_blizzard_clear,                     password_got_t_plate,                                                 password_knight_clear | password_got_t_plate,      password_plant_clear | password_knight_clear | password_got_t_plate, password_blizzard_clear | password_tomahawk_clear | password_got_b_plate
	.BYTE password_wind_clear | password_yamato_clear,   password_got_a_plate,                        password_got_e_plate,                                                 password_got_b_plate,                              password_wind_clear | password_got_e_plate,                          password_wind_clear | password_yamato_clear | password_got_e_plate
	.BYTE password_flame_clear | password_centaur_clear, password_tomahawk_clear,                     password_plant_clear | password_knight_clear,                         password_plant_clear | password_got_t_plate,       password_not_clear,                                                  password_not_clear
	.BYTE password_centaur_clear | password_got_a_plate, password_flame_clear | password_got_a_plate, password_flame_clear | password_centaur_clear | password_got_a_plate, password_blizzard_clear | password_got_b_plate,    password_not_clear,                                                  password_not_clear

password_on_stage_index_ram_table:
	.BYTE 0 ;blizzardman
	.BYTE 1 ;windman
	.BYTE 3 ;plantman
	.BYTE 2 ;flameman
	.BYTE 1 ;yamatoman
	.BYTE 0 ;tomahawkman
	.BYTE 3 ;knightman
	.BYTE 2 ;centaurman

password_on_stage_flags_table:
	.BYTE 1 << 0 ;blizzardman
	.BYTE 1 << 0 ;windman
	.BYTE 1 << 0 ;plantman
	.BYTE 1 << 0 ;flameman
	.BYTE 1 << 1 ;yamatoman
	.BYTE 1 << 1 ;tomahawkman
	.BYTE 1 << 1 ;knightman
	.BYTE 1 << 1 ;centaurman

password_got_beat_plate_flags_table:
	.BYTE 1 << 0 ;blizzardman
	.BYTE 1 << 0 ;windman
	.BYTE 1 << 0 ;plantman
	.BYTE 1 << 0 ;flameman
	.BYTE 1 << 2 ;yamatoman
	.BYTE 1 << 2 ;tomahawkman
	.BYTE 1 << 2 ;knightman
	.BYTE 1 << 2 ;centaurman

stage_clear_black_screen_set_table:
	.BYTE $30
	.BYTE $31
	.BYTE $33
	.BYTE $32
	.BYTE $35
	.BYTE $34
	.BYTE $36
	.BYTE $37
