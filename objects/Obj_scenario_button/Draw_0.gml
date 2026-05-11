/// @description Insert description here
// You can write your code in this editor



draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
var n = myType - ButtonTypeScenario.Scenario1 + 1;
draw_text(x+.3, y+12, string(n));


if draw_stats{
	draw_sprite_ext(Spr_inforect,0,570,200,1.1,1.5,0,c_white,1)
switch myPlace{
				// 1
	case 1:
			if global.rating_A1==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1.1,1.5,0,c_white,1
);
			}
			break;
			
// 2
	case 2:
			if global.rating_A2==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 3
	case 3:
			if global.rating_A3==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 4
	case 4:
			if global.rating_A4==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 5
	case 5:
			if global.rating_A5==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 6
	case 6:
			if global.rating_A6==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 7
	case 7:
			if global.rating_A7==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 8
	case 8:
			if global.rating_A8==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 9
	case 9:
			if global.rating_A9==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 10
	case 10:
			if global.rating_A10==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 11
	case 11:
			if global.rating_A11==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 12
	case 12:
			if global.rating_A12==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 13
	case 13:
			if global.rating_A13==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 14
	case 14:
			if global.rating_A14==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 15
	case 15:
			if global.rating_A15==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 16
	case 16:
			if global.rating_A16==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 17
	case 17:
			if global.rating_A17==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 18
	case 18:
			if global.rating_A18==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 19
	case 19:
			if global.rating_A19==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
// 20
	case 20:
			if global.rating_A20==4{
			chrome_frame += 0.2; // animation speed
draw_sprite_ext(
    Spr_inforect_chrome,
    floor(chrome_frame) mod sprite_get_number(Spr_inforect_chrome),
    570,200,1,1.5,0,c_white,1
);
			}
			break;
			
			
			
		
}







}




switch (myPlace)
{
    case 1:
       var start_index = 0;
      var  key_count = 2;
	  
       var cam_start_index = 0;
      var  cam_count = 2;
	  
	  var user_time=global.last_time_A1
	   var time_to_beat=global.time_to_beat_A1
	   
	   	 var user_clones=global.total_clones_A1
	   var clones_to_beat=global.max_clones_A1
	   
	   var rating= global.rating_A1
	   
    break;

    case 2:
       var start_index = 2;
      var  key_count = 1;
	  
	  var cam_start_index = 2;
      var  cam_count = 1;
	  	  var user_time=global.last_time_A2
	   var time_to_beat=global.time_to_beat_A2
	  
	  	   	 var user_clones=global.total_clones_A2
	   var clones_to_beat=global.max_clones_A2
	   
	      var rating= global.rating_A2
	  
    break;
    case 3:
       var start_index = 3;
      var  key_count = 1;
	  
	  var cam_start_index = 3;
      var  cam_count = 1;
	  
	    	  var user_time=global.last_time_A3
	   var time_to_beat=global.time_to_beat_A3
	   
	   	   	 var user_clones=global.total_clones_A3
	   var clones_to_beat=global.max_clones_A3
	   
	      var rating= global.rating_A3
	   
    break;
    case 4:
       var start_index = 4;
      var  key_count = 1;
	  
	  	  var cam_start_index = 4;
      var  cam_count = 1;
	  
	    	  var user_time=global.last_time_A4
	   var time_to_beat=global.time_to_beat_A4
	   
	    	   	 var user_clones=global.total_clones_A4
	   var clones_to_beat=global.max_clones_A4
	   
	      var rating= global.rating_A4
    break;
    case 5:
       var start_index = 5;
      var  key_count = 2;
	  
	  var cam_start_index = 5;
      var  cam_count = 3;
	  
	    	  var user_time=global.last_time_A5
	   var time_to_beat=global.time_to_beat_A5
	  
	  
	   	   	 var user_clones=global.total_clones_A5
	   var clones_to_beat=global.max_clones_A5
	   
	      var rating= global.rating_A5
    break;
    case 6:
       var start_index = 7;
      var  key_count = 1;
	    
	  var cam_start_index = 8;
      var  cam_count = 2;
	  
	    	  var user_time=global.last_time_A6
	   var time_to_beat=global.time_to_beat_A6
	   
	    	   	 var user_clones=global.total_clones_A6
	   var clones_to_beat=global.max_clones_A6
	  
	     var rating= global.rating_A6
    break;
    case 7:
       var start_index = 8;
      var  key_count = 1;
	  
	  	    
	  var cam_start_index = 10;
      var  cam_count = 2;
	  
	    	  var user_time=global.last_time_A7
	   var time_to_beat=global.time_to_beat_A7
	  
	   	   	 var user_clones=global.total_clones_A7
	   var clones_to_beat=global.max_clones_A7
	   
	      var rating= global.rating_A7
    break;
    case 8:
       var start_index =9;
      var  key_count = 1;
	  	  	    
	  var cam_start_index = 12;
      var  cam_count = 2;
	  
	   var user_time=global.last_time_A8
	   var time_to_beat=global.time_to_beat_A8
	    	   	 var user_clones=global.total_clones_A8
	   var clones_to_beat=global.max_clones_A8
	   
	      var rating= global.rating_A8
	  
    break;
    case 9:
       var start_index =10;
      var  key_count = 1;
	  	  	    
	  var cam_start_index = 14;
      var  cam_count = 2;
	  
	  var user_time=global.last_time_A9
	   var time_to_beat=global.time_to_beat_A9
	    	   	 var user_clones=global.total_clones_A9
	   var clones_to_beat=global.max_clones_A9
	    var rating= global.rating_A9
	  
    break;
    case 10:
       var start_index =11;
      var  key_count = 2;
	  	  	  	    
	  var cam_start_index = 16;
      var  cam_count = 2;
	  
	  var user_time=global.last_time_A10
	   var time_to_beat=global.time_to_beat_A10
	    	   	 var user_clones=global.total_clones_A10
	   var clones_to_beat=global.max_clones_A10
	    var rating= global.rating_A10
	  
    break;
    case 11:
       var start_index =13;
      var  key_count = 2;
	  
	  	  	  	    
	  var cam_start_index = 18;
      var  cam_count = 2;
	  
	  	  var user_time=global.last_time_A11
	   var time_to_beat=global.time_to_beat_A11
	   	   	 var user_clones=global.total_clones_A11
	   var clones_to_beat=global.max_clones_A11
	    var rating= global.rating_A11
    break;
    case 12:
       var start_index =15;
      var  key_count = 1;
	  	  	  	  	    
	  var cam_start_index = 20;
      var  cam_count = 2;
	  	  var user_time=global.last_time_A12
	   var time_to_beat=global.time_to_beat_A12
	   	   	   	 var user_clones=global.total_clones_A12
	   var clones_to_beat=global.max_clones_A12
	    var rating= global.rating_A12
	  
    break;
    case 13:
       var start_index =16;
      var  key_count = 2;
	  
	    	  	  	  	    
	  var cam_start_index = 22;
      var  cam_count = 3;
	  
	  	  var user_time=global.last_time_A13
	   var time_to_beat=global.time_to_beat_A13
	   	   	   	 var user_clones=global.total_clones_A13
	   var clones_to_beat=global.max_clones_A13
	    var rating= global.rating_A13
	  
    break;
    case 14:
       var start_index =18;
      var  key_count = 2;
	  	    	  	  	  	    
	  var cam_start_index = 25;
      var  cam_count = 2;
	  
	  	  var user_time=global.last_time_A14
	   var time_to_beat=global.time_to_beat_A14
	   	   	   	 var user_clones=global.total_clones_A14
	   var clones_to_beat=global.max_clones_A14
	   var rating= global.rating_A14
    break;
    case 15:
       var start_index =20;
      var  key_count = 2;
	    	    	  	  	  	    
	  var cam_start_index = 27;
      var  cam_count = 2;
	  
	  	  var user_time=global.last_time_A15
	   var time_to_beat=global.time_to_beat_A15
	   	   	   	 var user_clones=global.total_clones_A15
	   var clones_to_beat=global.max_clones_A15
	    var rating= global.rating_A15
	  
    break;
    case 16:
       var start_index =22;
      var  key_count = 1;
	      	    	  	  	  	    
	  var cam_start_index = 29;
      var  cam_count = 4;
	  
	  	  var user_time=global.last_time_A16
	   var time_to_beat=global.time_to_beat_A16
	   	   	   	 var user_clones=global.total_clones_A16
	   var clones_to_beat=global.max_clones_A16
	   var rating= global.rating_A16
	  
    break;
    case 17:
       var start_index =23;
      var  key_count = 2;
	      	    	  	  	  	    
	  var cam_start_index = 33;
      var  cam_count = 3;
	  
	  	  var user_time=global.last_time_A17
	   var time_to_beat=global.time_to_beat_A17
	   	   	   	 var user_clones=global.total_clones_A17
	   var clones_to_beat=global.max_clones_A17
	    var rating= global.rating_A17
	  
    break;
    case 18:
       var start_index =25;
      var  key_count = 1;
	      	    	  	  	  	    
	  var cam_start_index = 36;
      var  cam_count = 2;
	  
	  	  var user_time=global.last_time_A18
	   var time_to_beat=global.time_to_beat_A18
	   	   	   	 var user_clones=global.total_clones_A18
	   var clones_to_beat=global.max_clones_A18
	    var rating= global.rating_A18
	  
    break;
    case 19:
       var start_index =26;
      var  key_count = 1;
	  
	  	  var cam_start_index = 38;
      var  cam_count = 3;
	  
	  
	  	  var user_time=global.last_time_A19
	   var time_to_beat=global.time_to_beat_A19
	   	   	   	 var user_clones=global.total_clones_A19
	   var clones_to_beat=global.max_clones_A19
	    var rating= global.rating_A19
	  
    break;
    case 20:
       var start_index =27;
      var  key_count = 1;
	    
	  	  var cam_start_index = 41;
      var  cam_count = 4;
	
		  var user_time=global.last_time_A20
	   var time_to_beat=global.time_to_beat_A20
	   	   	   	 var user_clones=global.total_clones_A20
	   var clones_to_beat=global.max_clones_A20
	    var rating= global.rating_A20
	
    break;
}

if (draw_stats)
{
	
	
	///Rating
draw_set_halign(fa_center)




medal_frame += 0.2; // animation speed
draw_sprite_ext(
    global.rating_medal[rating],
    floor(medal_frame) mod sprite_get_number(global.rating_medal[rating]),
    570,68,1,1,0,c_white,1
);
	
	draw_set_alpha(1)
draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
draw_text(570,90,"Level  "+string(n))
	
	///titles
	draw_set_halign(fa_left)
	draw_text(524,108,"Llaves")
	
    var base_x = 526;
    var base_y = 128;
    var spacing = 12;

    for (var k = 0; k < key_count; k++)
    {
        var global_index = start_index + k;
        var spr = global.KeyNumber[global_index] ? Spr_keys_1 : Spr_keys_off;

        draw_sprite_ext(spr, 0, base_x + (k * spacing), base_y, 1, 1, 0, c_white, 1);
    }
	
	///titles
	draw_set_halign(fa_left)
	draw_text(524,148,"Cámaras")
    var base_x_cam = 532;
    var base_y_cam = 166;
    var spacing_cam = 16;

    for (var kcam = 0; kcam < cam_count; kcam++)
    {
        var global_index_cam = cam_start_index + kcam;
        var spr2 = global.CamNumber[global_index_cam] ? Spr_camera : Spr_camera_off;

        draw_sprite_ext(spr2, 0, base_x_cam + (kcam * spacing_cam), base_y_cam, -1, 1, 0, c_white, 1);
    }
	
	draw_text(524,184,"Tiempo Meta")
	var total_ms2 =time_to_beat
	if (total_ms2 > 0)
{
    var minutes2 = total_ms2 div 60000;
    var seconds2 = (total_ms2 div 1000) mod 60;
    var milliseconds2 = (total_ms2 div 10) mod 100;

    var min_str2 = (minutes2 < 10) ? "0" + string(minutes2) : string(minutes2);
    var sec_str2 = (seconds2 < 10) ? "0" + string(seconds2) : string(seconds2);
    var ms_str2  = (milliseconds2 < 10) ? "0" + string(milliseconds2) : string(milliseconds2);

    draw_text(524, 200, min_str2 + ":" + sec_str2 + ":" + ms_str2);
}
else
{
    draw_text(524, 200, "--:--:--");
}
	
	
	
	
		draw_text(524,216,"Mejor Tiempo")
	var total_ms = user_time
	if (total_ms > 0)
{
    var minutes = total_ms div 60000;
    var seconds = (total_ms div 1000) mod 60;
    var milliseconds = (total_ms div 10) mod 100;

    var min_str = (minutes < 10) ? "0" + string(minutes) : string(minutes);
    var sec_str = (seconds < 10) ? "0" + string(seconds) : string(seconds);
    var ms_str  = (milliseconds < 10) ? "0" + string(milliseconds) : string(milliseconds);

    draw_text(524, 232, min_str + ":" + sec_str + ":" + ms_str);
}
else
{
    draw_text(524, 232, "--- :--- :---");
}
	
	
		draw_text(524,248,"Clones Objetivo")

    draw_text(524, 264,string(clones_to_beat));
	
	
	
		draw_text(524,280,"Clones Generados")

    draw_text(524, 296,string(user_clones));
	
	
	
	
}

draw_self()