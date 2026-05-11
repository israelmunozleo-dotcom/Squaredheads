/// @description Insert description here
// You can write your code in this editor

image_speed=0
available_colors= array_create(5)

available_colors[0]=0
available_colors[1]=1
available_colors[2]=2
available_colors[3]=3
available_colors[4]=4
global.canChoose=true
alarmtime=15
selected=undefined

if (gamepad_is_connected(0)){
	
MySource=ButtonSource.Controller
}else{
	
MySource=ButtonSource.KeysAndMouse	
}

if (MySource==ButtonSource.KeysAndMouse){
image_index=available_colors[0]
selected=false
}
if (MySource==ButtonSource.Controller && myPlace==1){
image_index=available_colors[1]
global.but1p=true
}