player_controller()
fire_controller()

toggle_debug()
has_shield()

if keyboard_check_pressed(vk_enter) {
    loses_life()
}

if keyboard_check_pressed(vk_backspace) {
    room_restart()
}

if keyboard_check_pressed(ord("E")) {
    create_shield()
}

effect_normlize()
decrement_in_fire()