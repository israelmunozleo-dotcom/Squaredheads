/// @description Insert description here
// You can write your code in this editor
draw_self()
  if (activated) {
        roomFade = clamp(roomFade + 0.03, 0, 1);
		  if (alarm[0]=-1) {
		
global.jumpingEnabled=true
	
	global.MissionStatement2=true
	global.MissionStatement1=false
	 instance_create_depth(x,y,-1,Obj_missionstatement)
	with(Obj_UI_manager){
	myUIState=UIState.Assistant	
	}
	global.controlersEnabled=true
	instance_destroy()
    }
		
    } else {
        roomFade = clamp(roomFade - 0.03, 0, 1);
    }
	 
    draw_set_color(c_white);
    draw_set_alpha(roomFade);
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1);

