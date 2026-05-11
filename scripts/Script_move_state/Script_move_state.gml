// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_move_state(){

	
		var rightkey = keyboard_check(ord("D"))
		var rightreleased = keyboard_check_released(ord("D"))
		var leftkey = keyboard_check(ord("A"))
		var leftreleased = keyboard_check_released(ord("A"))
		var downkey = keyboard_check(ord("S"))
		var downreleased = keyboard_check_released(ord("S"))
		var jumpkey = keyboard_check(vk_space);
		var jumpreleased = keyboard_check_released(vk_space);
		var dashAct=keyboard_check(vk_shift);
		var dashReleased=  keyboard_check_released(vk_shift);
		var dashActpad= gamepad_button_check(0,gp_shoulderr)
		var dashReleasedpad=  gamepad_button_check_released(0,gp_shoulderr)
	
		
		var move_horizontal = gamepad_axis_value(0, gp_axislh); // Left stick horizontal movement
		var move_vertical = gamepad_axis_value(0, gp_axislv); // Left stick horizontal movement
		
		var padright = gamepad_button_check(0, gp_padr);         // A button for jump
		var padleft = gamepad_button_check(0, gp_padl);  
		var paddown= gamepad_button_check(0, gp_padd);  // A button for jump
		var padrightreleased = gamepad_button_check_released(0, gp_padr);         // A button for jump
		var padleftreleased = gamepad_button_check_released(0, gp_padl);  
		var paddownreleased= gamepad_button_check_released(0, gp_padd);  // A button for jump
		
    var jumpkeypad = gamepad_button_check(0, gp_face1);         // A button for jump
    var jumpreleasedpad = gamepad_button_check_released(0, gp_face1); // Released jump button
	
	var deadzone = 0.25;
			var OnPlatform= place_meeting(x,y+1,Obj_clone)
			
		var Ontheground = place_meeting(x,y+1,global.Solids) || 
		place_meeting(x,y+1,Obj_clone) ||

			place_meeting(x,y+1,Obj_big)||

							place_meeting(x,y+1,Obj_desctructible)
	
	
	
		//var menu = keyboard_check(vk_escape)
		//var menureleased = keyboard_check_released(vk_escape)
		var cheat= keyboard_check(vk_numpad4)
		var cheatreleased = keyboard_check_released(vk_numpad4)
		if(!doublejump){
		if (xSpeed!=0) && (dashAct|| dashActpad){
		ySpeed=0
		gameGrav=0
		
					if !doublejumpalarm{
			alarm[3]=30
						doublejumpalarm=true
					}
		}
		if (xSpeed!=0) && (dashAct || dashActpad){
		ySpeed=0
		gameGrav=0
		
		
					if !doublejumpalarm{
			alarm[3]=30
						doublejumpalarm=true
					}
		}
		}
		
		
		 if (move_horizontal < -0.6) {
    xSpeed = -runSpeed;  // Move left
lastright=false
lastup=false
lastleft=true
} else if (move_horizontal > 0.6) {
    xSpeed = runSpeed;   // Move right
lastright=true
lastleft=false
lastup=false
} else {
    xSpeed = 0;          // Stop moving when stick is centered
}
		
		if (leftkey || padleft){
		xSpeed =-runSpeed
lastright=false
lastup=false
lastleft=true
		}
		if (leftreleased || padleftreleased){
		xSpeed=0
		}
		if (rightkey|| padright){
		xSpeed = runSpeed
lastright=true
lastleft=false
lastup=false
		}
		if (rightreleased|| padrightreleased){
		xSpeed=0
		}
		///clone mecj
//	 // Start Recording on "R" Pressed


Script_cloning()

			
	Script_climb()
	Script_grab_keys()

		if (!Ontheground){
			ySpeed+=gameGrav

			if audio_is_playing(Snd_walking){
audio_stop_sound(Snd_walking)	
	}
			if (downkey || move_vertical||paddown) >deadzone{
			ySpeed+=gameGrav	
				
			}
			///Vraible JUmping
			if ((jumpreleased || jumpreleasedpad) && /*and*/ySpeed < jumpSpeed/2)
				ySpeed=jumpSpeed/2
			
		}else {
			///On the ground
		ySpeed=0
	
if xSpeed!=0{
	if !audio_is_playing(Snd_walking){
audio_play_sound(Snd_walking,1,false)	
	}
}else{
	
	if audio_is_playing(Snd_walking){
audio_stop_sound(Snd_walking)	
	}
}


		doublejump=false
		if(global.jumpingEnabled){
				if (jumpkey || jumpkeypad ){
					if !audio_is_playing(Snd_jump){
						
					audio_play_sound(Snd_jump,1,false)	
					}
						ySpeed=jumpSpeed
				
				}
		}
		}

// PLATFORM COLLISION + CARRY (ORDER FIXED)

// Detect platform under feet
var plat = instance_place(x, y + 1, Obj_clone);

// PRE-CARRY
if (plat != noone) {
    x += plat.xSpeed;
    y += plat.ySpeed;
}

// If standing on platform, cancel gravity
if (plat != noone && ySpeed >= 0) {
    ySpeed = 0;
}

// Horizontal collision (ignore current platform)
if (place_meeting(x + xSpeed, y, Obj_clone)) {
    var hit = instance_place(x + xSpeed, y, Obj_clone);

    if (hit != plat) {
        while (!place_meeting(x + sign(xSpeed), y, Obj_clone)) {
            x += sign(xSpeed);
        }
        xSpeed = 0;
    }
}

// Vertical collision
if (place_meeting(x, y + 1, Obj_clone) && ySpeed >= 0) {
    while (!place_meeting(x, y + 1, Obj_clone)) {
        y += sign(xSpeed);
    }
    ySpeed = 0;
}





	//Script_collision_checking(Obj_block)
	//	Script_collision_checking(Obj_clone)
//		// Create an array of objects to check collisions against
//var collision_objects = [Obj_block,Obj_big,  Obj_desctructible];

// Call the script once with the array
Script_collision_checking(global.Solids);

		//Script_collision_checking_moving(Obj_clone)

 Script_destroyed_by_bullet_hero(Spr_hero_cloning_damage)
		
				if(y>room_height) || place_meeting(x,y,global.damageItems) {
				if !audio_is_playing(Snd_hero_death){
  audio_play_sound(Snd_hero_death,1,false)
	}
					sprite_index=Spr_hero_cloning_damage
			 if (recording) {
        recording = false;
        playback = false;
        xSpeed = 0;
        ySpeed = 0;
    }
				
				

	if instance_exists(Obj_clone){
				Obj_clone.destroyclones=true
					}
global.controlersEnabled=false
myState=PlayerState.Death

				
		}

		//ANIMATION CHANGES


		if (Ontheground && xSpeed==0 && ySpeed==0){
			//sprite_index=global.IddleSprite
		}


		if (xSpeed>0 && ySpeed==0){
		
			//sprite_index=global.RunningSprite
		}
		if (xSpeed<0 && ySpeed==0){

			//sprite_index=global.RunningSprite
		}
		
			
	
		if (ySpeed<0){
			//sprite_index=global.JumpingSprite
			//if (image_index==2){
			//image_speed=0	
			//}
		}
		if (ySpeed>0) {
			//image_speed=0
			//	sprite_index=global.FallingSprite

		}
		//if ( xSpeed!=0 && ySpeed==0){
		// if (!audio_is_playing(Snd_hero_walk)){
		//audio_play_sound(Snd_hero_walk,5,false)	 
		// }
		//}
		// Antes de mover al jugador:
var _result = Script_GetUnstuck(global.Solids, xSpeed, ySpeed);
if (is_array(_result)) {
    xSpeed = _result[0];
    ySpeed = _result[1];
}


x += xSpeed;
y += ySpeed;
	
		Script_move_with_collision(global.Solids)

			//Script_GetUnstuck (Obj_big)

			Script_GetUnstuck_special (Obj_desctructible)		
			//Script_GetUnstuck (global.Solids)

var activatedMotion= leftkey || rightkey || move_horizontal || jumpkey || dashAct || dashActpad  ||jumpkeypad || downkey|| move_vertical

if activatedMotion && place_meeting(x,y,Obj_clone){
	if leftkey || move_horizontal < -0.3{
	x-=16	
var _result2 = Script_GetUnstuck_clones(Obj_clone, xSpeed, ySpeed);
if (is_array(_result2)) {
    xSpeed = _result2[0];
    ySpeed = _result2[1];
}
	}
	if rightkey||move_horizontal > 0.3{
	x+=16	
	var _result2 = Script_GetUnstuck_clones(Obj_clone, xSpeed, ySpeed);
if (is_array(_result2)) {
    xSpeed = _result2[0];
    ySpeed = _result2[1];
}
	}
	if jumpkey|| jumpkeypad{
	y-=16	
var _result2 = Script_GetUnstuck_clones(Obj_clone, xSpeed, ySpeed);
if (is_array(_result2)) {
    xSpeed = _result2[0];
    ySpeed = _result2[1];
}
	}
	if !place_meeting(x,y+1,global.Solids)&& (downkey|| move_vertical > deadzone){
	y+=32	
var _result2 = Script_GetUnstuck_clones(Obj_clone, xSpeed, ySpeed);
if (is_array(_result2)) {
    xSpeed = _result2[0];
    ySpeed = _result2[1];
}
	}
	
	
		
}else{
	
}


		//Script_GetUnstuck_Moving()

}