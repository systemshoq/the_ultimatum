function scr_load_room(){
	var _roomStruct = 0;
		
		// get the correct struct for the room you are in
		switch (room) {
			case room_begin:
				_roomStruct = global.roomData.data_room_begin;
				break;
			case room_emerge:
				_roomStruct = global.roomData.data_room_emerge;
				break;
			case room_meeting_at_the_rock:
				_roomStruct = global.roomData.data_room_meeting_at_the_rock;
				break;
			case room_forests_edge:
				_roomStruct = global.roomData.data_room_forests_edge;
				break;
			case room_forests_edge_save:
				_roomStruct = global.roomData.data_room_forests_edge_save;
				break;
			case room_oppressive_outskirts:
				_roomStruct = global.roomData.data_room_oppressive_outskirts;
				break;
			case room_a_home:
				_roomStruct = global.roomData.data_room_a_home;
				break;
			default:
				break;
		}
		
		
		// Exit if _roomStruct is not a struct
		if (!is_struct(_roomStruct)) {exit;}
		
		// Set Tile Map
		var _tileMap = layer_tilemap_get_id("background_tiles");
		if (_tileMap != -1) {
			tilemap_tileset(_tileMap, _roomStruct.currentTileSet);
		}
		
		// ENTRANCES
		if (instance_exists(obj_entrance)) {instance_destroy(obj_entrance);}
		for (var i = 0; i < _roomStruct.entranceNum; i++) {
			var _inst = instance_create_layer(_roomStruct.entranceData[i].x, _roomStruct.entranceData[i].y, "Instances", obj_entrance); 
			_inst.image_xscale = _roomStruct.entranceData[i].image_xscale;
			_inst.image_yscale = _roomStruct.entranceData[i].image_yscale;
			_inst.init_unlock = _roomStruct.entranceData[i].init_unlock;
			_inst.door_is_locked = _roomStruct.entranceData[i].door_is_locked;
			_inst.target_room = _roomStruct.entranceData[i].target_room;
		}
		
		
		// ITEMS TO PICK UP
		if (instance_exists(obj_item)) {instance_destroy(obj_item);}
		for (var i = 0; i < _roomStruct.itemNum; i++) {
			var _inst = instance_create_layer(_roomStruct.itemData[i].x, _roomStruct.itemData[i].y, "Instances", obj_item); 
			_inst.current_item = _roomStruct.itemData[i].current_item;
		}
		
		
		// NPCs
		if (instance_exists(obj_npc)) {instance_destroy(obj_npc);}
		
		for (var i = 0; i < _roomStruct.npcNum; i++) {
			var _inst = instance_create_layer(_roomStruct.npcData[i].x, _roomStruct.npcData[i].y, "Instances", obj_npc); 
			_inst.text_id = _roomStruct.npcData[i].text_id;
			_inst.x = _roomStruct.npcData[i].x;
			_inst.y = _roomStruct.npcData[i].y;
			_inst.sprite_index = _roomStruct.npcData[i].sprite_index;
			_inst.image_speed = _roomStruct.npcData[i].image_speed;
			_inst.image_index = _roomStruct.npcData[i].image_index;
			_inst.current_local_stage_num = _roomStruct.npcData[i].current_stage_num;
			_inst.interaction_count = _roomStruct.npcData[i].interaction_count;
			_inst.has_been_warned = _roomStruct.npcData[i].has_been_warned;
			_inst.can_accept_input = _roomStruct.npcData[i].can_accept_input;
		}
	
		
}