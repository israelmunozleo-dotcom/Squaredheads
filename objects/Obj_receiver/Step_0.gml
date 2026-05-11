/// @description Insert description here
// You can write your code in this editor



switch myPhase{
 
 case ReceiverState.Resting:

			 if (place_meeting(x, y, Obj_bullet)) {
				 windowAlarm=false
			        var bullet = instance_place(x, y, Obj_bullet); // Get the specific bullet that hit
        
			        if (bullet != noone) {
							audio_play_sound(Snd_enemyhit,1,false)	
						  	nHits+=1
							gotHit=true
				            with (bullet) {
												 instance_destroy(); // Destroy only this bullet
				            }
					
										 }
										 										 
}

			if gotHit{
							alarm[0]=30
							gotHit=false
											 
										 }


			
				if nHits>=nHitsphase[0]{
					
							sprite_index=Spr_receiver_phase_1
							myPhase=ReceiverState.Phase1
								if!audio_is_playing(Snd_charge_crystal){
							audio_play_sound(Snd_charge_crystal,1,true)
							}
				}else if nHits<nHitsphase[0]{
					
							sprite_index=Spr_receiver_empty
							myPhase=ReceiverState.Resting	
							
				}
				
				
	
	break;
 case ReceiverState.Phase1:
		
			 if (place_meeting(x, y, Obj_bullet)) {
				 windowAlarm=false
			        var bullet = instance_place(x, y, Obj_bullet); // Get the specific bullet that hit
        
			        if (bullet != noone) {
							audio_play_sound(Snd_enemyhit,1,false)	
						  	nHits+=1
							gotHit=true
				            with (bullet) {
												 instance_destroy(); // Destroy only this bullet
				            }
					
										 }
										 										 
}

			if gotHit{
							alarm[0]=30
							gotHit=false
											 
										 }


			
				if nHits>=nHitsphase[1]{
					
							sprite_index=Spr_receiver_phase_2
						
							myPhase=ReceiverState.Phase2
							
				}else if nHits<nHitsphase[1]{
					
							sprite_index=Spr_receiver_empty
							myPhase=ReceiverState.Resting	
							
				}
				
				
	
	break;
 case ReceiverState.Phase2:

			 if (place_meeting(x, y, Obj_bullet)) {
				 windowAlarm=false
			        var bullet = instance_place(x, y, Obj_bullet); // Get the specific bullet that hit
        
			        if (bullet != noone) {
							audio_play_sound(Snd_enemyhit,1,false)	
						  	nHits+=1
							gotHit=true
				            with (bullet) {
												 instance_destroy(); // Destroy only this bullet
				            }
					
										 }
										 										 
}

			if gotHit{
							alarm[0]=30
							gotHit=false
											 
										 }


			
				if nHits>=nHitsphase[2]{
					
							sprite_index=Spr_receiver_phase_3
							myPhase=ReceiverState.Phase3
							
				}else if nHits<nHitsphase[2]{
					
							sprite_index=Spr_receiver_phase_1
							myPhase=ReceiverState.Phase1	
							
				}
				
				
	
	break;
 case ReceiverState.Phase3:

			 if (place_meeting(x, y, Obj_bullet)) {
				 windowAlarm=false
			        var bullet = instance_place(x, y, Obj_bullet); // Get the specific bullet that hit
        
			        if (bullet != noone) {
							audio_play_sound(Snd_enemyhit,1,false)	
						  	nHits+=1
							gotHit=true
				            with (bullet) {
												 instance_destroy(); // Destroy only this bullet
				            }
					
										 }
										 										 
}

			if gotHit{
							alarm[0]=30
							gotHit=false
											 
										 }


			
				if nHits>=nHitsphase[3]{
						if audio_is_playing(Snd_charge_crystal){
							audio_stop_sound(Snd_charge_crystal)
							}
							audio_play_sound(Snd_crystal_confirmation,1,false)
					
							sprite_index=Spr_receiver_filled
							drawRect=true
					  global.effectivness =global.effectivness + 1
							myPhase=ReceiverState.Filled
							
				}else if nHits<nHitsphase[2]{
					
							sprite_index=Spr_receiver_phase_2
							myPhase=ReceiverState.Phase2	
							
				}
				
				
	
	break;
case ReceiverState.Filled:

    topduration -= toReduce;

    if (topduration <= 0) || Obj_hero.myState==PlayerState.Death{
        sprite_index = Spr_receiver_empty;
        nHits = 0;
        drawRect = false;
        topduration = maxduration;
	  global.effectivness -= 1
	  if global.effectivness<=0{
global.effectivness=0	
}
        myPhase = ReceiverState.Resting;
    }
	


break;

}