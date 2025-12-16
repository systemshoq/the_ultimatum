function scr_load_game(file_to_load){

	var _fileName = file_to_load;
	if (!file_exists(_fileName)) {exit;}
	
	// load previously saved data
	var _buffer = buffer_load(_fileName);
	var _json = buffer_read(_buffer, buffer_string);
	buffer_delete(_buffer);
	var _loadArray = json_parse(_json);
	
	// set in-game data to newly loaded data
	//global.statsData = array_get(_loadArray, 0);
	global.gameData = array_get(_loadArray, 0);
	
	
	// go to corrrect room
	
	var _loadRoom = asset_get_index(global.gameData.save_room);
	room_goto(room_init);
	room_goto(_loadRoom);
	
	global.inventory_options = global.gameData.item_inventory
	show_debug_message(global.inventory_options);
	
	// manually load room
	scr_load_room();
	
}