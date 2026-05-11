/// @description Insert description here
instance_create_depth(x,y,-1,Obj_Boss_1_eye)
Obj_Boss_1_eye.image_xscale=2
Obj_Boss_1_eye.image_yscale=2
// You can write your code in this editor
floattop=true
floatbottom=false
floatlimit=0
 cam = view_camera[0];
 
expl_count = 5;
expl_frame = 0;
expl_speed = 0.3;

expl_off_x = array_create(expl_count);
expl_off_y = array_create(expl_count);

// random positions INSIDE the object
for (var i = 0; i < expl_count; i++)
{
    expl_off_x[i] = random_range(-sprite_width / 2, sprite_width / 2);
    expl_off_y[i] = random_range(-sprite_height / 2, sprite_height / 2);
}




dropalarm=false
lastx=x
lasty=y

 cam_x = camera_get_view_x(cam);
 cam_y = camera_get_view_y(cam);
 cam_w = camera_get_view_width(cam);
 cam_h = camera_get_view_height(cam);


mySpeed = array_create(3)
mySpeed[0]=2
mySpeed[1]=4
mySpeed[2]=6

myDirection = array_create(4)
myDirection[0]=0
myDirection[1]=180


move_right=true
move_left=false
move_down=false
move_up=false
myState=EnemyState.Shielded
damage_taken=false
myHealth=600

shield_power = array_create(4)
shield_power[0]=2
shield_power[1]=2
shield_power[2]=2
shield_power[3]=2
requiredEn=shield_power[0]
enum enemyphase {
	
	First,
	Second,
	Third,
	Fourth
	
}
myPhase=enemyphase.First

