/// @description Insert description here
// You can write your code in this editor
if room!=Rm_MainMenu{

draw_set_font(Fnt_textbox_big)

///TÍtulo
if global.Stage_1{draw_set_font(Fnt_textbox_big){
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_black)
	draw_text_ext(room_width/2-64,room_height/4-6,"MUNDO 1: LAS MINAS DE ENERGÍA",16,300)
	draw_set_colour(c_white)
draw_text_ext(room_width/2-64,room_height/4-8,"MUNDO 1: LAS MINAS DE ENERGÍA",16,300)
}
}
///TÍtulo
if global.Stage_2{draw_set_font(Fnt_textbox_big){
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_black)
	draw_text_ext(room_width/2-64,room_height/4-6,"MUNDO 2: BASE MILITAR DEL BOSQUE",16,500)
	draw_set_colour(c_white)
draw_text_ext(room_width/2-64,room_height/4-8,"MUNDO 2: BASE MILITAR DEL BOSQUE",16,500)
}
}
}