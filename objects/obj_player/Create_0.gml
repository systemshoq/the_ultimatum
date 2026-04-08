enum PLAYER_STATE {
	NAVIGATING_WORLD,
	NAVIGATING_INVENTORY,
	NOT_ACCEPTING_INPUT,
	NO_INVENTORY,
}

enum SCREEN_STATE {
	STATIONARY,
	MENU,
}

strength_base = 10;
health_base = 10;
depth = -9999

// init custom cursor
window_set_cursor(cr_none);
//cursor_sprite = spr_cursor_pointer;

power_line_to_draw = [];
power_acquired = false;
power_timer = 0;
power_interval = 3.0; // seconds
power_origin_x = camera_get_view_width(view_camera[0]) / 2;
power_origin_y = camera_get_view_height(view_camera[0]) / 2;
animate_power_line = false;
can_use_power = false;

can_accept_input = true;
can_access_inventory = false;

current_item_equipped = noone;

current_sequence = noone;

current_local_stage_num = 0;


// track story progress of player, 10 is story completion
story_progress = 0;


// track when rooms have been visited for the first time
list_of_rooms_visited = ds_list_create();
is_experiencing_for_the_first_time = false;

//global variables defined
global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
global.screenState = SCREEN_STATE.STATIONARY;
global.player_health = health_base;
global.previous_room = noone;
