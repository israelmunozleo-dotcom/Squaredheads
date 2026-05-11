/// @description Insert description here
// You can write your code in this editor
/// CREATE EVENT (Obj_bullet)
depth=-100
audio_play_sound(Snd_shoot,0,false)
// Bullet already inherits direction from the shooter
isdead=false
myState=GunState.State1

switch myState{
case GunState.State1:	



mortal=false
damagetohero=false
alarm[1]=4
alarm[2]=30
		alarm[0]=120

break;
case GunState.State2:	
mortal=false
damagetohero=false
alarm[1]=4
alarm[2]=30
		alarm[0]=180	

break;
	
	
	
}