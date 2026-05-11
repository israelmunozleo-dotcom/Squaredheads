/// @description Insert description here
// You can write your code in this editor


if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

			image_index=4

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		
	

var redo= gamepad_button_check_pressed(0,gp_face1) 

if redo{
global.nextRoomOk=true
}
	break;	
	
	
	
		case ButtonSource.KeysAndMouse:
	
		
			if 		selected{

					image_index=4
			}else{
				image_index=0
			}
					break;

	
}