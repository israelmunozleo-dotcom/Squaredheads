/// @description Insert description here
// You can write your code in this editor

	

	if(place_meeting(x,y,Obj_hero)&&!activated){
		alarm[0]=350
global.controlersEnabled=false
with (Obj_hero){
xSpeed=0
ySpeed=0
}
		audio_play_sound(Snd_powerup_grab,1,false)
		
		activated=true
	}
	

	
