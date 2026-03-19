if (room == room_begin) {
	scr_set_music(music_main, room_speed * 1, 0);
} else if (room == room_emerge or room == room_forests_edge) {
	scr_set_music(music_against_all_odds, room_speed * 1, 0);	
} else if (room == room_oppressive_outskirts) {
	audio_sound_loop_start(music_a_real_shiver_far, 1);
	audio_sound_loop_end(music_a_real_shiver_far, 3);
	scr_set_music(music_a_real_shiver_far, room_speed * 1, 0);
} else if (room == room_foreboding_hallway) {
	scr_set_music(music_a_real_shiver_close, room_speed * 1, 0);
	/*
	audio_stop_sound(music_a_second_look);
	audio_sound_loop_start(music_a_real_shiver_far, 0);
	audio_sound_loop_end(music_a_real_shiver_far, 10);
	audio_play_sound(music_a_real_shiver_far, 100, true);
	*/
}
/*
switch (room) {
	case room_begin: 
		scr_set_music(music_main, room_speed * 1, 0);
	case room_emerge:
		scr_set_music(music_a_second_look, room_speed * 1, 0);
	default:
		break;
}