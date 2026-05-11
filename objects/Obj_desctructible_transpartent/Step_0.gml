/// @description Insert description here
// You can write your code in this editor
image_alpha+=.005
if(image_alpha>=1){
	
image_alpha=1
instance_create_depth(x,y,1,Obj_desctructible)
	instance_destroy()
}