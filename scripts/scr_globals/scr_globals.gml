randomise()

global.debug = false
global.destine = rm_initial
global.has_transition = false

function destroy_effect(particle = obj_explosion) {
    instance_create_layer(x, y, "Particles", particle)
}

function scheenshake(_trembles) {
    if !instance_exists(obj_screenshake) {
        return
    }
    
    with (obj_screenshake) { 
        if _trembles > trembles {
            trembles = _trembles
        }
    }
}

function init_effect() {
    xscale = 1
    yscale = 1
}

function effect(_xscale = 1.5, _yscale = .7) {
    xscale = _xscale
    yscale = _yscale
}

function effect_normlize() {
    xscale = lerp(xscale, 1, .4)
    yscale = lerp(yscale, 1, .4)
}

function draw_effect() {
    draw_sprite_ext(sprite_index, image_index,x ,y, xscale, yscale , image_angle, image_blend, image_alpha)
}

function init_in_fire() {
    in_fire = 0
}

function up_in_fire() {
    in_fire = 3
}

function decrement_in_fire() {
    if (in_fire > 0) in_fire--
}

function draw_in_fire(fn = draw_self) {
    if in_fire > 0 {
        shader_set(sh_white)
        fn()
        shader_reset()
    } else {
        fn()
    }
}

function snd_effect(snd) {
    var _pitch = random_range(.9, 1.1)
    audio_play_sound(snd, 0, false, , , _pitch)
}


function go_to() {
    room_goto(global.destine)
}

function finish_transition(){
    global.has_transition = false
}




