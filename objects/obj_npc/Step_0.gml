switch (text_id) {
		case "kahmji":
			if (current_local_stage_num == global.gameProgress.current_stage_num) {
				// do nothing
			} else {
				switch (global.gameProgress.current_stage_num) {
					case 1:
						sprite_index = spr_kahmji;
						current_local_stage_num = global.gameProgress.current_stage_num;
						break;
					case 2:
						current_local_stage_num = global.gameProgress.current_stage_num;
						break;
					default:
						break;
				}
			}
			
			show_debug_message(current_local_stage_num);
			switch (current_local_stage_num) {
				case 0:
					// initializing case
					
					break;
					
				case 1:
					if (obj_player.can_accept_input and position_meeting(mouse_x, mouse_y, id)) {
						if (mouse_check_button_pressed(mb_left) and can_accept_input) { 
							sprite_index = spr_kahmji_disappear;
							image_index = 0;
							animation_still_playing = true;
							can_accept_input = false;
						}
					} 
					if (image_index >= 21 and animation_still_playing) {
						image_speed = 0;
						animation_still_playing = false;
						global.gameProgress.current_stage_num++;
					}
					/*if (scr_animation_end()) {
						image_speed = 0;	
		
					}*/
					break;
					
				case 2:
					if (obj_player.can_accept_input and position_meeting(mouse_x, mouse_y, id)) {
						if (mouse_check_button_pressed(mb_left) and can_accept_input) { 
							sprite_index = spr_kahmji_disappear;
							animation_still_playing = true;
							can_accept_input = false;
						}
					} 
					break;
					
				default:
					break;
			}
			break;
	
	
	
	
	
		default: 
			break;
	}

