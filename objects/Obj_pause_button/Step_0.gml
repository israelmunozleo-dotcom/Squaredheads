/// @description Insert description here
// You can write your code in this editor


if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

	

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		
	

var move_down = gamepad_button_check_pressed(0,gp_padd)
var move_up = gamepad_button_check_pressed(0,gp_padu)
var move_down_stick = gamepad_button_check_pressed(0,gp_padd)
var move_vertical = gamepad_axis_value(0, gp_axislv); // Left stick horizontal movement
var action =gamepad_button_check_released(0,gp_face1)


				switch myType {
						
						case ButtonTypePause.Continue:
						
						if global.but1p&& myPlace==1{
								image_index=available_colors[4]
								if action{
			 instance_activate_all();
			 Script_apply_hero_skin()
			    global.draw_pause = false;
		with (Obj_pause_button) {
			instance_destroy()
		}
		global.paused=false

     
								}
								
								
					if (move_down|| move_vertical > 0.9 )&& global.canChoose{
								global.but1p=false
								global.but2p=true
								global.but3p=false		
								global.but4p=false
						audio_play_sound(Snd_flip,1,false)
								alarm[0]=alarmtime
										global.canChoose=false
								

					}
					
					
				
						}else if !global.but1p&& myPlace==1{
							
							image_index=available_colors[0]
							
						}
					

					break;
						case  ButtonTypePause.Retry:
						if global.but2p&& myPlace==2{
								image_index=available_colors[3]
								
								
									if action{
			 instance_activate_all();
			 Script_apply_hero_skin()
			    global.draw_pause = false;
		with (Obj_pause_button) {
			instance_destroy()
		}
				global.paused=false
				global.but2p=false
				global.but1p=true
				 global.effectivness=0
		room_restart()


     
								}
					if (move_up || move_vertical <- 0.9)&& global.canChoose{
								global.but1p=true
								global.but2p=false
								global.but3p=false		
								global.but4p=false
							audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
											global.canChoose=false
							

					}
					if (move_down|| move_vertical > 0.9)&& global.canChoose{
								global.but1p=false
								global.but2p=false
								global.but3p=true		
								global.but4p=false
								audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
					global.canChoose=false

					}
					
				
						}else if !global.but2p && myPlace==2 {
							
							image_index=available_colors[0]
							
						}
						break;
				case  ButtonTypePause.Liberation:
					
	if global.but3p&& myPlace==3{
								image_index=available_colors[2]
								if action{
									instance_create_depth(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), -2, Obj_liberation_screen)
									with (Obj_pause_button) {
										instance_destroy()
									}
								}
					if (move_up || move_vertical <- 0.9) && global.canChoose{
								global.but1p=false
								global.but2p=true
								global.but3p=false		
								global.but4p=false
									global.canChoose=false
									audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
							

					}
					if (move_down || move_vertical > 0.9) && global.canChoose{
								global.but1p=false
								global.but2p=false
								global.but3p=false		
								global.but4p=true
								global.canChoose=false
								audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
								

					}
					
				
						}else if !global.but3p && myPlace==3 {
							
							image_index=available_colors[0]
							
						}
					break;
						case  ButtonTypePause.BackToMenu:
			if global.but4p&& myPlace==4{
				
					if action{
							global.paused=false
							global.but4p=false
				global.but1p=true
				 global.effectivness=0
						audio_stop_all()
						with (Obj_pause_button) {
							instance_destroy()
						}
	
	
						room_goto(Rm_Select_stage_1)
								}
								image_index=available_colors[1]
					if (move_up || move_vertical <- 0.9) && global.canChoose{
								global.but1p=false
								global.but2p=false
								global.but3p=true		
								global.but4p=false
									alarm[0]=alarmtime
									audio_play_sound(Snd_flip,1,false)
								global.canChoose=false

					}
					
					
				
						}else if !global.but4p && myPlace==4 {
							
							image_index=available_colors[0]
							
						}
					break;
					
				}
					////WHEN DEACTIVATED
			
		
		break;
		
		
		case ButtonSource.KeysAndMouse:
	


				if 		selected{
			
				
				
				switch myType {
						
					case ButtonTypePause.Continue:
					
					image_index=available_colors[4]
					break;
						case ButtonTypePause.Retry:
					
					image_index=available_colors[3]
					break;
						case ButtonTypePause.Liberation:
					
					image_index=available_colors[2]
					break;
					case ButtonTypePause.BackToMenu:
					
					image_index=available_colors[1]
					break;
					
				}
					////WHEN DEACTIVATED
				}
				
				if !selected{
					image_index=available_colors[0]
		
				}
		
		
		
		break;
	
	
	
	
	
	
	
}
