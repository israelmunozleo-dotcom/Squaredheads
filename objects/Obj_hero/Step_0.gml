/// @description Insert description here
// You can write your code in this editor

runSpeed=global.RunSpeedMeter
jumpSpeed=global.JumpSpeedMeter
gameGrav=global.GravityMeter

	if (recording){
		
    var data = array_create(3); // Create an actual array
    data[0] = x;
    data[1] = y;
    data[2] = xSpeed;

    if (is_array(data)) {
        ds_list_add(recorded_data, data);
    } else {
        show_debug_message("ERROR: Failed to create valid movement data array.");
    }
}


/////////////STATES

		switch (myState) {
    case PlayerState.Moving:

	
        if (global.controlersEnabled) {
            Script_move_state();
			Script_shooting()
        }
        break;

    case PlayerState.StartQuantum:
        Playercontrols = false; // Prevents movement
        roomFade = clamp(roomFade + 0.05, 0, 1); // Darkens screen

        if (roomFade == 1) {
            alarm[1] = 15; // Set alarm to reset after 90 frames
            myState = PlayerState.Quantum; // Transition to waiting state
        }
        break;

    case PlayerState.Quantum:
        // Do nothing until alarm[1] finishes
		if(alarm[1]==-1){
		roomFade = clamp(roomFade - 0.05, 0, 1); // Fade back in

if (roomFade <= 0) {
    myState = PlayerState.FinishQuantum; // Restore player control
}
		}
        break;

    case PlayerState.FinishQuantum:
        Playercontrols = true; // Restore player control
		var old_gravity = global.GravityMeter;

// Ensure new gravity has at least a 0.2 difference
var new_gravity;
repeat (100) { // Prevents infinite loops
    new_gravity = floor(random_range(0.03, 1.15) * 100) / 100;
    if (abs(new_gravity - old_gravity) >= 0.2) {
        break;
    }
}

// Assign the new values
global.GravityMeter = new_gravity;
global.JumpSpeedMeter = floor(random_range(-12, -1));
global.RunSpeedMeter = floor(random_range(1, 15));
        myState = PlayerState.Moving; // Return to normal gameplay
        break;
    case PlayerState.Death:
      if image_index>=13{
	  image_xscale=1
	  image_yscale=1
x=initialX
y=initialY
if audio_is_playing(Snd_cloning){
audio_stop_sound(Snd_cloning)	
}
	  global.controlersEnabled=true
 myState = PlayerState.Moving; // Return to normal gameplay
	  }
        break;
		
		
}






