


draw_text(room_width/2,room_height/10,string("MATERIA CUANTICA RECOLECTADA = "+string(global.CollectedKeys)))
draw_text(room_width/2,room_height/7,string("UNIVERSO NOMBRE"))
draw_text(room_width/2-600,room_height/5,string("GRAVEDAD DETECTADA = "+string(global.GravityMeter)))
draw_text(room_width/2,room_height/5,string("VELOCIDAD DETECTADA = "+string(global.RunSpeedMeter)))
draw_text(room_width/2+600,room_height/5,string("SALTO DETECTAD0 = "+string(global.JumpSpeedMeter)))


draw_set_font(Fnt_textbox)
draw_set_halign(fa_center)
draw_set_valign(fa_middle)

