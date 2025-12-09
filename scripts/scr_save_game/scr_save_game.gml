function scr_save_game(){
	var _saveDataArray = array_create(0);
	
	// save current room 
	scr_save_room();
	
	// save player stats
	global.gameData.item_inventory = obj_itemManager;
	global.gameData.save_room = room;
	
	show_debug_message(global.gameData.item_inventory);
	
	array_push(_saveDataArray, global.gameData);
	//array_push(_saveDataArray, global.levelData);
	
	// save game
	var _fileName = "gameSaveData";
	var _json = json_stringify(_saveDataArray);
	show_debug_message(_json);
	var _buffer = buffer_create(string_byte_length(_json) + 1, buffer_fixed, 1);
	
	buffer_write(_buffer, buffer_string, _json);
	buffer_save(_buffer, _fileName);
	buffer_delete(_buffer);
	
}