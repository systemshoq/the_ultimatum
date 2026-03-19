event_inherited();

enum DIRECTION {
	MV_RIGHT,
	MV_LEFT,
	MV_UP,
	MV_DOWN,
}

is_giving_vox = false;
time_between_vox = 0;

isPlayingPassiveVox = false;
passiveVoxSet = false;

is_playing_active_vox = false;

current_local_stage_num = undefined;
animation_still_playing = false;
animation_playing_backwards = false;

text_id = "";

npc_setUp_completed = false;

interaction_count = 0;

has_been_warned = false;

current_possible_passiveVox = array_create();
current_possible_activeVox = array_create();

current_playing_sfx = noone;

movement_direction = DIRECTION.MV_RIGHT;
movement_speed = 10;
	
