global.active_currentTransitionType = pointer_null;
global.isPerformingTransition = false;
global.transitionHasEnded = true;	


layer = layer_get_id("Transition");
depth = -99999;

enum TRANSITION_TYPE {
	GOING_BETWEEN_ROOMS,
	
}

can_accept_input = false;