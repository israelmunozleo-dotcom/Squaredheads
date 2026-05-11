/// @description Insert description here
// You can write your code in this editor
// Base position (center of the eye)
// Direction from eye center to hero

 

if Obj_Boss_1_Body.myState=EnemyState.Vulnerable{
	sprite_index=Spr_eye_angry_boss_blink
if alarm[0]=-1 && !shooting{
		audio_play_sound(Snd_laser_boss,1,false)
		
	instance_create_depth(x,y+1,1,Obj_bullet_boss)

		instance_create_depth(x,y+16,1,Obj_bullet_boss)
			instance_create_depth(x,y+32,1,Obj_bullet_boss)
	alarm[0]=120
	shooting=true
	
}
}else if Obj_Boss_1_Body.myState=EnemyState.Shielded || Obj_Boss_1_Body.myState=EnemyState.Dropping{
	
	sprite_index=Spr_eye_angry_boss
} else if Obj_Boss_1_Body.myState=EnemyState.Death {
	
	sprite_index=Spr_eye_angry_boss_blink
}
var angle = point_direction(
    eye_center_x,
    eye_center_y,
    Obj_hero.x,
    Obj_hero.y
);

// Distance from eye center to hero
var dist = point_distance(
    eye_center_x,
    eye_center_y,
    Obj_hero.x,
    Obj_hero.y
);

// Clamp distance to pupil radius
dist = clamp(dist, 0, max_distance);

// Set position (NO incremental movement)
//x = eye_center_x + lengthdir_x(dist, angle);
//y = eye_center_y + lengthdir_y(dist, angle);


//x=Obj_Boss_1_Body.x
//y=Obj_Boss_1_Body.y

x = Obj_Boss_1_Body.x + ( lengthdir_x(dist, angle));
y = Obj_Boss_1_Body.y + ( lengthdir_y(dist, angle));

