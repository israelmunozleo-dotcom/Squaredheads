/// @description Insert description here
// You can write your code in this editor

image_speed=0
global.redoRoomOk=false
selected=false
if (gamepad_is_connected(0)){
			image_index=3
MySource=ButtonSource.Controller
}else{
	
MySource=ButtonSource.KeysAndMouse	
}
