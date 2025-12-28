switch (sprite_index) {
	case spr_distant_flying_birds:
		x -= base_speed;
		break;
		
	case spr_hanging_key:
		for (var i = 0; i <= 2; i++) {
			for (var j = 0; j <= 4; j++) {	
				if (global.inventory_options[i, j] == undefined) {
					// do nothing
				} else if (global.inventory_options[i, j].sprite == spr_house_key) {
					instance_destroy();
				}
			}
		}
		break;
	
	default: 
		break;
}
