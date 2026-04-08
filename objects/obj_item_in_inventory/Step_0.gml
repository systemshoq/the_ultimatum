// detect click on obj in inventory to "equip" it

if (position_meeting(mouse_x, mouse_y, id)) {
	if (mouse_check_button_pressed(mb_left)) { 
		if (current_item.hasBeenUsed) {
			// do nothing
		} else {
			var _itemManagerInst = instance_find(obj_itemManager, 0);
			_itemManagerInst.return_key = true;
		
			var _playerInst = instance_find(obj_player, 0);
			_playerInst.current_item_equipped = current_item;
			//cursor_sprite = _playerInst.current_item_equipped.sprite;
		}
	}
} 