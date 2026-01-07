if (room == room_inventoryScreen) {
	switch (item_data.itemName) {
		case "Gold Key":
			if (!item_data.hasBeenUsed) {
				sprite_index = spr_house_key;
			} else {
				image_speed = 0;
			}
			break;
		default:
			break;
	}
	
	draw_self();
}