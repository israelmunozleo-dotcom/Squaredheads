/// @description Insert description here
// You can write your code in this editor
draw_self()


draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)

	 if gamepad_is_connected(0){
draw_text(x,y,"Mantén'B' para regresar")
	 }else{
	draw_text(x,y,"Mantén click para regresar")	 
	 }


