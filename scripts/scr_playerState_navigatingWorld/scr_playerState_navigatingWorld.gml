function scr_playerState_navigatingWorld(){
	if (current_item_equipped != noone) {
		switch (current_item_equipped) {
			case "Key": 
				cursor_sprite = spr_house_key;
				break;
				
			default:
				break;	
		}	
		
		if (mouse_check_button_pressed(mb_left)) { 
			var _objInst = instance_position(mouse_x, mouse_y, all);
			if (_objInst != noone) {
				switch (_objInst.object_index) {
					case obj_entrance:
						_objInst.init_unlock = true;
						current_item_equipped.hasBeenUsed = true;
						current_item_equipped = noone;
						cursor_sprite = spr_cursor_pointer;
						break;
				
					default:
						break;
				}
			}
		}
	}


	if (input_check_pressed("inventory")) {
		obj_SFX_Manager.play_sfx(global.sfx_database.enter_inventory, 1, false);
		global.previous_room = room;
		global.playerState = PLAYER_STATE.NAVIGATING_INVENTORY;
		obj_player.visible = false;
		current_item_equipped = noone;
		cursor_sprite = spr_cursor_pointer;
		room_goto(room_inventoryScreen);
	}
}