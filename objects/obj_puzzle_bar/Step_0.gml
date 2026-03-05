if (mouse_check_button_pressed(mb_left) 
	and position_meeting(mouse_x, mouse_y, id)
	and !is_pressed_down) {
		button_just_pressed = true;
}
/*
angle += rotation_speed;

// Convert local pivot to world space
var pivot_world_x = x + pivot_x_local;
var pivot_world_y = y + pivot_y_local;

// Rotate the object's position around the pivot
var dist = point_distance(pivot_world_x, pivot_world_y, x, y);
var base_angle = point_direction(pivot_world_x, pivot_world_y, x, y);

//x = pivot_world_x + lengthdir_x(dist, base_angle + rotation_speed);
//y = pivot_world_y + lengthdir_y(dist, base_angle + rotation_speed);

image_angle = angle;