//global.numberOfGems = 0;

global.gameData = {
	item_inventory : array_create(0),
	save_room : pointer_null,
}

global.roomData = {
	data_room_begin : 0,
	data_room_emerge : 0,
	data_room_meeting_at_the_rock : 0,
	data_room_forests_edge : 0,
	data_room_forests_edge_save : 0,
	data_room_oppressive_outskirts: 0, 
	data_room_a_home : 0,
	
}

global.gameProgress = {
	current_stage_num : 0,
	final_stage_num : 10,
	chapter_setUp_completed : false,
}
