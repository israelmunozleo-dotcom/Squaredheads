/// @description Insert description here
// You can write your code in this editor
switch myState {
	
	case TitleState.Initial:
	if(alarm[0]=-1){
		sprite_index=Spr_title_cinematic
		image_speed=1
		image_index=0
		alarm[0]=60
		audio_play_sound(Snd_titleglitch,1,true)
		myState=TitleState.Title
		
	}
	
	break;
	case TitleState.Title:
	
	if(alarm[0]=-1){
		image_speed=0
		image_index=0
		alarm[0]=180
		audio_stop_sound(Snd_titleglitch)
		audio_play_sound(Snd_recoil,1,false)
		myState=TitleState.FixedTitle
		
	}
	
	break;
	case TitleState.FixedTitle:
	
		image_speed=0
		image_index=0

		if(alarm[0]=-1){
instance_destroy()
		
	}
		

	
	break;

}