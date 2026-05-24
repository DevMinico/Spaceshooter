
if global.debug {  
    draw_text(10, 10, "Level do tiro: " + string(fire_level))
    draw_text(10, 25, "Tem escudo: " + string(shield_intance))
}

draw_icon(spr_gui_vida, life, 20)
draw_icon(spr_gui_escudo, shield, 45)
