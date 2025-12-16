
if event_data[? "event_type"] == "sprite event" // or you can check "sprite event"
{
    switch (event_data[? "message"])
    {
        case "end_saveRoom_animation":
            room = room_forests_edge;
			break;

        default:
			break;
    }
} 