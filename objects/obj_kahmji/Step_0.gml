if (current_local_stage_num == global.gameProgress.current_stage_num) {
	// do nothing
} else {
	switch (global.gameProgress.current_stage_num) {
		case 0:
			sprite_index = spr_kahmji;
			current_local_stage_num = global.gameProgress.current_stage_num;
			break;
		default:
			break;
	}
}


switch (current_local_stage_num) {
	case 0:
		if (obj_player.can_accept_input and position_meeting(mouse_x, mouse_y, id)) {
			if (mouse_check_button_pressed(mb_left) and can_accept_input and is_unlocked) { 
				sprite_index = spr_kahmji_disappear;
				animation_still_playing = true;
				can_accept_input = false;
			}
		} 
		if (image_index >= 21 and animation_still_playing) {
			image_speed = 0;
			animation_still_playing = false;
		}
		/*if (scr_animation_end()) {
			image_speed = 0;	
		
		}*/
		break;
	default:
		break;
}