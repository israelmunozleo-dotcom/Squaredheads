/// @description Insert description here
// You can write your code in this editor
Script_cam_mech()
switch myState{
	
		case CamState.Full:
		
		if place_meeting(x,y,Obj_bullet){
		sprite_index=Spr_camera_broken
		audio_play_sound(Snd_camera,1,false)
	broken=true
	myState=CamState.Broken





		}
		break;
	
		case CamState.Broken:
			
		if(image_index>=5){
			image_speed=0
			image_index=5
		}
		
		
		if(Obj_hero.myState==PlayerState.Death){
	
	sprite_index=Spr_camera

image_speed=1
	broken=false
	myState=CamState.Full
	
}


		break;
	
	
	


	
}