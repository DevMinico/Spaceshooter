life = 10
time_to_fire = 2 * game_get_speed(gamespeed_fps)
create_in_sequence = in_sequence

time_await = game_get_speed(gamespeed_fps) * .5
timer_await = 0

count = 0

init_effect()
init_in_fire()

fire = function() {
    if !instance_exists(obj_player) {
        return
    }
    
    var _dir = point_direction(x, y, obj_player.x, obj_player.y)
    var _fire = instance_create_layer(x, y, "Fire", obj_enemy_fire_3)
    _fire.direction = _dir
    _fire.image_angle = _dir + 90
}

fire2 = function() {
    var _angle = 225
    repeat (3) {
        var _fire = instance_create_layer(x, y, "Fire", obj_enemy_fire_3)
        _fire.direction = _angle
        _angle += 45
    }
}

die = function() {
    life--
    if life > 0 {
        return
    }
    
    var _chance = random(100)
    destroy_effect()
    
    if _chance > 90 {
        instance_create_layer(x, y, "Power_up", obj_power_up)
    }
    
    instance_destroy()
}

state = "chegando"
state_machine = function() {
    switch (state) {
    	case "chegando": {
            if y < 60 {
                vspeed = 1
            } else {
                state = "carregando"
            }
            break
        } 
            
        case "carregando": {
            vspeed = 0
            timer_await++
            
            if timer_await >= time_await {
                snd_effect(snd_laser2)
                state = choose("atirando", "atirando2")
                count++
            }
            break
        } 
        
        case "atirando": {
            if count > 3 {
                state = "fugindo"
                return
            }
            fire()
            state = "carregando"
            timer_await = 0
            break
        }
        
        case "atirando2": { 
            if count > 3 {
                state = "fugindo"
                return
            }
            fire2()
            state = "carregando"
            timer_await = 0
            break
        }
        
        case "fugindo": { 
            vspeed = -1
            
            if y < -60 {
                state = "chegando"
                count = 0
            }
            break
        }
    }
}