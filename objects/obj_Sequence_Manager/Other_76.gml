
if (event_data[? "event_type"] == "sprite event")
{
	switch (event_data[? "message"])
    {
		case "blue_wave_entrance_done":
			if (room == room_hanging_note) {
				room = room_begin;
			}
			break;
			
		case "blue_wave_exit_done":
			var _seq = layer_sequence_create("sequence_layer", 0, 0, array_pop(current_list_of_seq));
			_seq.loopmode = seqplay_oneshot;
			break;
			
		default:
			break;
	}
}

if (event_data[? "event_type"] == "sequence event")
{
	switch (event_data[? "message"])
    {
		case "seq_warning_note_end":
			room = room_begin
			global.active_currentTransitionType = TRANSITION_TYPE.GOING_BETWEEN_ROOMS;
			global.isPerformingTransition = true;
			obj_player.sprite_index = spr_player_warning_acquired;
			break;
			
		default:
			break;
	}
}
