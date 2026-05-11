/// @description Insert description here
// You can write your code in this editor
if !gamepad_is_connected(0){


switch myType {
						
						case ButtonTypePause.Continue:
		instance_activate_all();
				Script_apply_hero_skin()
				with (Obj_pause_button) {
					instance_destroy()
				}
			    global.draw_pause = false;

					global.paused=false
					break;
						case ButtonTypePause.Retry:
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

					break;
						case ButtonTypePause.Liberation:
						instance_create_depth(camera_get_view_x(view_camera[0]), camera_get_view_y(view_camera[0]), -2, Obj_liberation_screen)
						with (Obj_pause_button) {
							instance_destroy()
						}
	
					break;
						case ButtonTypePause.BackToMenu:
						global.paused=false
							global.but4p=false
				global.but1p=true
				 global.effectivness=0
						audio_stop_sound(Snd_Ost_scenario_1)
						with (Obj_pause_button) {
							instance_destroy()
						}
						room_goto(Rm_Select_stage_1)
					
						
					break;
					
				}
				
				
}
