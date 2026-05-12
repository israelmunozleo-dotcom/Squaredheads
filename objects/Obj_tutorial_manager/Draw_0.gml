/// @description Insert description here
// You can write your code in this editor
if !global.paused{
if (startedLogic)
{
	
		if !audio_is_playing(Snd_flip){
				audio_play_sound(Snd_flip,1,false)
	}
    var spr = Spr_loader_rererse;
    var cam = view_camera[0];

    var cam_x = camera_get_view_x(cam)+camera_get_view_width(view_camera[0])/2;
    var cam_y = camera_get_view_y(cam)+camera_get_view_height(view_camera[0])/2;

    // draw current frame
    draw_sprite(spr, floor(loader_frame), cam_x, cam_y);

    // advance animation
    loader_frame += loader_speed;

    // finish when sprite animation ends
    if (loader_frame >= sprite_get_number(spr))
    {
		global.controlersEnabled=true
        startedLogic = false;
        loader_frame = 0;
    }
}



if (Exit_anim)
{
			global.timeStarted=false
	global.controlersEnabled=false
	
    var spr = Spr_loader;
    var cam = view_camera[0];

    var cam_x = camera_get_view_x(cam)+camera_get_view_width(view_camera[0])/2;
    var cam_y = camera_get_view_y(cam)+camera_get_view_height(view_camera[0])/2;

    var cam_x_bb = camera_get_view_x(cam)+camera_get_view_width(view_camera[0])/2+64;
    var cam_y_bb = camera_get_view_y(cam)+camera_get_view_height(view_camera[0])/6+32;

    // draw current frame
    draw_sprite(spr, floor(loader_frame), cam_x, cam_y);

    // advance animation
    loader_frame += loader_speed;

    // finish when sprite animation ends
    if (loader_frame >= sprite_get_number(spr))
    {
		
		loader_frame=6
		global.effectivness=0
		  var index = -1;

    switch (room) {
        case Rm_A1: index = 0; break;
        case Rm_A2: index = 1; break;
        case Rm_A3: index = 2; break;
		 case Rm_A4: index = 3; break;
		 case Rm_A5: index = 4; break;
        case Rm_A6: index = 5; break;
        case Rm_A7: index = 6; break;
        case Rm_A8: index = 7; break;
		 case Rm_A9: index = 8; break;
		 case Rm_A10: index = 9; break;
		case Rm_A11: index = 10; break;
        case Rm_A12: index = 11; break;
        case Rm_A13: index = 12; break;
		 case Rm_A14: index = 13; break;
		 case Rm_A15: index = 14; break;
        case Rm_A16: index = 15; break;
        case Rm_A17: index = 16; break;
        case Rm_A18: index = 17; break;
		 case Rm_A19: index = 18; break;
		 case Rm_A20: index = 19; break;
        case Rm_B18: index = 37; break;
        case Rm_B19: index = 38; break;
        case Rm_B20: index = 39; break;
        case Rm_V120_1: index = 40; break;
        case Rm_V120_2: index = 41; break;
        case Rm_V120_3: index = 42; break;
	
        // add more as needed
    }

    if (index >= 0) {
        var unlock_index = index + 1;

        if (unlock_index < global.sc_count) {
            global.sc_unlocked[unlock_index] = 1;
           Script_save_progress();
        }
    }
	if !created_buttons{
		  if instance_exists(Obj_clone){
			instance_destroy(Obj_clone)  
		  }
	instance_create_depth(cam_x_bb,cam_y_bb+64,-1,Obj_x_press_button)
		instance_create_depth(cam_x_bb,cam_y_bb+104,-1,Obj_a_press_button)
	created_buttons=true

	}
	
		

		
    }
}
if global.controlersEnabled{
switch room{
	
case Rm_A1:


draw_set_font(Fnt_textbox_big)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
if Obj_hero.x<350 {
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Utiliza el stick izquierdo para moverte hacia los lados",16,250)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Utiliza 'A'y'D' para moverte hacia los lados",16,250)
	 }
 

}else if Obj_hero.x<566 && Obj_hero.x >352{
	
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Utiliza 'A'para saltar",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Utiliza 'ESPACIO' para saltar",16,200)
	 }
	
	
}else if Obj_hero.x >694{
	
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Utiliza 'Y' para ir al siguente nivel",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Utiliza 'W' para ir al siguente nivel",16,200)
	 }
	
	
}

break;
	
case Rm_A2:


draw_set_font(Fnt_textbox_big)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
if Obj_hero.x<290 {
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Manten presionado el 'GATILLO IZQUIERDO'o 'LT' para clonarte, suéltalo para terminar",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Manten presionado el 'BOTÓN IZQUIERDO' para clonarte, suéltalo para terminar",16,200)
	 }
 

}else if Obj_hero.x<487 && Obj_hero.x >291{
	
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Puedes eliminar tus clones disparando con 'GATILLO DERECHO' o 'RT', usa la 'PALANCA DERECHA' para apuntar",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Puedes eliminar tus clones disparando con 'CLICK DERECHO', usa el mouse para apuntar",16,200)
	 }
	
	
}else if Obj_hero.x >488{
	
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Algunas puertas requieren cierta cantidad de energía para abrirse",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Algunas puertas requieren cierta cantidad de energía para abrirse",16,200)
	 }
	
	
}

break;
	
case Rm_A3:


draw_set_font(Fnt_textbox_big)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
if Obj_hero.x<447 {
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"También puedes dejar clones en el aire",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"También puedes dejar clones en el aire",16,200)
	 }
 

}else if Obj_hero.x >447{
	
	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Si dejas de moverte al dejar de clonarte, permanecerás en el patrón del clon",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Si dejas de moverte al dejar de clonarte, permanecerás en el patrón del clon",16,200)
	 }
	
	
	
}

break;
	
	
case Rm_A4:


draw_set_font(Fnt_textbox_big)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Puedes pegarte a tus clones utilizando 'LB' ",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Puedes pegarte a tus clones utilizando 'E' ",16,200)
	 }
 



break;
	
	
case Rm_A5:


draw_set_font(Fnt_textbox_big)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Puedes flotar en línea por un tiempo limitado,presionando 'RB'",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Puedes flotar en línea por un tiempo limitado,presionando 'SHIFT IZQUIERDO'",16,200)
	 }
 



break;
	
case Rm_A8:


draw_set_font(Fnt_textbox_big)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

	 if gamepad_is_connected(0){
draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Algunas 'CÉLULAS DE ENERGÍA' se activan con disparos",16,200)
	 }else{
		 
	draw_text_ext(Obj_hero.x,Obj_hero.y-60,"Algunas 'CÉLULAS DE ENERGÍA' se activan con disparos",16,200)
	 }
 



break;
	
	
	
	
	
	
}
}
}


if  global.draw_pause==true || created_buttons{
	draw_set_alpha(alpha)
	draw_rectangle_colour(0,0,room_width,room_height,c_black,c_black,c_black,c_black,false)
			var xpos =camera_get_view_x(view_camera[0])+ camera_get_view_width(view_camera[0])/2
	var ypos =camera_get_view_y(view_camera[0])+ camera_get_view_height(view_camera[0])/6-32
	
	
	
	

draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

			var xpos_rect =camera_get_view_x(view_camera[0])+ camera_get_view_width(view_camera[0])/3+24
	var ypos_rect =camera_get_view_y(view_camera[0])+ camera_get_view_height(view_camera[0])/2





	draw_sprite_ext(Spr_inforect,0,xpos_rect,ypos_rect,1,1.5,0,c_white,1)
switch room{
				// 1
	case Rm_A1:
			if global.rating_A1==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-1")
			break;
			
// 2
	case Rm_A2:
			if global.rating_A2==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
        floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
				draw_text(xpos_rect,ypos_rect-112,"Level  1-2")
			break;
			
// 3
	case Rm_A3:
			if global.rating_A3==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
				draw_text(xpos_rect,ypos_rect-112,"Level  1-3")
			break;
			
// 4
	case Rm_A4:
			if global.rating_A4==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-4")
			break;
			
// 5
	case Rm_A5:
			if global.rating_A5==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-5")
			break;
			
// 6
	case Rm_A6:
			if global.rating_A6==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-6")
			break;
			
// 7
	case Rm_A7:
			if global.rating_A7==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
						draw_text(xpos_rect,ypos_rect-112,"Level  1-7")
			break;
			
// 8
	case Rm_A8:
			if global.rating_A8==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
						draw_text(xpos_rect,ypos_rect-112,"Level  1-8")
			break;
			
// 9
	case Rm_A9:
			if global.rating_A9==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
				draw_text(xpos_rect,ypos_rect-112,"Level  1-9")
			break;
			
// 10
	case Rm_A10:
			if global.rating_A10==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
				draw_text(xpos_rect,ypos_rect-112,"Level  1-10")
			break;
			
// 11
	case Rm_A11:
			if global.rating_A11==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
					draw_text(xpos_rect,ypos_rect-112,"Level  1-11")
			break;
			
// 12
	case Rm_A12:
			if global.rating_A12==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
					draw_text(xpos_rect,ypos_rect-112,"Level  1-12")
			break;
			
// 13
	case Rm_A13:
			if global.rating_A13==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
					draw_text(xpos_rect,ypos_rect-112,"Level  1-13")
			break;
			
// 14
	case Rm_A14:
			if global.rating_A14==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-14")
			break;
			
// 15
	case Rm_A15:
			if global.rating_A15==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-15")
			break;
			
// 16
	case Rm_A16:
			if global.rating_A16==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-16")
			break;
			
// 17
	case Rm_A17:
			if global.rating_A17==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-17")
			break;
			
// 18
	case Rm_A18:
			if global.rating_A18==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-18")
			break;
			
// 19
	case Rm_A19:
			if global.rating_A19==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-19")
			break;
			
// 20
	case Rm_A20:
			if global.rating_A20==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    xpos_rect,ypos_rect,1,1.5,0,c_white,1
);
			}
			draw_text(xpos_rect,ypos_rect-112,"Level  1-20")
			break;
			
			
			
		
}









var start_index = 0;
var key_count = 0;
var cam_start_index = 0;
var cam_count = 0;
var user_time = 0;
var time_to_beat = 0;
var user_clones = 0;
var clones_to_beat = 0;
var rating = 0;

switch (room)
{
    case Rm_A1:
       start_index = 0;
      key_count = 2;
	  
       cam_start_index = 0;
      cam_count = 2;
	  
	  user_time=global.last_time_A1
	   time_to_beat=global.time_to_beat_A1
	   
	   	 user_clones=global.total_clones_A1
	   clones_to_beat=global.max_clones_A1
	   
	   rating= global.rating_A1
	   
    break;

    case Rm_A2:
       start_index = 2;
      key_count = 1;
	  
	  cam_start_index = 2;
      cam_count = 1;
	  	  user_time=global.last_time_A2
	   time_to_beat=global.time_to_beat_A2
	  
	  	   	 user_clones=global.total_clones_A2
	   clones_to_beat=global.max_clones_A2
	   
	      rating= global.rating_A2
	  
    break;
    case Rm_A3:
       start_index = 3;
      key_count = 1;
	  
	  cam_start_index = 3;
      cam_count = 1;
	  
	    	  user_time=global.last_time_A3
	   time_to_beat=global.time_to_beat_A3
	   
	   	   	 user_clones=global.total_clones_A3
	   clones_to_beat=global.max_clones_A3
	   
	      rating= global.rating_A3
	   
    break;
    case Rm_A4:
       start_index = 4;
      key_count = 1;
	  
	  	  cam_start_index = 4;
      cam_count = 1;
	  
	    	  user_time=global.last_time_A4
	   time_to_beat=global.time_to_beat_A4
	   
	    	   	 user_clones=global.total_clones_A4
	   clones_to_beat=global.max_clones_A4
	   
	      rating= global.rating_A4
    break;
    case Rm_A5:
       start_index = 5;
      key_count = 2;
	  
	  cam_start_index = 5;
      cam_count = 3;
	  
	    	  user_time=global.last_time_A5
	   time_to_beat=global.time_to_beat_A5
	  
	  
	   	   	 user_clones=global.total_clones_A5
	   clones_to_beat=global.max_clones_A5
	   
	      rating= global.rating_A5
    break;
    case Rm_A6:
       start_index = 7;
      key_count = 1;
	    
	  cam_start_index = 8;
      cam_count = 2;
	  
	    	  user_time=global.last_time_A6
	   time_to_beat=global.time_to_beat_A6
	   
	    	   	 user_clones=global.total_clones_A6
	   clones_to_beat=global.max_clones_A6
	  
	     rating= global.rating_A6
    break;
    case Rm_A7:
       start_index = 8;
      key_count = 1;
	  
	  	    
	  cam_start_index = 10;
      cam_count = 2;
	  
	    	  user_time=global.last_time_A7
	   time_to_beat=global.time_to_beat_A7
	  
	   	   	 user_clones=global.total_clones_A7
	   clones_to_beat=global.max_clones_A7
	   
	      rating= global.rating_A7
    break;
    case Rm_A8:
       start_index =9;
      key_count = 1;
	  	  	    
	  cam_start_index = 12;
      cam_count = 2;
	  
	   user_time=global.last_time_A8
	   time_to_beat=global.time_to_beat_A8
	    	   	 user_clones=global.total_clones_A8
	   clones_to_beat=global.max_clones_A8
	   
	      rating= global.rating_A8
	  
    break;
    case Rm_A9:
       start_index =10;
      key_count = 1;
	  	  	    
	  cam_start_index = 14;
      cam_count = 2;
	  
	  user_time=global.last_time_A9
	   time_to_beat=global.time_to_beat_A9
	    	   	 user_clones=global.total_clones_A9
	   clones_to_beat=global.max_clones_A9
	    rating= global.rating_A9
	  
    break;
    case Rm_A10:
       start_index =11;
      key_count = 2;
	  	  	  	    
	  cam_start_index = 16;
      cam_count = 2;
	  
	  user_time=global.last_time_A10
	   time_to_beat=global.time_to_beat_A10
	    	   	 user_clones=global.total_clones_A10
	   clones_to_beat=global.max_clones_A10
	    rating= global.rating_A10
	  
    break;
    case Rm_A11:
       start_index =13;
      key_count = 2;
	  
	  	  	  	    
	  cam_start_index = 18;
      cam_count = 2;
	  
	  	  user_time=global.last_time_A11
	   time_to_beat=global.time_to_beat_A11
	   	   	 user_clones=global.total_clones_A11
	   clones_to_beat=global.max_clones_A11
	    rating= global.rating_A11
    break;
    case Rm_A12:
       start_index =15;
      key_count = 1;
	  	  	  	  	    
	  cam_start_index = 20;
      cam_count = 2;
	  	  user_time=global.last_time_A12
	   time_to_beat=global.time_to_beat_A12
	   	   	   	 user_clones=global.total_clones_A12
	   clones_to_beat=global.max_clones_A12
	    rating= global.rating_A12
	  
    break;
    case Rm_A13:
       start_index =16;
      key_count = 2;
	  
	    	  	  	  	    
	  cam_start_index = 22;
      cam_count = 3;
	  
	  	  user_time=global.last_time_A13
	   time_to_beat=global.time_to_beat_A13
	   	   	   	 user_clones=global.total_clones_A13
	   clones_to_beat=global.max_clones_A13
	    rating= global.rating_A13
	  
    break;
    case Rm_A14:
       start_index =18;
      key_count = 2;
	  	    	  	  	  	    
	  cam_start_index = 25;
      cam_count = 2;
	  
	  	  user_time=global.last_time_A14
	   time_to_beat=global.time_to_beat_A14
	   	   	   	 user_clones=global.total_clones_A14
	   clones_to_beat=global.max_clones_A14
	   rating= global.rating_A14
    break;
    case Rm_A15:
       start_index =20;
      key_count = 2;
	    	    	  	  	  	    
	  cam_start_index = 27;
      cam_count = 2;
	  
	  	  user_time=global.last_time_A15
	   time_to_beat=global.time_to_beat_A15
	   	   	   	 user_clones=global.total_clones_A15
	   clones_to_beat=global.max_clones_A15
	    rating= global.rating_A15
	  
    break;
    case Rm_A16:
       start_index =22;
      key_count = 1;
	      	    	  	  	  	    
	  cam_start_index = 29;
      cam_count = 4;
	  
	  	  user_time=global.last_time_A16
	   time_to_beat=global.time_to_beat_A16
	   	   	   	 user_clones=global.total_clones_A16
	   clones_to_beat=global.max_clones_A16
	   rating= global.rating_A16
	  
    break;
    case Rm_A17:
       start_index =23;
      key_count = 2;
	      	    	  	  	  	    
	  cam_start_index = 33;
      cam_count = 3;
	  
	  	  user_time=global.last_time_A17
	   time_to_beat=global.time_to_beat_A17
	   	   	   	 user_clones=global.total_clones_A17
	   clones_to_beat=global.max_clones_A17
	    rating= global.rating_A17
	  
    break;
    case Rm_A18:
       start_index =25;
      key_count = 1;
	      	    	  	  	  	    
	  cam_start_index = 36;
      cam_count = 2;
	  
	  	  user_time=global.last_time_A18
	   time_to_beat=global.time_to_beat_A18
	   	   	   	 user_clones=global.total_clones_A18
	   clones_to_beat=global.max_clones_A18
	    rating= global.rating_A18
	  
    break;
    case Rm_A19:
       start_index =26;
      key_count = 1;
	  
	  	  cam_start_index = 38;
      cam_count = 3;
	  
	  
	  	  user_time=global.last_time_A19
	   time_to_beat=global.time_to_beat_A19
	   	   	   	 user_clones=global.total_clones_A19
	   clones_to_beat=global.max_clones_A19
	    rating= global.rating_A19
	  
    break;
    case Rm_A20:
       start_index =27;
      key_count = 1;
	    
	  	  cam_start_index = 41;
      cam_count = 4;
	
		  user_time=global.last_time_A20
	   time_to_beat=global.time_to_beat_A20
	   	   	   	 user_clones=global.total_clones_A20
	   clones_to_beat=global.max_clones_A20
	    rating= global.rating_A20
	
	    break;
    case Rm_V120_1:
       start_index = 25;
       key_count = 2;
       cam_start_index = 36;
       cam_count = 2;
    break;
    case Rm_V120_2:
       start_index = 25;
       key_count = 2;
       cam_start_index = 38;
       cam_count = 3;
    break;
    case Rm_V120_3:
       start_index = 25;
       key_count = 3;
       cam_start_index = 41;
       cam_count = 4;
    break;
	}


	
	
	///Rating
draw_set_halign(fa_center)




medal_frame += 0.2; // animation speed
draw_sprite_ext(
    global.rating_medal[rating],
    floor(medal_frame) mod sprite_get_number(global.rating_medal[rating]),
    xpos_rect,ypos_rect-132,1,1,0,c_white,1
);
	
	draw_set_alpha(1)
draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

	
	///titles
	draw_set_halign(fa_left)
	draw_text(xpos_rect-48,ypos_rect-96,"Llaves")
	
    var base_x = xpos_rect-44;
    var base_y = ypos_rect-74;
    var spacing = 12;

    for (var k = 0; k < key_count; k++)
    {
        var global_index = start_index + k;
        var spr = global.KeyNumber[global_index] ? Spr_keys_1 : Spr_keys_off;

        draw_sprite_ext(spr, 0, base_x + (k * spacing), base_y, 1, 1, 0, c_white, 1);
    }
	
	///titles
	draw_set_halign(fa_left)
	draw_text(xpos_rect-48,ypos_rect-54,"Cámaras")
    var base_x_cam = xpos_rect-40;
    var base_y_cam = ypos_rect-34;
    var spacing_cam = 16;

    for (var kcam = 0; kcam < cam_count; kcam++)
    {
        var global_index_cam = cam_start_index + kcam;
        var spr2 = global.CamNumber[global_index_cam] ? Spr_camera : Spr_camera_off;

        draw_sprite_ext(spr2, 0, base_x_cam + (kcam * spacing_cam), base_y_cam, -1, 1, 0, c_white, 1);
    }
	
	draw_text(xpos_rect-48,ypos_rect-16,"Tiempo Meta")
	var total_ms2 =time_to_beat
	if (total_ms2 > 0)
{
    var minutes2 = total_ms2 div 60000;
    var seconds2 = (total_ms2 div 1000) mod 60;
    var milliseconds2 = (total_ms2 div 10) mod 100;

    var min_str2 = (minutes2 < 10) ? "0" + string(minutes2) : string(minutes2);
    var sec_str2 = (seconds2 < 10) ? "0" + string(seconds2) : string(seconds2);
    var ms_str2  = (milliseconds2 < 10) ? "0" + string(milliseconds2) : string(milliseconds2);

    draw_text(xpos_rect-48,ypos_rect, min_str2 + ":" + sec_str2 + ":" + ms_str2);
}
else
{
    draw_text(xpos_rect-48,ypos_rect, "--:--:--");
}
	
	
	
	
		draw_text(xpos_rect-48,ypos_rect+16,"Mejor Tiempo")
	var total_ms = user_time
	if (total_ms > 0)
{
    var minutes = total_ms div 60000;
    var seconds = (total_ms div 1000) mod 60;
    var milliseconds = (total_ms div 10) mod 100;

    var min_str = (minutes < 10) ? "0" + string(minutes) : string(minutes);
    var sec_str = (seconds < 10) ? "0" + string(seconds) : string(seconds);
    var ms_str  = (milliseconds < 10) ? "0" + string(milliseconds) : string(milliseconds);

    draw_text(xpos_rect-48,ypos_rect+32, min_str + ":" + sec_str + ":" + ms_str);
}
else
{
    draw_text(xpos_rect-48,ypos_rect+32, "--- :--- :---");
}
	
	
		draw_text(xpos_rect-48,ypos_rect+48,"Meta de Clones")

    draw_text(xpos_rect-48,ypos_rect+64,string(clones_to_beat));
	
	
	
		draw_text(xpos_rect-48,ypos_rect+80,"Tus clones")

    draw_text(xpos_rect-48,ypos_rect+96,string(user_clones));
	
	
}
