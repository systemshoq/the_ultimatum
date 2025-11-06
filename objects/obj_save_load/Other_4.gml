/*

Each room will share the same initial check for the first time visit.
After that, there will be unique checks for each room to verify if
correct progress has been made.

*/

switch (room) {
	case room_begin:
		current_room_chapters_completed = global.progressPerRoom_struct._room_begin.chapters_completed;
		break;
	
	case room_emerge:
		current_room_chapters_completed = global.progressPerRoom_struct._room_emerge.chapters_completed;
		break;
	
	case room_forests_edge:
		current_room_chapters_completed = global.progressPerRoom_struct._room_forestsEdge.chapters_completed;
		break;
	
	case room_oppressive_outskirts:
		current_room_chapters_completed = global.progressPerRoom_struct._room_oppressiveOutskirts.chapters_completed;
		break;
	
	case room_a_home:
		current_room_chapters_completed = global.progressPerRoom_struct._room_aHome.chapters_completed;
		break;
	
	default:
		break;
}

if (current_room_chapters_completed == 0) {
	current_room_chapters_completed++;
}