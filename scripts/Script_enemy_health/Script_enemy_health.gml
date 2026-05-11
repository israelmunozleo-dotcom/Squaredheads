// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_enemy_health() {
    if (place_meeting(x, y, Obj_bullet)) {


	audio_play_sound(Snd_enemyhit,0,false)
		
        var bullet = instance_place(x, y-1, Obj_bullet); // Get the specific bullet that hit
        
        if (bullet != noone) {
			
				damage_taken=true
				myHealth-=1
				sprite_index=Spr_Boss_1_unlocked_damage
				myState=EnemyState.Damaged
            with (bullet) {
				
                instance_destroy(); // Destroy only this bullet
            }
        }


if(myHealth<=0){

speed=0
myState=EnemyState.Death

        audio_play_sound(argument0, 0, false);
}
    }
}
