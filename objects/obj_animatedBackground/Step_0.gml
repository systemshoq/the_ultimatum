switch (sprite_index) {
	case spr_distant_flying_birds:
		x -= base_speed;
		break;
		
	case spr_hanging_key:
		for (var i = 0; i <= 2; i++) {
			for (var j = 0; j <= 4; j++) {	
				if (global.inventory_options[i, j] == undefined) {
					// do nothing
				} else if (global.inventory_options[i, j].sprite == spr_house_key_large) {
					instance_destroy();
				}
			}
		}
		break;
		
	case spr_bugNet_overlay:
		
		break;
		
	/*case spr_area_begin_warningAcquired_animation:
		if (global.gameProgress.current_stage_num == 1 and !has_been_used and obj_itemManager.item_list."Key".acquired) {
			image_speed = 1;
			visible = true;
			has_been_used = true;
		}
		
		if (image_index >= 7) {
			var layer_id = layer_get_id("background_tiles");
			var tilemap = layer_tilemap_get_id(layer_id);
			tilemap_tileset(tilemap, ts_area_begin_warningAcquired_doorClosed);
			instance_destroy();
		}
		break;
		*/
	
	default: 
		break;
}
