/// @description Insert description here
// You can write your code in this editor
if(global.controlersEnabled){
if(!radar){
 Script_spawn_bells()
 audio_play_sound(Snd_radar,1,false)
 alarm[2]=60
 radar=true
}
}