if (room == room_inventoryScreen) {
		switch (current_item.itemName) {
			case "Key":
				sprite_index = spr_house_key;
				if (!current_item.hasBeenUsed) {
					image_speed = 1;
				} else {
					
					image_speed = 0;
				}
				break;
				
			case "Warning":
				sprite_index = spr_warning;
				break;
				
			default:
				break;
		}
	
	
	if (position_meeting(mouse_x, mouse_y, id)) {
	
		if (current_item.hasBeenUsed) {
			draw_text(itemDesc_x, itemDesc_y, current_item.descriptionAfterUse);
		} else {
			draw_text(itemDesc_x, itemDesc_y, current_item.descriptionBeforeUse);
		}
	}
	
	draw_self();
}
