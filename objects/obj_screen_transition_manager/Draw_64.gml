if (global.isPerformingTransition) {
		
		if (global.active_currentTransitionType == TRANSITION_TYPE.GOING_BETWEEN_ROOMS) {
			draw_sprite_ext(spr_singlePixel, 0, 0, 0, 2048, 2048, 0, c_black, global.alpha);
		}
	
}