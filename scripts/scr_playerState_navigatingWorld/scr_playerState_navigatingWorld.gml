function scr_playerState_navigatingWorld(){
	
	if (current_item_equipped != noone) {
		
	} else {
		/*
		with (obj_base_game_object) {
			if (player_is_hovering_over_me and can_accept_input) {
				cursor_sprite = spr_cursor_interact;
			} else {
				cursor_sprite = spr_cursor_pointer;	
			}
		}
		
		
		var _objInst = instance_position(mouse_x, mouse_y, obj_base_game_object);
		if (_objInst != noone and _objInst.can_accept_input) {
			if (cursor_sprite != spr_cursor_interact) {
				cursor_sprite = spr_cursor_interact;
				show_debug_message(string(_objInst));
			}
		} else {
			cursor_sprite = spr_cursor_pointer;	
		}
		*/
	}
	
	
		if (mouse_check_button_pressed(mb_left)) { 
			
			var list = ds_list_create();
			var count = collision_point_list(mouse_x, mouse_y, obj_npc, false, true, list, false);
			    if (count > 0) {
			        var inst = list[| 0];
			        inst.has_been_clicked = true;
			    } 
					
			    ds_list_destroy(list);
			
			var _objInst = instance_position(mouse_x, mouse_y, all);
			if (_objInst != noone) {
				switch (_objInst.object_index) {
					case obj_entrance:
						if (_objInst.door_is_locked) {					
							if (current_item_equipped == obj_itemManager.item_list."Key") {
								_objInst.init_unlock = true;
								current_item_equipped.hasBeenUsed = true;
								current_item_equipped = noone;
								//cursor_sprite = spr_cursor_pointer;
							} else {
								
							}
						}
						
						break;
						
					case obj_item:
						_objInst.has_been_clicked = true;
						break;
						
					case obj_npc:
						_objInst.has_been_clicked = true;
						break;
						
				
					default:
						break;
				}
			}
		}
	


	if (input_check_pressed("inventory") and can_access_inventory) {
		obj_SFX_Manager.play_sfx(global.sfx_database.misc.enter_inventory, 1, false);
		global.previous_room = room;
		global.playerState = PLAYER_STATE.NAVIGATING_INVENTORY;
		obj_player.visible = false;
		current_item_equipped = noone;
		//cursor_sprite = spr_cursor_pointer;
		room_goto(room_inventoryScreen);
	}
	
	if ((mouse_check_button(mb_right) or input_check("charge_power")) and power_acquired and can_use_power) {
		if (sprite_index != spr_player_charging) {
			sprite_index = spr_player_charging;
		}
		if (mouse_check_button_pressed(mb_left)) {
			if (sprite_index != spr_player_using_power) {
				image_index = 0;
				sprite_index = spr_player_using_power;
				global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
				can_use_power = false;
				
				var list = ds_list_create();
			    var count = collision_point_list(mouse_x, mouse_y, obj_npc, false, true, list, false);
			    if (count > 0) {
			        var inst = list[| 0];
			        inst.has_been_marked_for_death = true;
			    }
			    ds_list_destroy(list);
				
				var new_line = [mouse_x, mouse_y, current_time + 2000]; // current_time is in milliseconds
				array_push(power_line_to_draw, new_line);
				
				
				alarm[11] = 5 * game_get_speed(gamespeed_fps);
			}
		}
	} 
	
	
	
	
}