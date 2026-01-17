function scr_itemAdd(_item, _type){
			switch (_type) {
				case ITEM_TYPE.COLLECTIBLE:
					global.inventory_options_length++;
					
					var _itemPlacedInOptions = false;
					
					for (var i = 0; i <= 2; i++) {
						for (var j = 0; j <= 4; j++) {
							if (global.inventory_options[i, j] == undefined 
							and _itemPlacedInOptions == false) {
								global.inventory_options[i, j] = _item;
								global.inventory_options[i, j].currentMenuLevel = i;
								global.inventory_options[i, j].currentMenuPosition = j;
								
								_itemPlacedInOptions = true;
								
								
								/*
								global.inventory_options[i, j].item = _item;
								global.inventory_options[i, j].currentMenuLevel = i;
								global.inventory_options[i, j].currentMenuPosition = j;
								*/
								
							}
						}
					}
					break;
					
				default:
					break;
				
				// adds actual item to inventory
				//array_push(global.inventory_options, _item);
				// array_push(obj_itemManager.inventory, _item);
				
				
				
					
			}
}