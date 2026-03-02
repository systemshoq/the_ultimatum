if (room == room_init) {
	exit;
} else if (ds_list_find_index(list_of_rooms_visited, room) == -1) {
	scr_handle_first_experiences(room);
	is_experiencing_for_the_first_time = true;
	ds_list_add(list_of_rooms_visited, room);
}

switch (room) {
	case room_begin:
		// this reverts the player back to visible if the player is coming from the hanging note room
		obj_player.visible = true;	
	
		// first, check condition for first time experience per room
		if (story_progress == 10) {
			scr_create_textBox("begin_return", noone);
			story_progress += 0.01;
		}
		
		break;
		
	case room_hanging_note:
		obj_player.visible = false;
		break;
		
	case room_meeting_at_the_rock:
		obj_player.sprite_index = spr_player_shortArms;
		break;
		
	case room_a_home:
		obj_player.sprite_index = spr_player_shortArms;
		break;
	
	default:
		break;
}