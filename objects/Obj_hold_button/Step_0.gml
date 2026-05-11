/// @description Insert description here
// You can write your code in this editor


if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

	

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		
	

var holdtoGoback= gamepad_button_check(0,gp_face2) 

if holdtoGoback{
image_speed=.3
	if image_index>=11{
	room_goto(Rm_MainMenu)
	}
	
}else{
	image_speed=0
image_index=0

	
}
	break;	
		
		case ButtonSource.KeysAndMouse:
	var holdtoGobackm= mouse_check_button(mb_left)
	if holdtoGobackm{
image_speed=.3
	if image_index>=11{
	room_goto(Rm_MainMenu)
	}
	
}else{
	image_speed=0
image_index=0
}
	

		break;
	
	
	
}