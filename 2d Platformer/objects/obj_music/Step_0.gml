//play target song if it is not already playing
if songAsset != targetSongAsset
{
	//tell old song to fade out
	if audio_is_playing(songInstance)
	{
		//add songInstance to array of songs to fadeout
		array_push(fadeOutInstances, songInstance);
		//add songinstance starting volume so no abrupt change in volume
		array_push(fadeOutInstanceVolume, fadeInInstVolume);
		//add fadeoutframes
		array_push(fadeOutInstanceTime, endFadeOutTime);
		//reset variables
		songInstance = noone;
		songAsset = noone;
	}
	if array_length(fadeOutInstances) == 0
	{
		if audio_exists(targetSongAsset)
			{
				//play the song and store its instance in a variable
				songInstance = audio_play_sound( targetSongAsset, 4, true);
				//start the song's volume at 0
				audio_sound_gain(songInstance, 0, 0);
				fadeInInstVolume = 0; 
			}
			songAsset = targetSongAsset;
	}
}
var _finalVolume = global.musicVolume * global.masterVolume;
//volume control
//main song volume
if audio_is_playing(songInstance)
{
	//fade song in
	if startFadeInTime > 0 
	{
		if fadeInInstVolume < 1
		{
			fadeInInstVolume += 1/startFadeInTime;
		}
		//immediately start song if no fade in
		else
		{
			fadeInInstVolume = 1;
		}
	}
	//set volume to 1 if no fade in 
	else 
	{
		fadeInInstVolume = 1;
	}
	//actually set the gain
	audio_sound_gain(songInstance, fadeInInstVolume*_finalVolume, 0);
}
	//fading songs out
	for (var i = 0; i < array_length(fadeOutInstances); i++)
	{
		//fade the volume
		if fadeOutInstanceTime[i] >  0
		{
			if fadeOutInstanceVolume[i] > 0 { fadeOutInstanceVolume[i] -= 1/fadeOutInstanceTime[i];}
		}
		//else, immediately set volume to 0
		else
		{
			fadeOutInstanceVolume[i] = 0;
		}
		//actually set the gain
		audio_sound_gain(fadeOutInstances[i], fadeOutInstanceVolume[i]*_finalVolume, 0)
		
		//song is not over, stop it playing and remove it from all arrays
		if fadeOutInstanceVolume[i] <= 0
		{
			if audio_is_playing(fadeOutInstances[i]){audio_stop_sound(fadeOutInstances[i]);};
			//remove from arrays
			array_delete(fadeOutInstances, i, 1);
			array_delete(fadeOutInstanceVolume, i ,1);
			array_delete(fadeOutInstanceTime, i ,1);
			i--;
		}
		
	}