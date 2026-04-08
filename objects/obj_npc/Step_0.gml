//show_debug_message(global.gameProgress.current_stage_num);
event_inherited();
switch (text_id) {
		case "kahmji_test":
			if (!npc_setUp_completed) {
				sprite_index = spr_kahmji_back_and_forth;
				npc_setUp_completed = true;
			}
			if (has_been_marked_for_death and !is_dying) {
				image_speed = 0
				movement_speed = movement_speed / 5;
				
				is_dying = true;
			}
			if (is_dying) {
				if (image_alpha - 0.03 > 0) {
					image_alpha -= 0.03;
				} else {
					instance_destroy();
				}	
			}
			
			switch (movement_direction) {
				case DIRECTION.MV_RIGHT:
					if ( x + movement_speed < camera_get_view_width(view_camera[0])) {
						
						x += movement_speed;
					} else {
						movement_direction = DIRECTION.MV_LEFT;
					}
					break;
					
				case DIRECTION.MV_LEFT:
					if (x - 10 > 0) {
						x -= movement_speed;
					} else {
						movement_direction = DIRECTION.MV_RIGHT;	
					}
					break;
					
				default:
					break;
			}
			break;
	
		case "kahmji":
			if (has_been_warned) {
				// do some shite
			} else { 
				switch (global.gameProgress.current_stage_num) {
					case 0: 
						if (!npc_setUp_completed) {
							sprite_index = spr_kahmji;
							audio_play_sound(global.sfx_database.kahmji.writing, 1, true);
							npc_setUp_completed = true;
						}
						if (position_meeting(mouse_x, mouse_y, id) and has_been_clicked) { 
							sprite_index = spr_kahmji_disappear;
							audio_stop_sound(global.sfx_database.kahmji.writing);
							image_index = 0;
							animation_still_playing = true;
							can_accept_input = false;
							has_been_clicked = false;
							global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
						}
						
						if (image_index >= 21 and animation_still_playing) {
							with (obj_entrance) {
								if (target_room == room_hanging_note or target_room == room_emerge) {
									can_accept_input = true;
								}
							}
							image_speed = 0;
							animation_still_playing = false;
							global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
							progression_need_satisfied = true;
							npc_setUp_completed = false;
							can_accept_input = false;
							
						}
						break;
					
					default:
						break;
				}
			}
			break;
			
		case "the disgusting brothers":
			
				switch (global.gameProgress.current_stage_num) {
					case 0:
						break;
				
					case 2: 
						if (!npc_setUp_completed) {
							switch (room) {
								case room_emerge:
									sprite_index = spr_bill;
									break;
							
								case room_meeting_at_the_rock:
									sprite_index = spr_disgustingBros_pettingRock;
									current_possible_passiveVox = global.vox_database.the_disgusting_brothers.passive_vox;
									current_possible_activeVox = global.vox_database.test.test_vox;
									break;
							
								default: 
									break;
							}
							npc_setUp_completed = true;
						}
					
						switch (room) {
								case room_emerge:
									if (position_meeting(mouse_x, mouse_y, id) and has_been_clicked) {
										global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
										global.isPerformingTransition = true;
										//global.transitionHasEnded = false;
										room = room_meeting_at_the_rock;
									}
									break;
							
								case room_meeting_at_the_rock:
									if (irandom(4) == 1 and !is_giving_vox) {
										scr_set_vox(current_possible_passiveVox[irandom(4)]);
										is_giving_vox = true;
										time_between_vox = 5;
									}
									if (time_between_vox > 0) {
										time_between_vox -= delta_time / 1000000;
									} else if (time_between_vox <= 0) {
										is_giving_vox = false;
										time_between_vox = 0;
									}
									if (has_been_clicked and !is_playing_active_vox) {
										if (!audio_is_playing(current_possible_activeVox[interaction_count])) {
											audio_stop_sound(obj_VOX_Manager.vox_asset);
											scr_set_vox(current_possible_activeVox[interaction_count]);
											is_playing_active_vox = true;
										} 
										has_been_clicked = false;
									}
									if (!audio_is_playing(current_possible_activeVox[interaction_count]) and is_playing_active_vox) {
										if (interaction_count + 1 >= array_length(current_possible_activeVox)) {
											// do not increment
										} else {interaction_count++;}
										is_playing_active_vox = false;
									}
								
								
									break;
							
								default: 
									break;
							}
					
						break;
					
					default:
						break;
				}
			
			
			break;
			
		case "farley":
			if (has_been_warned) {
				if (image_index >= 20 and animation_still_playing) {
					image_speed = 0;
					image_index = 20;
					global.playerState = PLAYER_STATE.NAVIGATING_WORLD;	
					animation_still_playing = false;
				}
			} else {
				if (!npc_setUp_completed) {
					sprite_index = spr_farley_first_meeting;
					npc_setUp_completed = true;
				}
				// deal with player clicks
				if (position_meeting(mouse_x, mouse_y, id) and global.playerState == PLAYER_STATE.NAVIGATING_WORLD and has_been_clicked) {
					
					
					if (obj_player.current_item_equipped == obj_itemManager.item_list."Warning") { 
						with (obj_entrance) {
							door_is_locked = false;	
						}
						obj_player.current_item_equipped = noone;
						//cursor_sprite = spr_cursor_pointer;
						has_been_warned = true;
						current_playing_sfx = audio_play_sound(global.sfx_database.farley.warned, 1, false);
						sprite_index = spr_farley_warned;
						image_index = 0;
						animation_still_playing = true;
						can_accept_input = false;
						global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
					} else {
						current_playing_sfx = audio_play_sound(global.sfx_database.farley.denial_sfx[irandom(3)], 1, false);
						sprite_index = spr_farley_access_denied;
						image_index = 0;
						animation_still_playing = true;
						can_accept_input = false;
						global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
					}
					
					has_been_clicked = false;
					
				}
				
				if (image_index >= 30 and animation_still_playing and !has_been_warned) {
					sprite_index = spr_farley_first_meeting;
					global.playerState = PLAYER_STATE.NAVIGATING_WORLD;	
					animation_still_playing = false;
					audio_stop_sound(current_playing_sfx);
				}
			}
			break;
			
		case "sin":
			if (!npc_setUp_completed) {
				sprite_index = spr_sin_idle;
				npc_setUp_completed = true;
			}
			
			if (position_meeting(mouse_x, mouse_y, id) and global.playerState == PLAYER_STATE.NAVIGATING_WORLD and has_been_clicked) {
				with (obj_player) {
					power_acquired = true;
				}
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

