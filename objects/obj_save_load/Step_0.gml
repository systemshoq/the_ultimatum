// XXXXXXXX NOT IN USE XXXXXXXXXXXXXXX

// Check for input to save / load 
//if (keyboard_check_pressed(ord("1"))) {scr_save_game();}
//if (keyboard_check_pressed(ord("0"))) {scr_load_game();}


// XXXXXXXX NOT IN USE XXXXXXXXXXXXXXX

//show_debug_message(global.gameProgress.current_stage_num);

switch (global.gameProgress.current_stage_num) {
	case 0:
		// Set up the chapter
		// Kahmji writes on wall, ends when player clicks npc
		//
		
		if (!global.gameProgress.chapter_setUp_completed) {
			global.playerState = PLAYER_STATE.NO_INVENTORY;
			global.gameProgress.chapter_setUp_completed = true;
		}
		
		var _kahmjiInst = instance_find(obj_npc, 0);
		if (_kahmjiInst != noone) {
			if (_kahmjiInst.text_id == "kahmji" and _kahmjiInst.progression_need_satisfied) {
				global.gameProgress.current_stage_num++;
				global.gameProgress.chapter_setUp_completed = false;
			}
		}
		
		break;
		
////////////////////////////////////////////////////////////////////////////////////

	case 1:
		// Set up the chapter
		// Door is locked and player must equip key to unlock door and progress
		//
		
		if (!global.gameProgress.chapter_setUp_completed) {
			
			global.gameProgress.chapter_setUp_completed = true;
		}
		
		with (obj_entrance) {
			if (target_room == room_emerge and progression_need_satisfied) {
				global.gameProgress.current_stage_num++;
				global.gameProgress.chapter_setUp_completed = false;
			}
		}
		
		break;
		
////////////////////////////////////////////////////////////////////////////////////
		
	case 2:
		
		break;
		
	default:
		break;
}

	/*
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