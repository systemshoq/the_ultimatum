function scr_playerState_navigatingWorld(){
	// Change cursor when hovering over obviously interactive object
	if (position_meeting(mouse_x, mouse_y, obj_base_game_object)) {
		cursor_sprite = spr_cursor_back;
	} else {
		cursor_sprite = spr_cursor_pointer;
	}
	
	
	if (input_check_pressed("inventory")) {
		global.previous_room = room;
		global.playerState = PLAYER_STATE.NAVIGATING_INVENTORY;
		obj_player.visible = false;
		inventory_key = false;
		room_goto(room_inventoryScreen);
	}
}