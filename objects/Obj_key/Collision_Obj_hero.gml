/// @description Insert description here
// You can write your code in this editor

// Destroy only the instance that was touched
global.CollectedKeys+=1
audio_play_sound(Snd_key,1,false)
instance_destroy();
