/// @description Insert description here
// You can write your code in this editor
/// STEP EVENT (Obj_bullet)

// Move in the set direction
x += lengthdir_x(speed, direction);
y += lengthdir_y(speed, direction);

// Destroy if out of bounds
if (x < 0 || x > room_width || y < 0 || y > room_height|| place_meeting(x,y,global.Solids)|| place_meeting(x,y,global.FxItems)) {
	if !isdead{
	sprite_index=Spr_bullet_destroyed
speed=.1
	mortal=false
	image_speed=5
	damagetohero=false
	isdead=true
	}
	image_angle=random_range(0,360)
	image_xscale+=.1
	image_yscale+=.1
	if image_index>=15{
		
    instance_destroy();
	}
}
