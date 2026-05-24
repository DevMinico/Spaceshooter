current = 0
marge = 20

menu_options = [
    "Play", "Tutorial", "Exit"
]


controller = function() {
    if keyboard_check_pressed(vk_up) {
        current--
        audio_play_sound(snd_zap, 0, false)
        marge = 0
    }    
    
    if keyboard_check_pressed(vk_down) {
        current++
        audio_play_sound(snd_zap, 0, false)
        marge = 0
    }
    
    if keyboard_check_pressed(vk_enter) {
        switch (current) {
        	case 0:
                layer_sequence_create("Transition",  room_width/2,  room_height/2, sq_trans1)
                global.destine = rm_game
                global.has_transition = true
            break
        
            case 1:
                layer_sequence_create("Transition",  room_width/2,  room_height/2, sq_trans1)
                global.destine = rm_tutorial
                global.has_transition = true
            break
        
            case 2:
                game_end()
            break
        }
    }
    
    current = clamp(current, 0, array_length(menu_options) - 1)
    marge = lerp(marge, 20, .1)
}

draw = function() {
    if global.has_transition {
        return
    }
    draw_set_valign(1)

    array_foreach(menu_options, function(op, i) {
        var _height = display_get_gui_height()/2
        var _height_font = string_height("I")
        
        var _marge = 0
        
        if current == i {
            draw_set_colour(c_red)
            _marge = marge
        }
        
        draw_text(20 + _marge, _height + (_height_font * i *  1.6), op)
        draw_set_colour(-1)
    })
    
    draw_set_valign(0)
}