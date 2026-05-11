
if global.timeStarted{
var total_ms = floor(time_ms);

var minutes = total_ms div 60000;
var seconds = (total_ms div 1000) mod 60;
var milliseconds = (total_ms div 10) mod 100;

// Manual padding
var min_str = (minutes < 10) ? "0" + string(minutes) : string(minutes);
var sec_str = (seconds < 10) ? "0" + string(seconds) : string(seconds);
var ms_str  = (milliseconds < 10) ? "0" + string(milliseconds) : string(milliseconds);
draw_set_font(Fnt_timer)
var center_x = display_get_gui_width() / 2;



draw_set_colour(c_black)
draw_text(center_x, 112, min_str + ":" + sec_str + ":" + ms_str);
draw_set_colour(c_white)
draw_text(center_x, 104, min_str + ":" + sec_str + ":" + ms_str);
draw_set_colour(c_black)
draw_text(center_x, 64,"LEVEL:"+string(myRoom));
draw_set_colour(c_white)
draw_text(center_x, 56,"LEVEL:"+string(myRoom));
draw_set_colour(c_black)
draw_text(center_x, 164,"CLONES:"+string(clones));
draw_set_colour(c_white)
draw_text(center_x, 156,"CLONES:"+string(clones));
}