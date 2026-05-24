time_to_fire = random_range(2, 4) * game_get_speed(gamespeed_fps)
create_in_sequence = in_sequence

alarm[0] = time_to_fire

fire = function() {
    snd_effect(snd_laser2)
    instance_create_layer(x, y, "Fire", obj_enemy_fire)
    alarm[0] = time_to_fire
}

die = function() {
    var _chance = random(100)
    destroy_effect()
    
    if _chance > 90 {
        instance_create_layer(x, y, "Power_up", obj_power_up)
    }
    
    snd_effect(snd_explosion)
}

init_effect()