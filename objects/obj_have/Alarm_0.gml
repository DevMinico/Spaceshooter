if currente_have <= array_length(haves) - 1 {
    layer_sequence_create("Sequences", 0, 0, haves[currente_have])
    currente_have++
    alarm[0] = game_get_speed(gamespeed_fps) * 4
}
