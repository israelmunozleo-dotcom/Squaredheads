// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_climb(){
	
	
	
var posesspress = keyboard_check(ord("E"))
var posesspresspad = gamepad_button_check(0,gp_shoulderl)

var c = instance_place(x, y, Obj_clone);
if (c == noone) c = instance_place(x + 2, y, Obj_clone);
if (c == noone) c = instance_place(x - 2, y, Obj_clone);

if (c != noone && (posesspress || posesspresspad)) {

    global.controlersEnabled = false;
    sprite_index = global.hero_sprite;

    // Magnetically pull toward THIS clone
	if !audio_is_playing(Snd_snap){
  audio_play_sound(Snd_snap,1,false)
	}
	x=c.x
   	y=c.y
				
					
} if (sprite_index>=24){
					 sprite_index=global.hero_sprite
					 	global.controlersEnabled=true
				 }



}
