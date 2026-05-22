/// scr_pick_npc_stop(_preferred_tags)
/// Escolhe um ponto obj_npc_stop priorizando tags de secao.
function scr_pick_npc_stop(_preferred_tags) {
    var _preferred = [];
    var _fallback = [];

    var _count = instance_number(obj_npc_stop);
    for (var i = 0; i < _count; i++) {
        var _s = instance_find(obj_npc_stop, i);
        array_push(_fallback, _s);

        if (variable_instance_exists(_s, "stop_tag")) {
            for (var t = 0; t < array_length(_preferred_tags); t++) {
                if (_s.stop_tag == _preferred_tags[t]) {
                    array_push(_preferred, _s);
                    break;
                }
            }
        }
    }

    if (array_length(_preferred) > 0) {
        return _preferred[irandom(array_length(_preferred) - 1)];
    }

    if (array_length(_fallback) > 0) {
        return _fallback[irandom(array_length(_fallback) - 1)];
    }

    return noone;
}
