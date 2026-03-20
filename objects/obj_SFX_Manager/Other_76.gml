
if event_data[? "event_type"] == "sprite event" // or you can check "sprite event"
{
    switch (event_data[? "message"])
    {
        case "kahmji_sniffle":
            if (irandom(9) % 2 == 0) { 
				var _sfxArray = global.sfx_database.kahmji.sniffle_sfx;
				play_sfx(_sfxArray[irandom(array_length(_sfxArray) - 1)], 1, false);
			}
			break;
			
		case "kahmji_caught":
			play_sfx(global.sfx_database.kahmji.caught, 1, false);
			break;
			
		case "kahmji_pen_drop":
			play_sfx(global.sfx_database.kahmji.pen_drop, 1, false);
			break;
	
        default:
			break;
    }
} 