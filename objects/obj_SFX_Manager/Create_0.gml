global.sfx_volume = 1;

// info for current music and potential subesquent music
//vox_instance = noone;
//vox_asset = noone;
//target_vox_asset = noone;

global.sfx_database = {
	enter_inventory : sfx_enter_inventory,
	exit_inventory : sfx_exit_inventory,
	door_open : sfx_door_open,
	paper_tear : sfx_paper_tear,
	good_find : sfx_good_find,
	
	farley : {
		denial_sfx : [sfx_farley_deny_1, 
				   sfx_farley_deny_2, 
				   sfx_farley_deny_3,
				   sfx_farley_deny_4],
		warned : sfx_farley_warned,
	},
	
	
	
}