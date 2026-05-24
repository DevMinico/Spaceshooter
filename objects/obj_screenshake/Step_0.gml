if trembles > 0.1 {
    var _x = random_range(-trembles, trembles)
    var _y = random_range(-trembles, trembles)
    
    view_set_xport(view_current, _x)
    view_set_yport(view_current, _y)
} else {
    trembles = 0
    view_set_xport(view_current, 0)
    view_set_yport(view_current, 0)
}

trembles = lerp(trembles, 0, .1)