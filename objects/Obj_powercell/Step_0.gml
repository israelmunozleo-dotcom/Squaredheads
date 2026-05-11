/// @description Insert description here
// You can write your code in this editor
switch myState{

case State.Disabled:

	if(place_meeting(x,y,Obj_hero) || place_meeting(x,y,Obj_clone)){
sprite_index=Spr_powercell_on
		alarm[0]=cellDuration
		var snd_index = clamp(global.effectivness, 0, 7);

            // Play the corresponding sound
            audio_play_sound(global.TapQTA[snd_index], 1, false);

            // Increase effectiveness (max 8)
         global.effectivness +=1
   
	
			myState=State.Activated
		
	}


break;
	

case State.Activated:

if alarm[0]=-1{
	sprite_index=Spr_powercell_off
	global.effectivness-=1
if global.effectivness<=0{
global.effectivness=0	
}
myState=State.Disabled
	
}

break;
	
	
	
	
}