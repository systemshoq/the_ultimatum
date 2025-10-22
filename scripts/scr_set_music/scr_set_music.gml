function scr_set_music(_music, _fadeOutCurrentMusic = 0, _fadeInTime = 0){
	
	with(obj_Music_Manager) {
		target_music_asset = _music;
		music_fade_out_time = _fadeOutCurrentMusic;
		music_fade_in_time = _fadeInTime;
	}
}