if (!layer_exists("sequence_layer")) {
    layer_create(0, "sequence_layer");
}
if (seq_to_add != noone) {
	var _seq = layer_sequence_create("sequence_layer", 0, 0, seq_to_add);
	current_list_of_seq[current_seq_count] = seq_to_add;
	current_seq_count++;
	seq_to_add = noone;
	global.playerState = PLAYER_STATE.NOT_ACCEPTING_INPUT;
}
