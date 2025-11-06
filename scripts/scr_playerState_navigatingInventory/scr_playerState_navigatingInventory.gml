function scr_playerState_navigatingInventory(){
	// Change cursor when hovering over obviously interactive object
	if (position_meeting(mouse_x, mouse_y, obj_base_game_object)) {
		cursor_sprite = spr_cursor_back;
	} else {
		cursor_sprite = spr_cursor_pointer;
	}
	
	/*     Input in these instances controlled by obj_itemManager     */
}