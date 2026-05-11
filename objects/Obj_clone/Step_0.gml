/// @description Insert description here
// You can write your code in this editor
Script_shooting_clone()
if (playback && ds_list_size(recorded_data) > 0) {
    var move_data = recorded_data[| playback_index];

    x = move_data[0];
    y = move_data[1];
    xSpeed = move_data[2];

	xSpeed = x - xprevious;
ySpeed = y - yprevious;
    // Move in the correct direction
    playback_index += playback_direction;

    // If we reach the first recorded frame, switch to moving forward
  if (playback_index < 0) {

    playback_index = 0; // Prevent negative index
    playback_direction = 1;
} else if (playback_index >= ds_list_size(recorded_data)) {
    playback_index = ds_list_size(recorded_data) - 1; // Stay in range
    playback_direction = -1;
}
}

 //Script_GetUnstuck(Obj_block)
 // Script_GetUnstuck(Obj_hero)
 
Script_destroyed_by_bullet(Spr_hero_cloning_damage)


if(instance_place(x,y,global.damageItems) || y>=room_height){
	destroyclones=true
	
}

if destroyclones{
sprite_index=Spr_hero_cloning_damage
if(image_index>=4){
			global.current_clones-=1
			if global.current_clones<0{
			global.current_clones=0	
			}
	
        instance_destroy(); // Destroy this object itself
        audio_play_sound(Snd_block_destroyed, 0, false);
    }
	
}
if(destroyed){
	if(image_index>=4){
		
			global.current_clones-=1
		if global.current_clones<0{
			global.current_clones=0	
			}
        instance_destroy(); // Destroy this object itself
        audio_play_sound(Snd_block_destroyed, 0, false);
    }
}
