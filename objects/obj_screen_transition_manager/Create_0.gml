global.currentTransitionType = pointer_null;
global.active_currentTransitionType = pointer_null;
global.isPerformingTransition = false;
global.transitionHasEnded = false;	

global.alpha = 1;
global.targetAlpha = 0;
global.alpha_delta = 0.025;

enum TRANSITION_TYPE {
	GOING_BETWEEN_ROOMS,
	
}