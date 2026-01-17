var _finalVolume = global.music_volume * global.master_volume;

// Play target music -------------------------------
/*if (room == room_oppressive_outskirts) {
	audio_stop_sound(music_a_second_look);
	audio_stop_sound(music_a_real_shiver_close)
	audio_play_sound(music_a_real_shiver_far, 4, true)
} else if (room == room_a_home) {
	audio_stop_sound(music_a_second_look);
	audio_stop_sound(music_a_real_shiver_far)
	audio_play_sound(music_a_real_shiver_close, 4, true)
} else 
*/
if (music_asset != target_music_asset) {
	
	// fade out previous music
	if (audio_is_playing(music_instance)) {
		// add music instance to array of music to fade out
		array_push(music_fade_out_instances, music_instance);
		// add music instance's starting volume to array of volumes
		array_push(music_fade_out_instances_volume, music_fade_in_inst_volume);
		// add music instance's fade out time
		array_push(music_fade_out_instances_time, music_fade_out_time);
		
		// reset necessary variables
		music_instance = noone;
		music_asset = noone;
	}
	
	// play music if the old music has faded out 
	if (array_length(music_fade_out_instances) == 0) {
		if (audio_exists(target_music_asset)) {
		
			// play music and store it's instance in a variable
			music_instance = audio_play_sound(target_music_asset, 4, true);
	
			// start music's volume at 0
			audio_sound_gain( music_instance, 0, 0);
			music_fade_in_inst_volume = 0;
	 
		}
		music_asset = target_music_asset;
	}
} 
// Volume control ----------------------------------

// Main music volume
if (audio_is_playing(music_instance)) {
    // fade in the music 
    if (music_fade_in_time > 0) {
        if (music_fade_in_inst_volume < 1) {
            music_fade_in_inst_volume += (delta_time / 1000000) / music_fade_in_time;
            music_fade_in_inst_volume = min(music_fade_in_inst_volume, 1); // Clamp to 1
        }    
    // immediately start music if fade in time is 0 seconds
    } else {
        music_fade_in_inst_volume = 1;
    }
    
    // set the gain
    audio_sound_gain(music_instance, music_fade_in_inst_volume * _finalVolume, 0);
}

// Fading music out
for (var i = 0; i < array_length(music_fade_out_instances); i++ ) {
	// turn down the volume as it fades out
	if (music_fade_out_instances_time[i] > 0) {
		music_fade_out_instances_volume[i] -= 1/music_fade_out_instances_time[i];
	}
	// immediately turn volume to 0 
	else {
		music_fade_out_instances_volume[i] = 0;	
	}
	
	// set the gain
	audio_sound_gain(music_fade_out_instances[i], music_fade_out_instances_volume[i] * _finalVolume, 0);
	
	// stop music when volume is 0 and remove it from all arrays
	if (music_fade_out_instances_volume[i] <= 0) {
		// stop the music
		if (audio_is_playing(music_fade_out_instances[i])) {
			audio_stop_sound(music_fade_out_instances[i]);	
		}
		// remove music from arrays
		array_delete(music_fade_out_instances, i, 1);
		array_delete(music_fade_out_instances_volume, i, 1);
		array_delete(music_fade_out_instances_time, i, 1);
		
		// set the loop back one, since an entry was just deleted
		i--;
	}
}