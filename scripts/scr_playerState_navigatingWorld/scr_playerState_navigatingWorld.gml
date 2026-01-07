function scr_playerState_navigatingWorld(){
	if (current_item_equipped != noone) {
		switch (current_item_equipped) {
			case spr_house_key: 
				cursor_sprite = spr_house_key;
				break;
				
			default:
				break;	
		}	
		
		if (mouse_check_button_pressed(mb_left)) { 
			var _objInst = instance_position(mouse_x, mouse_y, all);
			
			switch (_objInst.object_index) {
				case obj_entrance:
					_objInst.init_unlock = true;
					current_item_equipped = noone;
					cursor_sprite = spr_cursor_pointer;
					
					
					break;
				
				case noone: 
					cursor_sprite = spr_cursor_pointer;
					break;
				
				default:
					break;
			}
		}
		/*
		if (position_meeting(mouse_x, mouse_y, id)) {
			
		} 
		*/
	}

	if (input_check_pressed("inventory")) {
		global.previous_room = room;
		global.playerState = PLAYER_STATE.NAVIGATING_INVENTORY;
		obj_player.visible = false;
		room_goto(room_inventoryScreen);
	}
}