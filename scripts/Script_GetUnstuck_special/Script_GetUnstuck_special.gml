// Script assets have changed for v2.3.0 see
// https://help.yoyogames.com/hc/en-us/articles/360005277377 for more information
function Script_GetUnstuck_special(){
	if (place_meeting(x,y,argument0)){
	
		for (var i =0;i<1200;++i ){
			///Right
			if (!place_meeting(x+i,y,argument0)){
				x+=i
				return;
			}
			
			///Left
			
			if (!place_meeting(x-i,y,argument0)){
				x-=i
				return;
			}
			
			///Up
			
				if (!place_meeting(x,y-i,argument0)){
				y-=i
				return;
			}
			
			///Down
					if (!place_meeting(x,y+i,argument0)){
				y+=i
				return;
			}
			
			
			///TopRight
			if (!place_meeting(x+i,y-i,argument0)){
				x+=i
				y-=i
				return;
			}
			
			///TopLeft
				if (!place_meeting(x-i,y-i,argument0)){
				x-=i
				y-=i
				return;
			}
			
			
			///BottomRight
			
				if (!place_meeting(x+i,y+i,argument0)){
				x+=i
				y+=i
				return;
			}
			
			
			///BottomLeft
			
				if (!place_meeting(x-i,y+i,argument0)){
				x-=i
				y+=i
				return;
			}
			
			
			
		}
	
}

}