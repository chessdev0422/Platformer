var _SFXvolume = global.SFXvolume * global.masterVolume;

//single sfx
if coinSound == true
{
	//play sound
	var _sound = audio_play_sound(coin_sound, 10, false);
	audio_sound_gain(_sound,_SFXvolume,0);
	coinSound = false;
}

if buttonSound == true
{
	//play sound
	var _sound = audio_play_sound(button_sound, 10, false);
	audio_sound_gain(_sound,_SFXvolume,0);
	buttonSound = false;
}

if sortSound = true
{
	//play sound
	var _sound = audio_play_sound(sort_sound, 10, false);
	audio_sound_gain(_sound,_SFXvolume,0);
	sortSound = false;
}

if trashCanSound = true
{
	//play sound
	var _sound = audio_play_sound(trash_can_sound, 10, false);
	audio_sound_gain(_sound,_SFXvolume,0);
	audio_sound_set_track_position(_sound, 0.3);
	trashCanSound = false;
}


if softClickSound = true
{
	//play sound
	var _sound = audio_play_sound(soft_ui_click, 10, false);
	audio_sound_gain(_sound,_SFXvolume,0);
	audio_sound_pitch(_sound, 0.9);
	softClickSound = false;
}

//looping sfx
	//fire
	//turn on
	//because in end step event, anything setting this to true will mean its true
	if fireSoundLoop == true && !audio_is_playing(fireSoundLoopInst)
	{
		fireSoundLoopInst = audio_play_sound(flame_sound, 6, true);
	}
	if audio_is_playing(fireSoundLoopInst)
	{
		audio_sound_gain(fireSoundLoopInst, _SFXvolume*fireVolume, 0);
	}
	//turn off
	if fireSoundLoop == false && audio_is_playing(fireSoundLoopInst)
	{
		audio_stop_sound(fireSoundLoopInst);
	}
	
	fireSoundLoop = false;