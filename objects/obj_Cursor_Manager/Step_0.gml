/*
x = mouse_x;
y = mouse_y;
depth = -999999;
*/

var _objOfInterest = noone;
var top_depth = infinity;

with (obj_base_game_object) {
	if (position_meeting(mouse_x, mouse_y, id)) {
		if (depth < top_depth) {
			top_depth = depth;
			_objOfInterest = id;
		}
	}	
}
if (_objOfInterest != noone) {
	show_debug_message(_objOfInterest.object_index);
	switch ( object_get_name(_objOfInterest.object_index)) {
		case "obj_npc":
			if (_objOfInterest.player_is_hovering_over_me and _objOfInterest.can_accept_input) {
				cursor_sprite = spr_cursor_interact;
			} else {
				cursor_sprite = spr_cursor_pointer;	
			}
			break;
		
		case "obj_entrance":
			if (_objOfInterest.player_is_hovering_over_me and _objOfInterest.can_accept_input) {
				cursor_sprite = spr_cursor_interact;
			} else {
				cursor_sprite = spr_cursor_pointer;
			}
			break;
		

		default:
			cursor_sprite = spr_cursor_pointer;
			break;
	}
} else {
	cursor_sprite = spr_cursor_pointer;
}
