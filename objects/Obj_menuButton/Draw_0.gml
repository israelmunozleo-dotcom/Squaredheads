/// @description Insert description here
// You can write your code in this editor
draw_self()


draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
 if myType ==ButtonType.ChooseChapter{
	 
draw_text(x,y,"Elige capitulo")

 }

 if myType ==ButtonType.ExitGame{
	 
draw_text(x,y,"Abandonar juego")

 }
 if myType ==ButtonType.Liberation{
	 
draw_text(x,y,"Liberación")

 }
 if myType ==ButtonType.Options{
	 
draw_text(x,y,"Opciones")

 }
