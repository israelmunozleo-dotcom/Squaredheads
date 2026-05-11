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
var action =gamepad_button_check_pressed(0,gp_face1)


				switch myType {
						
						case ButtonType.ChooseChapter:
						
						if global.but1&& myPlace==1{
								image_index=available_colors[4]
								if action{
								
									room_goto(Rm_Select_stage_1)
								}
								
								//if action{
								//	audio_stop_sound(Snd_menumusic)
								//	room_goto(Rm_A1)
								//}
								
								
					if (move_down|| move_vertical > 0.9 )&& global.canChoose{
								global.but1=false
								global.but2=true
								global.but3=false		
								global.but4=false
						audio_play_sound(Snd_flip,1,false)
								alarm[0]=alarmtime
										global.canChoose=false
								

					}
					
					
				
						}else if !global.but1&& myPlace==1{
							
							image_index=available_colors[0]
							
						}
					

					break;
						case ButtonType.Options:
						if global.but2&& myPlace==2{
								image_index=available_colors[3]
					if (move_up || move_vertical <- 0.9)&& global.canChoose{
								global.but1=true
								global.but2=false
								global.but3=false		
								global.but4=false
							audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
											global.canChoose=false
							

					}
					if (move_down|| move_vertical > 0.9)&& global.canChoose{
								global.but1=false
								global.but2=false
								global.but3=true		
								global.but4=false
								audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
					global.canChoose=false

					}
					
				
						}else if !global.but2 && myPlace==2 {
							
							image_index=available_colors[0]
							
						}
						break;
						case ButtonType.Liberation:
					
	if global.but3&& myPlace==3{
								image_index=available_colors[2]
					if (move_up || move_vertical <- 0.9) && global.canChoose{
								global.but1=false
								global.but2=true
								global.but3=false		
								global.but4=false
									global.canChoose=false
									audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
							

					}
					if (move_down || move_vertical > 0.9) && global.canChoose{
								global.but1=false
								global.but2=false
								global.but3=false		
								global.but4=true
								global.canChoose=false
								audio_play_sound(Snd_flip,1,false)
									alarm[0]=alarmtime
								

					}
					
				
						}else if !global.but3 && myPlace==3 {
							
							image_index=available_colors[0]
							
						}
					break;
						case ButtonType.ExitGame:
			if global.but4&& myPlace==4{
				
					if action{
									audio_stop_sound(Snd_Ost_menumusic)
								game_end()
								}
								image_index=available_colors[1]
					if (move_up || move_vertical <- 0.9) && global.canChoose{
								global.but1=false
								global.but2=false
								global.but3=true		
								global.but4=false
									alarm[0]=alarmtime
									audio_play_sound(Snd_flip,1,false)
								global.canChoose=false

					}
					
					
				
						}else if !global.but4 && myPlace==4 {
							
							image_index=available_colors[0]
							
						}
					break;
					
				}
					////WHEN DEACTIVATED
			
		
		break;
		
		
		case ButtonSource.KeysAndMouse:
	


				if 		selected{
			
				
				
				switch myType {
						
					case ButtonType.ChooseChapter:
					
					image_index=available_colors[4]
					break;
						case ButtonType.Options:
					
					image_index=available_colors[3]
					break;
						case ButtonType.Liberation:
					
					image_index=available_colors[2]
					break;
						case ButtonType.ExitGame:
					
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