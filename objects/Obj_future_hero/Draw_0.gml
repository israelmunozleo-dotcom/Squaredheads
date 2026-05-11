draw_self();
draw_set_font(Fnt_textbox)
draw_set_color(c_white)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)


if (canTalk && !startedTalking) {
    if (keyboard_check_pressed(ord("E"))) {
        startedTalking = true;
        conversationStarted = true; // Flag for starting a new conversation
        currentPage = 0; // Reset to the first page
    }
}





if (startedTalking) {
	Queue_x=camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])/4*3
	Queue_y=camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/10*9
	
    draw_sprite_ext(Spr_textbox_story, -1,
	camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])/2,
	camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/4*3,1,1,0,c_white,.9);
	
	
    draw_text_ext(camera_get_view_x(view_camera[0])+camera_get_view_width(view_camera[0])/2,
	camera_get_view_y(view_camera[0])+camera_get_view_height(view_camera[0])/4*3,
	myText[currentPage],16,300);
	
	

    if (keyboard_check_pressed(ord("Y"))) {
		audio_play_sound(Snd_blip,1,false)
        if (conversationStarted) {
            conversationStarted = false; // Ensures first "Y" press doesn't skip a page
        } else {
            currentPage++;
        }

        if (currentPage >= textPages) {
            // Reset when reaching the end of text
            startedTalking = false;
            currentPage = 0;
			Queue_x=x
			Queue_y=y-32
audio_play_sound(Snd_nuclear,0,false)
if(!createdTitle){
instance_create_depth(x,y,-1,Obj_title_present)	
createdTitle=true
	
}
alarm[0]=500
activated=true
canTalk=false

	
	
}
        }
    }

if (drawTalkQueue) {
    draw_sprite(Spr_talk_queue, -1, Queue_x, Queue_y );
}



  if (activated) {
        roomFade = clamp(roomFade + 0.03, 0, 1);
		
		  if (alarm[0]=-1) {
		
room_goto(Rm_tutorial)
    }
		
		depth=-10
    } else {
        roomFade = clamp(roomFade - 0.03, 0, 1);
	
    }
	 
    draw_set_color(c_white);
    draw_set_alpha(roomFade);
	
    draw_rectangle(0, 0, room_width, room_height, false);
    draw_set_alpha(1);

  
		
		

	
