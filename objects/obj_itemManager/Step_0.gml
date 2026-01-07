if (room == room_inventoryScreen) {
	
	if (!all_item_objs_created) {
		for (var i = 0; i <= 2; i++) {
			for (var j = 0; j <= 4; j++) {
				if (global.inventory_options[i, j] != pointer_null and global.inventory_options[i, j] != undefined) {
					var _itemInst = instance_create_layer(
						128 + 176 * global.inventory_options[i, j].currentMenuPosition,
						224 + 144 * global.inventory_options[i, j].currentMenuLevel,
						"Instances",
						obj_item_in_inventory,
					);
					_itemInst.sprite_index = global.inventory_options[i, j].sprite;
					
					// Get all item data from 
					_itemInst.item_data = global.inventory_options[i, j].item;
					ds_list_add(list_of_drawn_item_objs, _itemInst);
				}
			}
		}
		all_item_objs_created = true;
	}
	
	if (return_key) {
		menu_level = 0;
		position = 0;
		obj_player.visible = true;
		room_goto(global.previous_room);
		global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
		ds_list_clear(list_of_drawn_item_objs);
		all_item_objs_created = false;
	}
	
	
	return_key = keyboard_check_pressed(vk_tab);

	// NAVIGATE MENU 
	/*
	position += right_key - left_key;
	if position > 4 { position = 0 };
	if position < 0 { position = 4 };
	

	// relative to inventory layout, pressing down will count higher and move 
	// cursor down and up will count to lower numbers, while still moving cursor up
	if (down_key) {
		if (menu_level == 2) {
			menu_level = 0;
		} else {
			menu_level++;
		}
	} else if (up_key) {
		if (menu_level == 0) {
			menu_level = 2;
		} else {
			menu_level--;
		}
	}
	
	*/
	// SWAP PERMANENT_WEAPONs between inventory options and equipment_main
	/*if (select_key_main) {
		if (option[menu_level, position] == pointer_null) {
			if (global.equipment_main != pointer_null) {
				// set current item location in option array
				global.equipment_main.currentMenuLevel = menu_level;
				global.equipment_main.currentMenuPosition = position;
				
				// set current item 'equipped' value to false
				global.equipment_main.equipped = false;
				
				option[menu_level, position] = global.equipment_main;
				global.equipment_main = pointer_null;
			} else {option[menu_level, position] = global.equipment_main;}
		} else if (option[menu_level, position].itemType == ITEM_TYPE.PERMANENT_WEAPON) {
			
			
			if (global.equipment_main != pointer_null) {
				global.equipment_main.currentMenuLevel = menu_level;
				global.equipment_main.currentMenuPosition = position;
				global.equipment_main.equipped = false;
				
				var _temp = global.equipment_main;
				
				// set current item to item from inventory
				global.equipment_main = option[menu_level, position]; 
				
				option[menu_level, position] = _temp;
				// set new currnt item 'equipped' value to true
				global.equipment_main.equipped = true;
			} else {
				// set current item to item from inventory
				global.equipment_main = option[menu_level, position]; 
				option[menu_level, position] = pointer_null;
			}
			}
		
		// change hitbox to appropriate sprite
		if (global.equipment_main != pointer_null) {
			global.equipment_main_strength = global.equipment_main.strength;
			global.equipment_main_hitboxes[RIGHT] = global.equipment_main.mainWeaponRightHitbox;
			global.equipment_main_hitboxes[UP] = global.equipment_main.mainWeaponUpHitbox;
			global.equipment_main_hitboxes[DOWN] = global.equipment_main.mainWeaponDownHitbox;
			global.equipment_main_hitboxes[LEFT] = global.equipment_main.mainWeaponLeftHitbox;
		} else {
			global.equipment_main_hitboxes[RIGHT] = spr_ace_rightFist_HB;
			global.equipment_main_hitboxes[UP] = spr_ace_upFist_HB;
			global.equipment_main_hitboxes[DOWN] = spr_ace_downFist_HB;
			global.equipment_main_hitboxes[LEFT] = spr_ace_leftFist_HB;
		}
	}
	
		
	if (select_key_secondary) {
		if (option[menu_level, position] == pointer_null) {
			if (global.equipment_secondary != pointer_null) {
				// set current item location in option array
				global.equipment_secondary.currentMenuLevel = menu_level;
				global.equipment_secondary.currentMenuPosition = position;
				
				// set current item 'equipped' value to false
				global.equipment_secondary.equipped = false;
				
				option[menu_level, position] = global.equipment_secondary;
				global.equipment_secondary = pointer_null;
			} else {option[menu_level, position] = global.equipment_secondary;}
		} else if (option[menu_level, position].itemType == ITEM_TYPE.CONSUMABLE) {
			
			
			if (global.equipment_secondary != pointer_null) {
				global.equipment_secondary.currentMenuLevel = menu_level;
				global.equipment_secondary.currentMenuPosition = position;
				global.equipment_secondary.equipped = false;
				
				var _temp = global.equipment_secondary;
				
				// set current item to item from inventory
				global.equipment_secondary = option[menu_level, position]; 
				
				option[menu_level, position] = _temp;
				// set new currnt item 'equipped' value to true
				global.equipment_secondary.equipped = true;
			} else {
				// set current item to item from inventory
				global.equipment_secondary = option[menu_level, position]; 
				option[menu_level, position] = pointer_null;
			}
			}
		
		// change hitbox to appropriate sprite
		if (global.equipment_secondary != pointer_null) {
			global.equipment_secondary_strength = global.equipment_secondary.strength;
			global.equipment_secondary_hitboxes[RIGHT] = global.equipment_secondary.mainWeaponRightHitbox;
			global.equipment_secondary_hitboxes[UP] = global.equipment_secondary.mainWeaponUpHitbox;
			global.equipment_secondary_hitboxes[DOWN] = global.equipment_secondary.mainWeaponDownHitbox;
			global.equipment_secondary_hitboxes[LEFT] = global.equipment_secondary.mainWeaponLeftHitbox;
		} else {
			global.equipment_secondary_hitboxes[RIGHT] = spr_ace_rightFist_HB;
			global.equipment_secondary_hitboxes[UP] = spr_ace_upFist_HB;
			global.equipment_secondary_hitboxes[DOWN] = spr_ace_downFist_HB;
			global.equipment_secondary_hitboxes[LEFT] = spr_ace_leftFist_HB;
		}
	}
		*/
}
