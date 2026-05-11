/// @description Insert description here
// You can write your code in this editor
draw_self()
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

if gamepad_is_connected(0){
if myType=ButtonTypeStage.LB{
	draw_text(x,y+4,"LB")
	
}else if myType=ButtonTypeStage.RB{
		draw_text(x,y+4,"RB")
	
	
}
}