function scr_save_room(){

		//get individual count for each obj that needs to be saved
		var _playerNum = instance_number(obj_player);
		var _itemNum = instance_number(obj_item);
		var _npcNum = instance_number(obj_npc);
		var _entranceNum = instance_number(obj_entrance);
		var _tileMap = layer_tilemap_get_id("background_tiles");
		var _tileSet = tilemap_get_tileset(_tileMap);
		
		var _roomStruct = {
			playerNum : _playerNum,
			playerData : array_create(_playerNum),
			itemNum : _itemNum,
			itemData : array_create(_itemNum),
			npcNum : _npcNum,
			npcData : array_create(_npcNum),
			entranceNum : _entranceNum,
			entranceData : array_create(_entranceNum),
			currentTileSet : _tileSet,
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
		
		//entrances
		for (var i = 0; i < _entranceNum; i++) {
			var _inst = instance_find(obj_entrance, i);
			_roomStruct.entranceData[i] = {
				x : _inst.x,
				y : _inst.y,
				image_xscale : _inst.image_xscale,
				image_yscale : _inst.image_yscale,
				init_unlock : _inst.init_unlock,
				door_is_locked : _inst.door_is_locked,
				target_room : _inst.target_room,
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
				interaction_count : _inst.interaction_count,
				has_been_warned : _inst.has_been_warned,
				can_accept_input : _inst.can_accept_input,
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
			case room_meeting_at_the_rock:
				global.roomData.data_room_meeting_at_the_rock = _roomStruct;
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
				break;
		}
		

}