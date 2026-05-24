if keyboard_check_pressed(vk_escape) {
    layer_sequence_create("Transition", room_width/2,  room_height/2, sq_trans1)
    global.has_transition = true
}