/// @description Insert description here
// You can write your code in this editor


if (gamepad_is_connected(0)){
	
			MySource=ButtonSource.Controller

	

}else{
	
			MySource=ButtonSource.KeysAndMouse	


}




switch MySource{
	
	
		case ButtonSource.Controller:
	
		
	

var redo= gamepad_button_check(0,gp_face3) 

if redo{
global.nextRoomOk=true
}
	break;	
		
		
	
}