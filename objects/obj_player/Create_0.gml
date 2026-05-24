audio_stop_all()
audio_play_sound(music, 0, true)

velocity = 3

life = 3
shield = 3
fire_level = 1

shield_intance = noone

time_for_fire = 10
timer_for_fire = 0

time_invicible = 30
timer_invicible = 0

init_in_fire()
init_effect()

layer_sequence_create("Transition", x, y, sq_trans2)
global.destine = rm_initial

player_controller = function() {
    timer_invicible--;
    
    var _up, _down, _left, _right, _fire;
    
    _up    = keyboard_check(ord("W"))
    _down  = keyboard_check(ord("S"))
    _left  = keyboard_check(ord("A"))
    _right = keyboard_check(ord("D"))
    _fire  = keyboard_check(vk_space)
    
    var _vh = _right - _left
    var _vv = _down - _up
    
    x += _vh * velocity
    y += _vv * velocity
    
    limit_player()
    
    timer_for_fire--
    if _fire and timer_for_fire <= 0 {
        fire()
        timer_for_fire = time_for_fire
    }
}



fire = function () {
    player_fire = [
        player_fire_one,
        player_fire_two,
        player_fire_three
    ]
    
    effect()
    snd_effect(snd_laser1)
    
    player_fire[fire_level-1]()
}

fire_controller = function () {
    if keyboard_check_pressed(vk_up) and fire_level < 3 {
        fire_level++
    }
    if keyboard_check_pressed(vk_down) and fire_level > 1 {
        fire_level--
    }
}

limit_player = function () {
    x = clamp(x, 21, 267)
    y = clamp(y, 19, 493)
}

player_fire_one = function() {
    instance_create_layer(x, y, "Fire", obj_fire)
}

player_fire_two = function() {
    instance_create_layer(x-5, y, "Fire", obj_fire)
    instance_create_layer(x+5, y, "Fire", obj_fire)
}

player_fire_three = function() {
    instance_create_layer(x-8, y, "Fire", obj_fire)
    instance_create_layer(x, y, "Fire", obj_fire)
    instance_create_layer(x+8, y, "Fire", obj_fire)
}

up_fire_level = function (){
    if fire_level >= 3 { 
        return
    }
    
    fire_level++
}

toggle_debug = function () {
    if keyboard_check_pressed(vk_tab) {
        global.debug = !global.debug
    }
}

draw_icon = function(sprite = spr_gui_vida, count = 1, y = 20) {
    for (var i = 0; i < count; i++) {
        var _padding = 28 * i
        var _height = window_get_height() - y
        draw_sprite_ext(sprite, 0, 20 + _padding, _height, 1, 1, 0, c_white, .5)
    }
}

loses_life = function () {
    if shield_intance {
        return
    }
    
    if (timer_invicible > 0) {
        return
    }
    
    scheenshake(20)
    effect()
    up_in_fire()
    
    life--
    timer_invicible = time_invicible
    
    if life <= 0 {
        scheenshake(100)
        instance_create_layer(x, y, "Particles", obj_part_explosion_player)
        instance_destroy()
    }
}

loses_shield = function () {
    if shield > 0 {     
        shield--
    }
}

create_shield = function() {
    if !shield_intance and shield > 0 {
        shield_intance = instance_create_layer(x, y, "Shield", obj_shield)
        shield--
    }
}

has_shield = function() {
    if instance_exists(shield_intance) {
        shield_intance.x = x
        shield_intance.y = y
    } else {
        shield_intance = noone
    }
}