width = 516;
height = 416;

option_border = 32;
option_space = 64;

position = 0;

// pause menu
option[0, 0] = "Start Game";
option[0, 1] = "Settings";
option[0, 2] = "Quit Game";

// file select
option[1, 0] = "file 1";
option[1, 1] = "file 2";
option[1, 2] = "file 3";
option[1, 3] = "Back";


// starting game options
option[2, 0] = "New Game";
option[2, 1] = "Load Game";
option[2, 2] = "Back";


// new game - file select
if (file_exists("gameSaveData")) {
	option[3, 0] = "gameSaveData";
} else {option[3, 0] = "File 1";}
option[3, 1] = "File 2";
option[3, 2] = "File 3";
option[3, 3] = "Back";

options_length = 0;
menu_level = 0;