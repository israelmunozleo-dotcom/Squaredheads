/// @description Insert description here
// You can write your code in this editor


///CREATE EVENT
//global.CollectedKeys=0

///
alarm[0]=120
image_speed=1
audio_play_sound(Snd_UI_boot,1,false)
alpha=1
enum UIState{
	
Disabled,
Booted,
Assistant,
	
	
}
myUIState= UIState.Disabled
missionStatement = false

