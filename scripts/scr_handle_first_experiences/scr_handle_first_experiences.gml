function scr_handle_first_experiences(_currentRoom){
	switch (_currentRoom){
		case room_begin:
			//scr_create_textBox("begin", noone);
			obj_player.is_experiencing_for_the_first_time = false;
			break;
			
		default:
			break
	}
}