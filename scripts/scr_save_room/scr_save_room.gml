function scr_save_room(){

		//get individual count for each obj that needs to be saved
		var _playerNum = instance_number(obj_player);
		var _itemNum = instance_number(obj_item);
		var _npcNum = instance_number(obj_npc);
		
		var _roomStruct = {
			playerNum : _playerNum,
			playerData : array_create(_playerNum),
			itemNum : _itemNum,
			itemData : array_create(_itemNum),
			npcNum : _npcNum,
			npcData : array_create(_npcNum),
		}
		
		//get the data from the objects to be saved
		
		//player
		for (var i = 0; i < _playerNum; i++) {
			var _inst = instance_find(obj_player, i);
			
			_roomStruct.playerData[i] = {
				x : _inst.x,
				y : _inst.y,
			}
		}
		
		
		//items to pick up
		for (var i = 0; i < _itemNum; i++) {
			var _inst = instance_find(obj_item, i);
	
			_roomStruct.itemData[i] = {
				x : _inst.x,
				y : _inst.y,
				current_item : _inst.current_item,
			}
			
			//_roomStruct.itemsData[i].lastAlarmTime = _inst.alarm[ _roomStruct.itemsData[i].lastAlarmStage ];
			
		}
		
		
		//NPCs 
		for (var i = 0; i < _npcNum; i++) {
			var _inst = instance_find(obj_npc, i);
	
			_roomStruct.npcData[i] = {
				text_id : _inst.text_id,
				x : _inst.x,
				y : _inst.y,
				sprite_index : _inst.sprite_index,
				image_speed : _inst.image_speed,
				image_index : _inst.image_index,
				current_stage_num : _inst.current_local_stage_num,
			}
			
			//_roomStruct.itemsData[i].lastAlarmTime = _inst.alarm[ _roomStruct.itemsData[i].lastAlarmStage ];
			
		}
		
		
		// Store the room-specific struct in the global.levelData's variable
		// meant for that level
		switch (room) {
			case room_begin:
				global.roomData.data_room_begin = _roomStruct;
				break;
			case room_emerge:
				global.roomData.data_room_emerge = _roomStruct;
				break;
			case room_forests_edge:
				global.roomData.data_room_forests_edge = _roomStruct;
				break;
			case room_forests_edge_save:
				global.roomData.data_room_forests_edge_save = _roomStruct;
				break;
			case room_oppressive_outskirts:
				global.roomData.data_room_oppressive_outskirts = _roomStruct;
				break;
			case room_a_home:
				global.roomData.data_room_a_home = _roomStruct;
		}
		

}