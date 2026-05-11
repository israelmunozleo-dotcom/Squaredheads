/// @description Insert description here
// You can write your code in this editor
draw_set_colour(c_white)
draw_set_alpha(1);
draw_set_font(Fnt_textbox)
if myType=DoorType.Proximity{
draw_sprite(Spr_door_indicator_prox,0,x+sprite_width/2,y-16)
}else if myType=DoorType.Effectivness{
draw_sprite(Spr_door_indicator_nrg,0,x+sprite_width/2,y-16)	
draw_text(x+sprite_width/2,y-10,string(global.effectivness)+ "/"+string(reqEffectivness)) 
}

draw_sprite(Spr_indicator_screen,-1,x+sprite_width/2,y-16)	
draw_self()