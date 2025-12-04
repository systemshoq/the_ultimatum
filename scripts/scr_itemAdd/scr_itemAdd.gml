function scr_itemAdd(_item, _type){
			switch (_type) {
			case ITEM_TYPE.COLLECTIBLE:
				obj_itemManager.inventory_options_length++;
			
				// adds actual item to inventory
				array_push(obj_itemManager.item_inventory, _item);
				// array_push(obj_itemManager.inventory, _item);
				
				
				
				var _itemPlacedInOptions = false;
				for (var i = 0; i <= 2; i++) {
					for (var j = 0; j <= 4; j++) {
						
						
						if (obj_itemManager.inventory_options[i, j] == pointer_null 
						and _itemPlacedInOptions == false) {
							obj_itemManager.inventory_options[i, j] = _item;
							obj_itemManager.inventory_options[i, j].currentMenuLevel = i;
							obj_itemManager.inventory_options[i, j].currentMenuPosition = j;
							
							_itemPlacedInOptions = true;
						}
					}
				}
				break;
		}
}