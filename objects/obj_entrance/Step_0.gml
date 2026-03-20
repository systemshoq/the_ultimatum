if (target_room == room_hanging_note) {
	if (obj_itemManager.item_list."Key".acquired) {	
		instance_destroy();
	}
}





if (init_unlock and door_is_locked) {
	switch (room) {
		case room_begin:
			var _tileMap = layer_tilemap_get_id("background_tiles");
			if (_tileMap != -1) {
				tilemap_tileset(_tileMap, ts_area_begin_warningAcquired_doorOpen);
				obj_SFX_Manager.play_sfx(global.sfx_database.misc.door_open, 1, false);
			}
			door_is_locked = false;
			progression_need_satisfied = true;
	
		default:
			break
	}
	
}
	
if (mouse_check_button_pressed(mb_left) 
	and position_meeting(mouse_x, mouse_y, id) 
	and global.playerState != PLAYER_STATE.NOT_ACCEPTING_INPUT
	and global.playerState != PLAYER_STATE.NO_INVENTORY) { 
		if (!door_is_locked) {
			global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
			global.isPerformingTransition = true;
			var _playerInst = instance_find(obj_player, 0);
			_playerInst.current_item_equipped = noone;
			cursor_sprite = spr_cursor_pointer;
			
			if (room == room_hanging_note and obj_itemManager.item_list."Key".acquired) {
				obj_SFX_Manager.play_sfx(global.sfx_database.misc.paper_tear, 1, false);
			}
			
			room = target_room;
		} 
}



/*
if (room == room_begin) {
	if (init_unlock and door_is_locked) {
		var _tileMap = layer_tilemap_get_id("background_tiles");
		if (_tileMap != -1) {
			tilemap_tileset(_tileMap, ts_area_begin_door_open);
		}
		door_is_locked = false;
	}
	
	if (mouse_check_button_pressed(mb_left) and position_meeting(mouse_x, mouse_y, id) and global.playerState != PLAYER_STATE.NOT_ACCEPTING_INPUT) { 
		if (init_unlock and !door_is_locked) {
			global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
			global.isPerformingTransition = true;
			global.transitionHasEnded = false;
			room = target_room;
		} 
	}
	
} else if (global.playerState != PLAYER_STATE.NOT_ACCEPTING_INPUT and position_meeting(mouse_x, mouse_y, id)) {
	if (mouse_check_button_pressed(mb_left) and can_accept_input and !door_is_locked) { 
		global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
		global.isPerformingTransition = true;
		global.transitionHasEnded = false;
		room = target_room;
	}
} 


