

if (global.isPerformingTransition) {
	switch (global.active_currentTransitionType) {
		case TRANSITION_TYPE.GOING_BETWEEN_ROOMS:
			global.alpha = max(global.alpha - global.alpha_delta, global.targetAlpha);
			
			break;
		default:
			break;
	}
	
	scr_transition_between_rooms();

	/*if (global.transitionHasEnded) {
		global.playerState = PLAYER_STATE.FREE;	
	}
	*/
}
