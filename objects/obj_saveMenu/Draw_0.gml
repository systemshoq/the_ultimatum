draw_set_font(global.font_main);

// dynamically get width and height of menu
var _newWidth = 0;
for (var i = 0; i < options_length; i++) {
	var _optionWidth = string_width(option[menu_level, i]);
	_newWidth = max(_newWidth, _optionWidth);
}
width = _newWidth + (option_border * 2)
height = (option_border * 2) + string_height(option[0, 0]) + (options_length - 1) * option_space;

// center menu ----- CURRENTLY does not work as intended
//x = camera_get_view_x(view_camera[0] + (camera_get_view_width(view_camera[0]) / 2 - (width / 2)));
//y = camera_get_view_y(view_camera[0] + (camera_get_view_height(view_camera[0]) / 2) - (height / 2));

//draw_sprite_ext(sprite_index, image_index, x, y, width / sprite_width, height / sprite_height, 0, c_white, 1);

draw_set_valign(fa_top);
draw_set_halign(fa_left);
for (var i = 0; i < options_length; i++) {
	var _color = c_black;
	if (position == i) { _color = c_yellow };
	
	draw_text_color(x + option_border, y + option_border + (option_space * i), option[menu_level, i], _color, _color, _color, _color, 1);	
}