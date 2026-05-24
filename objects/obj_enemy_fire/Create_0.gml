vspeed = 4

die = function() {
    instance_destroy()
    instance_create_layer(x, y, "Particles", obj_part_fire, {
        image_angle: random(359)
    })
}