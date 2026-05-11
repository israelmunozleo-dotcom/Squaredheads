/// @description Insert description here

switch myType{
	
	case DoorType.Proximity:
			switch myState{
				case Status.Closed:
	
			if distance_to_object(Obj_hero)<=32{
				sprite_index=Spr_door_opened
				image_speed+=1
				myState=Status.Opened
	
	
			}

			break;

				case Status.Opened:
	
			if distance_to_object(Obj_hero)>=33{
				sprite_index=Spr_door_closed
				image_speed=1
				myState=Status.Closed
	
			}else if place_meeting(x,y,Obj_hero) && !Obj_hero.recording && global.controlersEnabled{


					if keyboard_check_pressed(ord("W")) || gamepad_button_check(0, gp_face4){
		Obj_tutorial_manager.Exit_anim=true
		global.controlersEnabled=false


					}
			}
			break;



			}
				
break;		


	case DoorType.Effectivness:
			switch myState{
				case Status.Closed:
	
			if global.effectivness=reqEffectivness{
				sprite_index=Spr_door_opened
				image_speed+=1
				myState=Status.Opened
	
	
			}

			break;

				case Status.Opened:
	if (keyboard_check_pressed(ord("W")) || gamepad_button_check(0, gp_face4)) && place_meeting(x,y,Obj_hero) && !Obj_hero.recording && global.controlersEnabled{
		global.effectivness=0
			Obj_tutorial_manager.Exit_anim=true
		global.controlersEnabled=false
	
					}
			if  global.effectivness<reqEffectivness{
				sprite_index=Spr_door_closed
				image_speed=1
				myState=Status.Closed
	
			}
			break;



			}
				
break;				
}