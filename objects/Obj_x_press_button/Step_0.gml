/// @description Insert description here
// You can write your code in this editor


if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

			image_index=3

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		
	

var redo= gamepad_button_check_pressed(0,gp_face3) 

if redo{
global.redoRoomOk=true
}
	break;	
	
	
	
		case ButtonSource.KeysAndMouse:
	
		
			if 		selected{

					image_index=3
			}else{
				image_index=0
			}
					break;

	
}