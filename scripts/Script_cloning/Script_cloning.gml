// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_cloning(){
		var startclone=  mouse_check_button_pressed(mb_left)
		var startclonereleased =mouse_check_button_released(mb_left)
		
		var startclonepad= gamepad_button_check_pressed(0, gp_shoulderlb);
		var startclonereleasedpad =gamepad_button_check_released(0, gp_shoulderlb);
		
	// HARD STOP recording if player falls out of room
if (y > room_height) || place_meeting(x,y,global.damageItems) {
	
	
	
			if audio_is_playing(Snd_cloning){
  audio_stop_sound(Snd_cloning)
	}

    if (recording) {
        recording = false;
        playback = false;
if instance_exists(Obj_clone){
				Obj_clone.destroyclones=true
					}
        image_alpha = 1;
        xSpeed = 0;
        ySpeed = 0;
    }
	

    exit; // prevent cloning logic from running
}

	
	 if(y<room_height){
		 if(global.controlersEnabled){
    if (startclone || startclonepad) {
		
	
			if !audio_is_playing(Snd_cloning){
  audio_play_sound(Snd_cloning,1,true)
	}
        recording = true;
        playback = false;
        ds_list_clear(recorded_data);
    start_x = x; // Save position when recording starts
    start_y = y;

    }
	


if (startclonereleased || startclonereleasedpad) && recording  {
		image_alpha=1
		sprite_index=global.hero_sprite
    recording = false;
    playback = true;
		if audio_is_playing(Snd_cloning){
  audio_stop_sound(Snd_cloning)
	}
    //// Move Hero Back to Where "R" Was Pressed
	//if !Ontheground{
    //x = start_x;
    //y = start_y;
	//}else{
		
		
	//}
    // **Ensure No Extra Offsets or Movement**
    xSpeed = 0;
    ySpeed = 0;

    // Get the Last Recorded Position
    var last_index = ds_list_size(recorded_data) - 1;
    var last_x = recorded_data[| last_index][0]; // Last recorded X position
    var last_y = recorded_data[| last_index][1]; // Last recorded Y position

    // Create Clone at the Last Recorded Position
    clone = instance_create_depth(last_x, last_y, 1, Obj_clone);
    clone.recorded_data = ds_list_create();

    // Copy recorded movement to the clone
    for (var i = 0; i < ds_list_size(recorded_data); i++) {
        var temp_data = recorded_data[| i];
        clone.recorded_data[| i] = temp_data;
    }

    // Set clone to start at the last recorded position
    clone.playback_index = last_index; 
    clone.playback_direction =1; // Move backward first
    clone.playback = true; // Activate playback

}

	 }
	 }

		
}
