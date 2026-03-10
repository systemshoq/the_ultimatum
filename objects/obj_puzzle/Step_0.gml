if (total_puzzle_bar_movements > 5) {
	
}	
for (var i = 0; i <= 4; i++) {
	if (i % 2 == 0) {
	var _inst = puzzle_bars_array[i];
	if (_inst.button_just_pressed) {
		total_puzzle_bar_movements++;
		_inst.button_just_pressed = false;
		_inst.is_pressed_down = true;
		_inst.y = -_inst.sprite_height / 2;
		
		// if clicking bar at far left
		if (i == 0) {
			var _neighboringBarLeft = puzzle_bars_array[array_length(puzzle_bars_array) - 1];
			var _neighboringBarRight = puzzle_bars_array[i + 1];
			
		// if clicking bar at far right
		} else if (i == array_length(puzzle_bars_array) - 1) { 
			var _neighboringBarLeft = puzzle_bars_array[i - 1];
			var _neighboringBarRight = puzzle_bars_array[0];
			
		// if clicking bar in any other position
		} else {
			var _neighboringBarLeft = puzzle_bars_array[i - 1];
			var _neighboringBarRight = puzzle_bars_array[i + 1];
		}
		with _neighboringBarLeft {
			if (is_pressed_down) {
				is_pressed_down = false;
				y = 0;
			} else {
				is_pressed_down = true;
				y = -sprite_height / 2;
			}
		}
		with _neighboringBarRight {
			if (is_pressed_down) {
				is_pressed_down = false;
				y = 0;
			} else {
				is_pressed_down = true;
				y = -sprite_height / 2;
			}
		}
	}
	}
}