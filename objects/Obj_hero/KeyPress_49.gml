/// @description Insert description here
// You can write your code in this editor
/// ACTION EVENT (Custom Action)

/// ACTION EVENT (Custom Action)

/// ACTION EVENT (Custom Extreme Randomization)

// Store old gravity value
if(global.controlersEnabled){
if (myState == PlayerState.Moving) {
    myState = PlayerState.StartQuantum;
    activated = true;
	audio_play_sound(Snd_quantumchange,1,false)
}
}