global.master_volume = 1;
global.music_volume = 1;

// info for current music and potential subesquent music
music_instance = noone;
music_asset = noone;
target_music_asset = noone;
music_fade_out_time = 0; // frames taken for fade out of current music
music_fade_in_time = 0; // seconds taken for fade in of new music
music_fade_in_inst_volume = 1; // volume of music_instance

// info for fading music out and stopping sounds that are no longer playing
music_fade_out_instances = array_create(0); // array of sound instances to fade out
music_fade_out_instances_volume = array_create(0); // volumes of each instance
music_fade_out_instances_time = array_create(0); // how fast each fade out should happen
