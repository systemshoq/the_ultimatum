if (obj_player.can_accept_input and position_meeting(mouse_x, mouse_y, id)) {
	if (mouse_check_button_pressed(mb_left) and can_accept_input and !door_is_locked) { 
		global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
		global.isPerformingTransition = true;
		global.transitionHasEnded = false;
		room = target_room;
	}
} 