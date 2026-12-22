_check_distance_and_set_face:
	JSR _check_object_face_to_megaman
	LDA z:zbankswitch_index
	STA aobject_toward, X
	JSR _set_object_toward
	RTS
