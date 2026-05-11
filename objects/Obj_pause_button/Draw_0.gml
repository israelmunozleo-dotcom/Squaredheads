/// @description Insert description here
// You can write your code in this editor
draw_self()


draw_set_font(Fnt_textbox)
draw_set_valign(fa_middle)
draw_set_halign(fa_center)
draw_set_colour(c_white)
 if myType ==ButtonTypePause.Continue{
	 
draw_text(x,y,"Continuar")

 }

 if myType ==ButtonTypePause.Retry{
	 
draw_text(x,y,"Reintentar")

 }

 if myType ==ButtonTypePause.Liberation{
	 
draw_text(x,y,"Liberación")

 }

 if myType ==ButtonTypePause.BackToMenu{
	 
draw_text(x,y,"Regresar al menú")

 }

