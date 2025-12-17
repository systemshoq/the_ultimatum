function scr_transition_between_rooms(){
	if (global.alpha == global.targetAlpha) {
		global.transitionHasEnded = true;
		global.isPerformingTransition = false;
		global.active_currentTransitionType = pointer_null;
		global.alpha = 1;
		global.targetAlpha = 0;
		
	}
}