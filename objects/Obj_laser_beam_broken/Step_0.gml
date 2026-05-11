/// @description Insert description here
// You can write your code in this editor

switch myType{
	
case laserType.Horizontal:


	if moving_left	{
				
				x+=Xspeed
				
			}
			else if moving_right	{
				
				x-=Xspeed
				
			}
	

if instance_place(x,y,Obj_laser_base_broken){
	
			if moving_left	{
				
			moving_right=true
					moving_left=false
			}
			else if moving_right	{
				
				moving_left=true
					moving_right=false
				
				
			}
	
}


break;
	
	
case laserType.Vertical:


	if moving_up	{
				
				y+=Yspeed
				
			}
			else if moving_down	{
				
				y-=Yspeed
				
			}
	

if instance_place(x,y,Obj_laser_base_broken){
	
			if moving_up	{
				
			moving_down=true
					moving_up=false
			}
			else if moving_down	{
				
				moving_up=true
					moving_down=false
				
				
			}
	
}


break;
	
	

	
	
}