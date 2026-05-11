// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_destroyed_by_bullet_hero() {
    if (place_meeting(x, y, Obj_bullet)) {
        var bullet = instance_place(x, y, Obj_bullet);

        
        if (bullet != noone) && (bullet.damagetohero){
			sprite_index=argument0
			destroyed=true
            with (bullet) {
                instance_destroy(); // Destroy only this bullet
            }
			
			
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


	}
	
}
