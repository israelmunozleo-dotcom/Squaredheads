/// @description Insert description here
// You can write your code in this editor

///SETEP EVENT


//x=camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])/2
//y=camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/2

switch myUIState {
case UIState.Disabled:
	
break;
	
case UIState.Booted:

  if (keyboard_check_pressed(ord("X"))) {
	  //instance_create_depth(xPos/2,yPos/4,-1,Obj_missionstatement)
	
	  instance_create_depth(x,y,-1,Obj_missionstatement)
	  audio_play_sound(Snd_UI_open,1,false)
       myUIState= UIState.Assistant
    }
	
	break;
case UIState.Assistant:

  if (keyboard_check_pressed(ord("X"))) {
  audio_play_sound(Snd_UI_open,1,false)
  
       myUIState= UIState.Booted
    }
	
	break;
}


