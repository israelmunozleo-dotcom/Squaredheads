/// @description Insert description here
// You can write your code in this editor
if RightSide{
var bodyBossx= Obj_Boss_1_Body.x+Obj_Boss_1_Body.sprite_width/2
var bodyBossy= Obj_Boss_1_Body.y
x=bodyBossx+sprite_width/2
y=bodyBossy
}else if !RightSide{
	var bodyBossx= Obj_Boss_1_Body.x-Obj_Boss_1_Body.sprite_width/2
var bodyBossy= Obj_Boss_1_Body.y
x=bodyBossx-sprite_width/2
y=bodyBossy
	
	
}
switch myPhase{
 
 case ReceiverStateBoss.Resting:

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
							myPhase=ReceiverStateBoss.Phase1
								if!audio_is_playing(Snd_charge_crystal){
							audio_play_sound(Snd_charge_crystal,1,true)
							}
				}else if nHits<nHitsphase[0]{
					
							sprite_index=Spr_receiver_empty
							myPhase=ReceiverStateBoss.Resting	
							
				}
				
				
	
	break;
 case ReceiverStateBoss.Phase1:
		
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
						
							myPhase=ReceiverStateBoss.Phase2
							
				}else if nHits<nHitsphase[1]{
					
							sprite_index=Spr_receiver_empty
							myPhase=ReceiverStateBoss.Resting	
							
				}
				
				
	
	break;
 case ReceiverStateBoss.Phase2:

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
							myPhase=ReceiverStateBoss.Phase3
							
				}else if nHits<nHitsphase[2]{
					
							sprite_index=Spr_receiver_phase_1
							myPhase=ReceiverStateBoss.Phase1	
							
				}
				
				
	
	break;
 case ReceiverStateBoss.Phase3:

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
							myPhase=ReceiverStateBoss.Filled
							
				}else if nHits<nHitsphase[2]{
					
							sprite_index=Spr_receiver_phase_2
							myPhase=ReceiverStateBoss.Phase2	
							
				}
				
				
	
	break;
case ReceiverStateBoss.Filled:

    topduration -= toReduce;

    if (topduration <= 0) {
        sprite_index = Spr_receiver_empty;
        nHits = 0;
        drawRect = false;
        topduration = maxduration;
	  global.effectivness -= 1
	  if global.effectivness<=0{
global.effectivness=0	
}
        myPhase = ReceiverStateBoss.Resting;
    }
	


break;

}