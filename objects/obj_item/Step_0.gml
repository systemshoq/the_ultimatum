if (current_item.acquired) {
	instance_destroy(id);
}

if (!item_sprite_set) {
	sprite_index = current_item.sprite;
}

if (position_meeting(mouse_x, mouse_y, id)) {
	scr_itemAdd(current_item, current_item.itemType);	
	current_item.acquired = true;
	instance_destroy();
}