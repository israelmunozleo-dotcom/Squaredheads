/// @description Insert description here
// You can write your code in this editor
if !gamepad_is_connected(0){
	draw_stats=true
global.sc_index = myPlace - 1;
selectedmouse = true;
if !audio_is_playing(Snd_blip){
    audio_play_sound(Snd_blip, 1, false);
}

}

