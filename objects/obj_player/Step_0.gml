#region //################## Check For Input: Begin ##################\\
/*if (can_accept_input) {	
	inventory_key = input_check_pressed("inventory")
}*/

#endregion //################## Check For Input: End ##################\\

switch (global.playerState) {
	case PLAYER_STATE.CAN_ACCEPT_INPUT: scr_playerState_canAcceptInput(); break;
	case PLAYER_STATE.TEXT_BOX: scr_playerState_textBox(); break;
}

/*
switch (global.screenState) {
	case SCREEN_STATE.STATIONARY: scr_screenState_stationary(); break;	
	case SCREEN_STATE.TRANSITIONING: scr_screenState_transitioning(); break;
	case SCREEN_STATE.MENU: scr_screenState_menu(); break;
}
*/