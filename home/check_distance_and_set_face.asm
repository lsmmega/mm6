_check_distance_and_set_face:
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	STA aobject_toward, X
	JSR _set_object_toward
	RTS

_switch_toward:
	LDA aobject_toward, X
	EOR #%00001000
	STA aobject_toward, X
	LDA aobject_flag, X
	EOR #~objects_horizontal_reverse
	STA aobject_flag, X
	RTS
