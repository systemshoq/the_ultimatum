if (room != room_title_screen) {draw_self();}

if (animate_power_line) {
	for (var i = 0; i < array_length(power_line_to_draw); i++) {
		draw_line(camera_get_view_width(view_camera[0]) / 2, camera_get_view_height(view_camera[0]), power_line_to_draw[i][0], power_line_to_draw[i][1]);
	}
}
