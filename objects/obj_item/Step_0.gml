if (current_item.acquired) {
	instance_destroy(id);
}

if (!item_sprite_set) {
	sprite_index = current_item.sprite;
}

if (position_meeting(mouse_x, mouse_y, id) and mouse_check_button_pressed(mb_left)) {
	if (current_item == obj_itemManager.item_list."Key") {
		scr_itemAdd(obj_itemManager.item_list."Warning", obj_itemManager.item_list."Warning".itemType);	
		scr_itemAdd(current_item, current_item.itemType);	
		obj_SFX_Manager.play_sfx(global.sfx_database.good_find, 1, false);
	}
	
	current_item.acquired = true;
	instance_destroy();
}