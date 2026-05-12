
if (recording){
	
draw_sprite(Spr_recording,-1,start_x,start_y)	
sprite_index=global.hero_sprite
image_blend=global.hero_tint

	
}

//draw_text(x,y-24,string(global.redoRoomOk))
draw_self(); // Always draw player
var speedframes = undefined

if (xSpeed != 0 || ySpeed != 0) {
    speedframes = -1;
}
else {
    speedframes = 0;
}

if (lastright){
	
	
			draw_sprite_ext(Spr_hero_chains,speedframes,x,y+2,1,1,0,c_white,1)
			}else if lastleft{
				
					draw_sprite_ext(Spr_hero_chains,speedframes,x,y+2,-1,1,0,c_white,1)
			
			}
		
			
			
draw_set_color(c_black);
draw_set_alpha(roomFade);
draw_rectangle(0, 0, room_width, room_height, false);
draw_set_alpha(1);
/// @description Insert description here
// You can write your code in this editor
