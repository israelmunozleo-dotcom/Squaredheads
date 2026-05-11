/// @description Insert description here
// You can write your code in this editor


switch myState{

	case EnemyState.Shielded:

if audio_is_playing(Snd_vulnerable_boss){
audio_stop_sound(Snd_vulnerable_boss)	
}

if !audio_is_playing(Snd_float_boss){
audio_play_sound(Snd_float_boss,1,false)	
}


if collision_rectangle(x-sprite_width/2,y-sprite_height/2,x+sprite_width/2,500,Obj_hero,false,true){

if audio_is_playing(Snd_float_boss){
audio_stop_sound(Snd_float_boss)	
}

audio_play_sound(Snd_fallboss,1,false)
myState=EnemyState.Dropping
}



if floatbottom{
	floatlimit+=.005
	y=y+floatlimit
	if floatlimit>=1{
		floatbottom=false
		floattop=true
		
		
	}
}

if floattop{
	floatlimit-=.005
	y=y-floatlimit
	if floatlimit<=0{
		floatbottom=true
		floattop=false
		
		
	}
}

if y <= cam_y + sprite_height/2{
	
	y=cam_y+sprite_height/2+80
}


if global.effectivness=requiredEn{
				sprite_index=Spr_Boss_1_unlocked
				myState=EnemyState.Vulnerable
	
	
			}
			

			if myHealth >=500{
				speed=mySpeed[0]
					requiredEn=shield_power[0]
			}else if myHealth <=499 && myHealth >=251 {
				speed=mySpeed[1]
		requiredEn=shield_power[1]
			}else if myHealth <=250{
				speed=mySpeed[2]
		requiredEn=shield_power[2]
			}



// RIGHT
if (move_right && x >= cam_x + cam_w - sprite_width/2)
{
    move_right = false;
    move_left  = true;
}



// LEFT
if (move_left && x <= cam_x + sprite_width/2)
{
    move_left = false;
    move_right   = true;
}

// UP



if move_right{
direction=myDirection[0]

}


if move_left{
direction=myDirection[1]

}


break;

case EnemyState.Damaged:
speed=.4
if(image_index>=2){
	sprite_index=Spr_Boss_1_unlocked
myState=EnemyState.Vulnerable	
	
}
break;

case EnemyState.Vulnerable:
if !audio_is_playing(Snd_vulnerable_boss){
audio_play_sound(Snd_vulnerable_boss,1,false)	
}
speed=.5
if y <= cam_y + sprite_height/2{
	
	y=cam_y+sprite_height/2+80
}

if floatbottom{
	floatlimit+=.005
	y=y+floatlimit
	if floatlimit>=1{
		floatbottom=false
		floattop=true
		
		
	}
}

if floattop{
	floatlimit-=.005
	y=y-floatlimit
	if floatlimit<=0{
		floatbottom=true
		floattop=false
		
		
	}
}
Script_enemy_health(Snd_enemy_destroyed)
if global.effectivness<requiredEn{
				sprite_index=Spr_Boss_1_locked
				
				
				
				if myHealth >=500{
				speed=mySpeed[0]
					requiredEn=shield_power[0]
			}else if myHealth <=499 && myHealth >=251 {
				speed=mySpeed[1]
		requiredEn=shield_power[1]
			}else if myHealth <=250{
				speed=mySpeed[2]
		requiredEn=shield_power[2]
			}
		
				myState=EnemyState.Shielded
	
	
			}

// RIGHT
if (move_right && x >= cam_x + cam_w - sprite_width/2)
{
    move_right = false;
    move_left  = true;
}



// LEFT
if (move_left && x <= cam_x + sprite_width/2)
{
    move_left = false;
    move_right   = true;
}

// UP



if move_right{
direction=myDirection[0]

}


if move_left{
direction=myDirection[1]

}


break;


case EnemyState.Dropping:
speed=8
direction=270
if place_meeting(x, y - speed, global.Solids) && !dropalarm{

audio_play_sound(Snd_thump,1,false)
dropalarm=true
}
if dropalarm{
	
direction=90
	
}

if y <= cam_y + sprite_height/2+80{
	dropalarm=false
myState=EnemyState.Shielded
}

break;


case EnemyState.Death:
direction=270
speed=1
if instance_exists(Obj_receiver_boss_1){
instance_destroy(Obj_receiver_boss_1)
}
if y>room_height{
	
Obj_door.x=300
Obj_door.y=240
instance_destroy(Obj_Boss_1_eye)
instance_destroy(self)
}
break;



}




			


	
	
	
	
	


