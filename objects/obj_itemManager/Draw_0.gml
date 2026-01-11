draw_set_font(global.font_main);

switch (room) {
		case room_inventoryScreen: 
			/*
			for (var i = 0; i <= 2; i++) {
				for (var j = 0; j <= 4; j++) {
					if (global.inventory_options[i, j] != pointer_null and global.inventory_options[i, j] != undefined) {
						if ( j == 0 and i == 0) {
							draw_sprite(global.inventory_options[i, j].sprite, 0, 128 + 176 * global.inventory_options[i, j].currentMenuPosition, 224 + 144 * global.inventory_options[i, j].currentMenuLevel);
						//draw everything else in the row
						} else  {
							draw_sprite(global.inventory_options[i, j].sprite, 0, 128 + 176 * global.inventory_options[i, j].currentMenuPosition, 224 + separationBetweenItems * global.inventory_options[i, j].currentMenuLevel);
						}
					}
				} 
			}
			*/
			// draw underline cursor
			//draw_sprite(spr_currentItemHighlight, image_index, 128 + (176 * position), 224 + (144 * menu_level));

			
			
	

			// this allows the text to be drawn with scale values set for sizing
			// drawing item description
			//draw_text_transformed(_xx + _sep * i, _yy + 16, inventory[i].name, 0.5, 0.5, 0);
	
	
			// draw text for individual item description display
			
			/*
			if (global.inventory_options_length != 0) {
				if (global.inventory_options[menu_level, position] != pointer_null and global.inventory_options[menu_level, position] != undefined and global.inventory_options[menu_level, position].equipped == false) {
					if (global.inventory_options[menu_level, position].hasBeenUsed) {
							draw_text(itemDesc_x, itemDesc_y, global.inventory_options[menu_level, position].descriptionAfterUse);
					} else {
						draw_text(itemDesc_x, itemDesc_y, global.inventory_options[menu_level, position].descriptionBeforeUse);
					}
				/*switch (global.inventory_options[menu_level, position.itemName]) {
						case "Key":
							break;
						default:
							break;
					}
				}
			}
			break;*/
			
	
			
			/*
		case room_inventoryScreen_2: 
			for (var i = 0; i <= 2; i++) {
				for (var j = 0; j <= 4; j++) {
					if (option_collectible[i, j] != pointer_null) {
						if ( j == 0 and i == 0) {
							draw_sprite(option_collectible[i, j].sprite, 0, _xx + _sep * option_collectible[i, j].currentMenuPosition, _yy + _sep * option_collectible[i, j].currentMenuLevel);
					
						} else  {
							draw_sprite(option_collectible[i, j].sprite, 0, _xx + _sep * option_collectible[i, j].currentMenuPosition, _yy + separationBetweenItems * option_collectible[i, j].currentMenuLevel);
				
						}
					}
				} 
			}
	

		
			if (options_collectible_length != 0) {
				if (option_collectible[menu_level, position] != pointer_null and option_collectible[menu_level, position].equipped == false) {
					draw_text(itemDesc_x + x_border, itemDesc_y + y_border, option_collectible[menu_level, position].description);
				}
			}
	
			// draw underline cursor
			draw_sprite(spr_currentItemHighlight, image_index, 21 + (32 * position), UI_HEIGHT + 6 + (menu_level * 28));
	
	
			
			break;
		case room_inventoryScreen_3: 
			// draw underline cursor
			draw_sprite(spr_currentItemHighlight, image_index, 21 + (32 * position), UI_HEIGHT + 6 + (menu_level * 28));
			break;
			*/
		default: break;
	}
