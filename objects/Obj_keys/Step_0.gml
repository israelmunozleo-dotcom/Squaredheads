/// @description Insert description here
// You can write your code in this editor
Script_key_mech()

switch myState{
	
case  KeyState.Floating:
if(Obj_hero.myState==PlayerState.Death){
	grabbed=false
	x=initialx
	y=initialy


	

sprite_index=Spr_keys_1
myState=KeyState.Floating	
	
}
if (instance_place(x,y,Obj_hero)&& Obj_hero.myState=PlayerState.Moving){
	
grabbed=true	
}
if grabbed{
	
	if !audio_is_playing(Snd_keygrab){
	
	audio_play_sound(Snd_keygrab,1,false)
	
		
	}
	sprite_index=Spr_zone_key_grab
	if (image_index>=6){

	sprite_index=Spr_keys_1

	myState=KeyState.Grabbed
	}
	
}

break;
case  KeyState.Grabbed:

var dx = Obj_hero.xSpeed;
var dy = Obj_hero.ySpeed;
if (dx != 0 || dy != 0) {
    last_move_dir = point_direction(0, 0, dx, dy);
	
	x = Obj_hero.x - lengthdir_x(16, last_move_dir);
y = Obj_hero.y - lengthdir_y(32, last_move_dir);
}

if(Obj_hero.myState==PlayerState.Death){
	x=initialx
	y=initialy
	grabbed=false
	sprite_index=Spr_keys_1

myState=KeyState.Floating	
	
}
break;
	
	
	
}

