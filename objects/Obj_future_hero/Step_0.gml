/// @description Insert description here
// You can write your code in this editor
if(distance_to_object(Obj_hero)<=200){
	canTalk=true
drawTalkQueue=true
}else if(distance_to_object(Obj_hero)>=201){
	canTalk=false
	drawTalkQueue=false
}

