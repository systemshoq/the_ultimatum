function scr_playerState_noInventory(){
	game_end();
		if (room == room_testing) {
			global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
			obj_player.power_acquired = true;
			obj_player.can_use_power = true;
		}
		if (mouse_check_button_pressed(mb_left)) { 
			var _objInst = instance_position(mouse_x, mouse_y, all);
			if (_objInst != noone) {
				switch (_objInst.object_index) {
					case obj_entrance:
						if (current_item_equipped == obj_itemManager.item_list."Key") {
							_objInst.init_unlock = true;
							current_item_equipped.hasBeenUsed = true;
							current_item_equipped = noone;
							//cursor_sprite = spr_cursor_pointer;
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
}