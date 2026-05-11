/// @description Insert description here
// You can write your code in this editor
if !gamepad_is_connected(0){


switch myType {
						
						case ButtonTypePause.Continue:
		instance_activate_all();
				instance_deactivate_object(Obj_pause_button)
			    global.draw_pause = false;

					global.paused=false
					break;
						case ButtonTypePause.Retry:
				 instance_activate_all();
			    global.draw_pause = false;
		instance_deactivate_object(Obj_pause_button)
				global.paused=false
				global.but2p=false
				global.but1p=true
				 global.effectivness=0
		room_restart()

					break;
						case ButtonTypePause.Liberation:
	
					break;
						case ButtonTypePause.BackToMenu:
						global.paused=false
							global.but4p=false
				global.but1p=true
				 global.effectivness=0
						audio_stop_sound(Snd_Ost_scenario_1)
						room_goto(Rm_Select_stage_1)
					
						
					break;
					
				}
				
				
}