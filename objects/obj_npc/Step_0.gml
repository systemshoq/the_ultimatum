switch (text_id) {
		case "kahmji":
			switch (global.gameProgress.current_stage_num) {
				case 0: 
					if (!npc_setUp_completed) {
						sprite_index = spr_kahmji;
						npc_setUp_completed = true;
					}
					if (position_meeting(mouse_x, mouse_y, id) and global.playerState == PLAYER_STATE.NO_INVENTORY and mouse_check_button_pressed(mb_left)) { 
						sprite_index = spr_kahmji_disappear;
						image_index = 0;
						animation_still_playing = true;
						can_accept_input = false;
						global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
					}
					if (image_index >= 21 and animation_still_playing) {
						image_speed = 0;
						animation_still_playing = false;
						//global.gameProgress.current_stage_num++;
						global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
						progression_need_satisfied = true;
						npc_setUp_completed = false;
					}
					break;
					
				default:
					break;
			}
			break;
			
		case "bill":
			switch (global.gameProgress.current_stage_num) {
				case 0:
					break;
				
				case 1: 
					if (!npc_setUp_completed) {
						sprite_index = spr_bill;
						npc_setUp_completed = true;
					}
					if (position_meeting(mouse_x, mouse_y, id) and mouse_check_button_pressed(mb_left)) {
						global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
						global.isPerformingTransition = true;
						global.transitionHasEnded = false;
						room = room_meeting_at_the_rock;
					}
					break;
					
				default:
					break;
			}
			break;
		
		default: 
			break;
}
		
		/*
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
			
			switch (current_local_stage_num) {
				case 0:
					// initializing case
					
					break;
					
				case 1:
					if (obj_player.can_accept_input and position_meeting(mouse_x, mouse_y, id)) {
						if (position_meeting(mouse_x, mouse_y, id) and mouse_check_button_pressed(mb_left)) { 
							sprite_index = spr_kahmji_disappear;
							image_index = 0;
							animation_still_playing = true;
							can_accept_input = false;
							global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
						}
					} 
					if (image_index >= 21 and animation_still_playing) {
						image_speed = 0;
						animation_still_playing = false;
						global.gameProgress.current_stage_num++;
						global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
					}
					break;
					
				case 2:
					/*if (obj_player.can_accept_input and position_meeting(mouse_x, mouse_y, id)) {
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
				
			
	
		
	}

