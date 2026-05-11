/// @description Insert description here
// You can write your code in this editor


if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

	

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		  image_index = available_colors[1];
	

var next_room = gamepad_button_check_pressed(0,gp_shoulderr)
var prev_room = gamepad_button_check_pressed(0,gp_shoulderl)

var action_mouse=mouse_check_button_pressed(mb_left)

// Safety
if (!global.controlersEnabled) exit;
		
switch myType{
						case ButtonTypeStage.LB:

						switch room{
									
									
									case Rm_Select_stage_1:
									 if (prev_room) {
										 audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=true
										 room_goto(Rm_Select_stage_8)
											
									 } 
									break;
									case Rm_Select_stage_2:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=true
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_1)
									 } 
									break;
									case Rm_Select_stage_3:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=true
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_2)
									 } 
									break;
									case Rm_Select_stage_4:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=true
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_3)
									 } 
									break;
									case Rm_Select_stage_5:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=true
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_4)
									 } 
									break;
									case Rm_Select_stage_6:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=true
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_5)
									 } 
									break;
									case Rm_Select_stage_7:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=true
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_6)
									 } 
									break;
									case Rm_Select_stage_8:
									 if (prev_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=true
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_7)
									 } 
									break;
								
									
									
									
								}
		
						break;
						
						
						case ButtonTypeStage.RB:
								
								
								switch room{
									
									
									case Rm_Select_stage_1:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=true
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_2)
											
									 } 
									break;
									
									case Rm_Select_stage_2:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=true
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_3)
											
									 } 
									break;
									
									case Rm_Select_stage_3:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=true
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_4)
											
									 } 
									break;
									
									case Rm_Select_stage_4:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=true
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_5)
											
									 } 
									break;
									
									
									case Rm_Select_stage_5:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=true
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_6)
											
									 } 
									break;
									
									case Rm_Select_stage_6:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=true
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_7)
											
									 } 
									break;
									
									case Rm_Select_stage_7:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=true
										 room_goto(Rm_Select_stage_8)
											
									 } 
									break;
									case Rm_Select_stage_8:
									 if (next_room) {
										  audio_play_sound(Snd_blip,1,false)
										 global.Stage_1=true
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_1)
											
									 } 
									break;
									
									
									
									
								}
								
								
	 
						break;
	}
	
   

break;

		
		case ButtonSource.KeysAndMouse:
var next_room = gamepad_button_check_pressed(0,gp_shoulderr)
var prev_room = gamepad_button_check_pressed(0,gp_shoulderl)

var action_mouse=mouse_check_button_pressed(mb_left)
		
switch myType{
						case ButtonTypeStage.LB:


						switch room{
									
									
									case Rm_Select_stage_1:
									 if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=true
										 room_goto(Rm_Select_stage_8)
											
									 } 
									break;
									case Rm_Select_stage_2:
									if next_room_mouse&& (action_mouse) {
										 global.Stage_1=true
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_1)
									 } 
									break;
									case Rm_Select_stage_3:
							if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=true
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_2)
									 } 
									break;
									case Rm_Select_stage_4:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=true
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_3)
									 } 
									break;
									case Rm_Select_stage_5:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=true
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_4)
									 } 
									break;
									case Rm_Select_stage_6:
							if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=true
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_5)
									 } 
									break;
									case Rm_Select_stage_7:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=true
										 global.Stage_7=false
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_6)
									 } 
									break;
									case Rm_Select_stage_8:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=true
										 global.Stage_8=false
											 room_goto(Rm_Select_stage_7)
									 } 
									break;
								
									
									
									
								}
		
						break;
						
						
						case ButtonTypeStage.RB:
								
								
								switch room{
									
									
									case Rm_Select_stage_1:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=true
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_2)
											
									 } 
									break;
									
									case Rm_Select_stage_2:
							if next_room_mouse && (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=true
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_3)
											
									 } 
									break;
									
									case Rm_Select_stage_3:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=true
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_4)
											
									 } 
									break;
									
									case Rm_Select_stage_4:
								if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=true
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_5)
											
									 } 
									break;
									
									
									case Rm_Select_stage_5:
							if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=true
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_6)
											
									 } 
									break;
									
									case Rm_Select_stage_6:
							if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=true
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_7)
											
									 } 
									break;
									
									case Rm_Select_stage_7:
				if next_room_mouse&& (action_mouse) {
										 global.Stage_1=false
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=true
										 room_goto(Rm_Select_stage_8)
											
									 } 
									break;
									case Rm_Select_stage_8:
						if next_room_mouse&& (action_mouse) {
										 global.Stage_1=true
										 global.Stage_2=false
										 global.Stage_3=false
										 global.Stage_4=false
										 global.Stage_5=false
										 global.Stage_6=false
										 global.Stage_7=false
										 global.Stage_8=false
										 room_goto(Rm_Select_stage_1)
											
									 } 
									break;
									
									
									
									
								}
								
								
	 
						break;
	}
	
   
		break;
	
	
	
	
	
	
	
}