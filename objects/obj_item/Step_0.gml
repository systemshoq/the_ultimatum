if (current_item.acquired) {
	instance_destroy(id);
}

if (!item_sprite_set) {
	sprite_index = current_item.sprite;
}

if (has_been_clicked) {
	
	if (current_item == obj_itemManager.item_list."Key") {
		scr_itemAdd(obj_itemManager.item_list."Warning", obj_itemManager.item_list."Warning".itemType);	
		scr_itemAdd(current_item, current_item.itemType);	
		obj_SFX_Manager.play_sfx(global.sfx_database.misc.good_find, 1, false);
		obj_Sequence_Manager.seq_to_add = seq_warning_note;
	}
	
	current_item.acquired = true;
	instance_destroy();
}