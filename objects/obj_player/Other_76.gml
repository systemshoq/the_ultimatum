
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

        default:
			break;
    }
} 