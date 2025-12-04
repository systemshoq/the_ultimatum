function scr_load_game(){
	/*
	var _fileName = "gameSaveData";
	if (!file_exists(_fileName)) {exit;}
	
	// load previously saved data
	var _buffer = buffer_load(_fileName);
	var _json = buffer_read(_buffer, buffer_string);
	buffer_delete(_buffer);
	var _loadArray = json_parse(_json);
	
	// set in-game data to newly loaded data
	global.statsData = array_get(_loadArray, 0);
	global.levelData = array_get(_loadArray, 1);
	
	global.gems = global.statsData.gems;
	global.item_inventory = global.statsData.item_inventory;
	
	
	
	
	// go to corrrect room
	var _loadRoom = global.statsData.save_lastRoomVisited;
	room_goto(_loadRoom);
	
	
	//if (instance_exists(obj_ace)) {instance_destroy(obj_ace);}
	//instance_create_layer(global.statsData.save_lastPos_x, global.statsData.save_lastPos_y, "Instances", obj_ace);
	obj_ace.x = global.statsData.save_lastEntranceUsed.x
	obj_ace.y = global.statsData.save_lastEntranceUsed.y;
	
	
	
	// manually load room
	scr_load_room();
	

	
	
	obj_SaveLoad.isLoadingGame = false;
	*/
}