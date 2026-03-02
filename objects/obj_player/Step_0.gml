#region //################## Check For Input: Begin ##################\\

#endregion //################## Check For Input: End ##################\\

switch (global.playerState) {
	case PLAYER_STATE.NAVIGATING_WORLD: scr_playerState_navigatingWorld(); break;
	case PLAYER_STATE.NAVIGATING_INVENTORY: scr_playerState_navigatingInventory(); break;
	case PLAYER_STATE.NOT_ACCEPTING_INPUT: scr_playerState_notAcceptingInput(); break;
	case PLAYER_STATE.NO_INVENTORY: scr_playerState_noInventory(); break;
}

// Remove expired power lines
for (var i = array_length(power_line_to_draw) - 1; i >= 0; i--) {
	if (current_time > power_line_to_draw[i][2]) {
		array_delete(power_line_to_draw, i, 1);
		animate_power_line = false;
	}
}

/*
switch (global.screenState) {
	case SCREEN_STATE.STATIONARY: scr_screenState_stationary(); break;	
	case SCREEN_STATE.TRANSITIONING: scr_screenState_transitioning(); break;
	case SCREEN_STATE.MENU: scr_screenState_menu(); break;
}
*/