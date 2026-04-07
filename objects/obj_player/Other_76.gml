
if event_data[? "event_type"] == "sprite event" // or you can check "sprite event"
{
    switch (event_data[? "message"])
    {
        case "end_saveRoom_animation":
            room = room_forests_edge;
			break;

		case "end_usingPower_animation":
			global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
			sprite_index = spr_player_default;
			break;
		
		case "animate_power_line":
			animate_power_line = true;
			break;
			
		case "remove_warning_from_wall":
			var _tileMap = layer_tilemap_get_id("background_tiles");
			if (_tileMap != -1) {
				tilemap_tileset(_tileMap, ts_area_begin_warningAcquired_doorClosed);
			}
			break;
			
		case "warning_acquired":
			sprite_index = spr_player_default;
			global.playerState = PLAYER_STATE.NAVIGATING_WORLD;
			can_access_inventory = true;
			break;
		
        default:
			break;
    }
} 