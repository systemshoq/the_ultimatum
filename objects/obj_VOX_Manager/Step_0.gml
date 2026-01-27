var _finalVolume = global.vox_volume * global.master_volume;

if (vox_asset != target_vox_asset) {

	// play vox
	if (audio_exists(target_vox_asset)) {
		
			// play music and store it's instance in a variable
			vox_instance = audio_play_sound(target_vox_asset, 4, false );
	
			// start music's volume at 0
			audio_sound_gain( vox_instance, 0, 0);
	 
		}
		vox_asset = target_vox_asset;
} 
// Volume control ----------------------------------

// Main vox volume
if (audio_is_playing(vox_instance)) {
	
	// set the gain
	audio_sound_gain(vox_instance, _finalVolume, 0);
} else {
	vox_asset = noone;
	target_vox_asset = noone;
	vox_instance = noone;
}