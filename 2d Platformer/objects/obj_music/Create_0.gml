global.musicVolume = 1;

//info for song currently playing/trying to play
songAsset = noone;
targetSongAsset = noone;
songInstance = noone;
endFadeOutTime = 0; //how many frames to fade out current song
startFadeInTime = 60; // how many frames to fade in new song
fadeInInstVolume = 1; //volume of songInstance
//for fading music out and stopping instances no longer playing
fadeOutInstances = array_create(0); //the audio instances to fade out
fadeOutInstanceVolume = array_create(0); //the volumes of each instances
fadeOutInstanceTime = array_create(0); //how fast fadeout should happen