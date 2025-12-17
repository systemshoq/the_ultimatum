function scr_playerState_navigatingWorld(){
	// Change cursor when hovering over obviously interactive object (door, item, npc)

	

	if (input_check_pressed("inventory")) {
		global.previous_room = room;
		global.playerState = PLAYER_STATE.NAVIGATING_INVENTORY;
		obj_player.visible = false;
		room_goto(room_inventoryScreen);
	}
}