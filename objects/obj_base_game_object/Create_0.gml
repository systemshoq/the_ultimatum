enum OBJ_TYPE {
	ENTRANCE,
	COLLECTIBLE
}


player_is_hovering_over_me = false;

// info for current interactive game object 
game_obj_type = noone;
game_obj_asset = noone;

progression_need_satisfied = false;

has_been_clicked = false;

has_been_marked_for_death = false;

is_dying = false;

// check if can enter door
is_unlocked = true;
// info if game object is a door
target_room = noone;
// info if door and turning back
turnBack_bool = false;

can_accept_input = true;	

//alarm[0] = room_speed * 2;
/*
// info for fading music out and stopping sounds that are no longer playing
music_fade_out_instances = array_create(0); // array of sound instances to fade out
music_fade_out_instances_volume = array_create(0); // volumes of each instance
music_fade_out_instances_time = array_create(0); // how fast each fade out should happen
