// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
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
			_inst.current_local_stage_num = _roomStruct.npcData[i].current_stage_num
		}
		
}