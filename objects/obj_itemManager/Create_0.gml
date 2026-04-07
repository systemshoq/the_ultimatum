depth = -9998;

global.font_main = font_main;

//item_inventory = array_create(0);

itemDesc_x = 64; 
itemDesc_y = 560;

x_border = 0;
y_border = 0;

all_item_objs_created = false;
list_of_drawn_item_objs = ds_list_create();

return_key = false;


// item constructor
function create_item(_name, _descBeforeUse, _descAfterUse, _hasBeenUsed, _spr, _eqpd, _strength, _val, _type, _mnuLvl, _mnuPos,
					 _acquired) constructor {
	itemName = _name;
	descriptionBeforeUse = _descBeforeUse;
	descriptionAfterUse = _descAfterUse;
	hasBeenUsed = _hasBeenUsed;
	sprite = _spr;
	equipped = _eqpd;
	strength = _strength;
	value = _val;
	itemType = _type;
	currentMenuLevel = _mnuLvl;
	currentMenuPosition = _mnuPos;
	acquired = _acquired;
}


enum ITEM_TYPE {
	COLLECTIBLE,
}



// create the items
item_list = {
	
	"Key" : new create_item(
		"Key",
		"It's gotta open something crazy important",
		"Why was it locked from the inside?",
		false,
		spr_house_key_large,
		false,
		5,
		0,
		ITEM_TYPE.COLLECTIBLE,
		pointer_null,
		pointer_null,
		false,
	),
	"Warning" : new create_item(
		"Warning",
		"Do I have time to warn everyone?",
		"<default>",
		false,
		spr_warning,
		false,
		5,
		0,
		ITEM_TYPE.COLLECTIBLE,
		pointer_null,
		pointer_null,
		false,
	),
	/*
	sword2 : new create_item(
		"Sharpened Short Sword",
		"Sharp as hell.",
		spr_sword2,
		false,
		10,
		spr_ace_rightSword2_HB,
		spr_ace_upSword2_HB,
		spr_ace_downSword2_HB,
		spr_ace_leftSword2_HB,
		0,
		ITEM_TYPE.PERMANENT_WEAPON,
		pointer_null,
		pointer_null,
		false,
	),
	
	bomb : new create_item(
		"Bomb",
		"bomb af",
		spr_bomb,
		false,
		15,
		spr_ace_rightSword2_HB,
		spr_ace_upSword2_HB,
		spr_ace_downSword2_HB,
		spr_ace_leftSword2_HB,
		0,
		ITEM_TYPE.CONSUMABLE,
		pointer_null,
		pointer_null,
		false, 
	),
	
	fist : new create_item(
		"your fists",
		"just me",
		pointer_null,
		false,
		5,
		spr_player_down_fist_HB,
		spr_player_left_fist_HB,
		spr_player_right_fist_HB,
		spr_player_up_fist_HB,
		0,
		ITEM_TYPE.PERMANENT_WEAPON,
		pointer_null,
		pointer_null,
		false,
	),
	*/
}




// for item drawing positions
separation = 320;
screenBorder = 240;
separationBetweenItems = 28;


// inventory items 

	
	global.inventory_options[0, 0] = undefined;
	global.inventory_options[0, 1] = undefined;
	global.inventory_options[0, 2] = undefined;
	global.inventory_options[0, 3] = undefined;
	global.inventory_options[0, 4] = undefined;
	global.inventory_options[1, 0] = undefined;
	global.inventory_options[1, 1] = undefined;
	global.inventory_options[1, 2] = undefined;
	global.inventory_options[1, 3] = undefined;
	global.inventory_options[1, 4] = undefined;
	global.inventory_options[2, 0] = undefined;
	global.inventory_options[2, 1] = undefined;
	global.inventory_options[2, 2] = undefined;
	global.inventory_options[2, 3] = undefined;
	global.inventory_options[2, 4] = undefined;




global.inventory_options_length = 0;



menu_level = 0;
position = 0;