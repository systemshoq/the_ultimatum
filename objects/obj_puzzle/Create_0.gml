puzzle_bars_array = array_create(5);
puzzle_bar_init_xposition = room_width / 5;
puzzle_bar_init_yposition = 0;
puzzle_bar_separation = sprite_get_width(spr_puzzle_bar) * 2;

vine_sprites_array = array_create(5);
vine_sprites_array = [spr_vine_1, spr_vine_2, spr_vine_3, spr_vine_4, spr_vine_5];


total_puzzle_bar_movements = 0;

for (var i = 0; i <= 4; i++) {
	if (i % 2 == 0) {
		var _inst_xposition = puzzle_bar_init_xposition + (i * puzzle_bar_separation);
		var _inst = instance_create_layer(0, puzzle_bar_init_yposition, "Instances", obj_puzzle_bar);
		_inst.sprite_index = vine_sprites_array[i];
		with (_inst) {
			position = i;
			/*
			if (position < 3) {
				is_pressed_down = true;
				y = -sprite_height / 2;
			}
			*/
		}
		puzzle_bars_array[i] = _inst;
	}
}