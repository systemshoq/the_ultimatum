global.vox_volume = 1;

// info for current music and potential subesquent music
vox_instance = noone;
vox_asset = noone;
target_vox_asset = noone;
/*
music_fade_out_time = 0; // frames taken for fade out of current music
music_fade_in_time = 0; // seconds taken for fade in of new music
music_fade_in_inst_volume = 1; // volume of music_instance

// info for fading music out and stopping sounds that are no longer playing
music_fade_out_instances = array_create(0); // array of sound instances to fade out
music_fade_out_instances_volume = array_create(0); // volumes of each instance
music_fade_out_instances_time = array_create(0); // how fast each fade out should happen

*/

global.vox_database = {
	test : {
		test_vox : [vox_test1,
					vox_test2,
					vox_test3,
					vox_test4,
					vox_test5,],
	},
	the_disgusting_brothers : {
		passive_vox : [vox_dB_passiveVox_1,
					   vox_dB_passiveVox_2,
					   vox_dB_passiveVox_3,
					   vox_dB_passiveVox_4,
					   vox_dB_passiveVox_5,],
	},
}