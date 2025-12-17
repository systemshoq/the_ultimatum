
up_key = keyboard_check_pressed(vk_up) or keyboard_check_pressed(ord("W"));
down_key = keyboard_check_pressed(vk_down) or keyboard_check_pressed(ord("S"));
select_key = keyboard_check_pressed(vk_enter);


// store number of options in current menu
options_length = array_length(option[menu_level]);


// navigate menu

position += down_key - up_key;
if position >= options_length { position = 0 };
if position < 0 { position = options_length - 1 };

if (select_key) {
	
	var _startMenuLevel = menu_level;
	
	switch (menu_level) { 
		
		// pause menu
		case 0:
			switch (position) {
				case 0: 
					menu_level = 1;
					break;
				case 1: 
					menu_level = 1; 
					break;
				case 2: 
					game_end(); 
					break;
				default:
					break;
			} 
			break;
		
		case 1:
			switch (position) {
				case 0: 
					room_goto_next();
					break;
				case 1: 
					room_goto_next();
					break;
				case 2: 
					room_goto_next();
					break;
				case 3: 
					menu_level = 0; 
					break;
				default: 
					break;
			} 
			break;
		case 2:
			switch (position) {
				case 0: 
					menu_level = 3;
					break;
				case 1: 
					break;
				case 2: 
					menu_level = 0; 
					break;
			} 
			break;
		case 3:
			switch (position) {
				case 0: 
					global.screenState = SCREEN_STATE.STATIONARY;
					room_goto_next();// global.currentChapterProgress_struct.currentNeedsMet++;
				case 1: break;
				case 2: break;
				case 3: menu_level = 2; break;
			} 
			break;
		default:
			break;
	}
	
	if _startMenuLevel != menu_level {position = 0};
	
	// correct option length
	options_length = array_length(option[menu_level]);
}