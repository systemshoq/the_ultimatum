function scr_save_game(fileName){
	var _saveDataArray = array_create(0);
	
	// save current room 
	scr_save_room();
	
	// save player stats
	show_debug_message(global.inventory_options);
	global.gameData.item_inventory = global.inventory_options;
	global.gameData.save_room = room_get_name(room);
	array_push(_saveDataArray, global.gameData);
	//array_push(_saveDataArray, global.levelData);
	
	// save game
	var _fileName = fileName;
	var _json = json_stringify(_saveDataArray);
	var _buffer = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _json);
	buffer_save(_buffer, _fileName);
	buffer_delete(_buffer);
	
}