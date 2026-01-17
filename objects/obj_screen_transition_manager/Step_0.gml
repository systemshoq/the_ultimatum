

if (global.isPerformingTransition) {
	switch (global.active_currentTransitionType) {
		case TRANSITION_TYPE.GOING_BETWEEN_ROOMS:
			//global.alpha = max(global.alpha - global.alpha_delta, global.targetAlpha);
			if (global.transitionHasEnded) {
				sprite_index = spr_screen_transition;
				image_index = 0;
				global.transitionHasEnded = false;
			}

			break;
		default:
			break;
	}
	
	if (image_index >= image_number - 1) {
		sprite_index = noone;
		global.transitionHasEnded = true;
		global.isPerformingTransition = false;
		global.active_currentTransitionType = pointer_null;
	}
	
	//scr_transition_between_rooms();

	/*if (global.transitionHasEnded) {
		global.playerState = PLAYER_STATE.FREE;	
	}
	*/
}
