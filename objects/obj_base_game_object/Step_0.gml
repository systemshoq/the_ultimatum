
if position_meeting(mouse_x, mouse_y, id) {
	// set cursor correctly when hovering over interactive game object
	if (game_obj_type == OBJ_TYPE.DOOR) {
		cursor_sprite = spr_cursor_back;
	}
	
	if (mouse_check_button_pressed(mb_left) and can_accept_input and is_unlocked) { 
		can_accept_input = false;	
		//alarm[0] = room_speed * audio_sound_length(sound_interaction);
		
		switch (game_obj_type) {
			case OBJ_TYPE.DOOR:
				if (turnBack_bool) {
					cursor_sprite = spr_cursor_back;
				} else {
					room = target_room;
					cursor_sprite = spr_cursor_pointer;
				}
				
				break;
			default:
				break;
		}
	}
} else {
	cursor_sprite = spr_cursor_pointer;
}
