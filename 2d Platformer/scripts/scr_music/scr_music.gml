function scr_set_song_ingame(_song, _fadeOutCurrentSong = 0, _fadeIn = 0 )
{
	//song, pass in any song, noone to stop or fade out
	//fade out current song, time in frames current song if playing will take to fade out
	//fade in, time in frames the target song will take if not set to noone to fade in
	
	with(obj_music_manager)
	{
		targetSongAsset = _song;
		endFadeOutTime = _fadeOutCurrentSong;
		startFadeInTime = _fadeIn;
	}
}
// Check Count of All Sound(s) Playing - DEBUG
function audio_playing_count()
{
    // Loop All Sounds - +1 if playing
    var temp_value = 0;
    for (var i = 0; audio_exists(i); i+= 1)
    {
        if audio_is_playing(i)
        {
            temp_value += 1;
        }
    }
    return temp_value;
}