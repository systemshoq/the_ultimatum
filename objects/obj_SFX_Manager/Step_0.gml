var _finalVolume = global.sfx_volume * global.master_volume;

function play_sfx(sfx_asset, priority = 1, loop = false){
	return audio_play_sound(sfx_asset, priority, loop);
}

