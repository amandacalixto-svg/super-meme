// obj_player_parent - Step
// Requer player_slot = 1 (P1) ou 2 (P2) no Create do objeto filho.
var _slot = player_slot;
var _ix = (_slot == 1) ? global.in_p1_x : global.in_p2_x;
var _iy = (_slot == 1) ? global.in_p1_y : global.in_p2_y;
var _interact = (_slot == 1) ? global.in_p1_interact : global.in_p2_interact;

// Enquanto menu do Claudemir estiver aberto, congelar locomocao dos players.
if (room == rm_manager_office && global.manager_menu_open) {
    if (_interact) global.manager_menu_open = false;
    exit;
}

var _len = point_distance(0, 0, _ix, _iy);
if (_len > 0) {
    _ix /= _len;
    _iy /= _len;
}

var _spd = 2.2;
if (global.upgrades.lighting.bought) _spd += 0.3;

if (!place_meeting(x + _ix * _spd, y, obj_shelf)) x += _ix * _spd;
if (!place_meeting(x, y + _iy * _spd, obj_shelf)) y += _iy * _spd;

if (_interact) {
    // Porta supermercado <-> almoxarifado
    var _door_s = instance_place(x, y, obj_door_supermarket);
    if (_door_s != noone) {
        if (room == rm_supermarket) {
            scr_start_fade_to_room(rm_warehouse);
        } else {
            scr_start_fade_to_room(rm_supermarket);
        }
        exit;
    }

    // Porta gerente <-> supermercado
    var _door_m = instance_place(x, y, obj_door_manager);
    if (_door_m != noone) {
        if (room == rm_manager_office) {
            scr_start_fade_to_room(rm_supermarket);
        } else {
            scr_start_fade_to_room(rm_manager_office);
        }
        exit;
    }

    // Interacao com Claudemir
    if (room == rm_manager_office && instance_exists(obj_manager_claudemir)) {
        var _mgr = instance_nearest(x, y, obj_manager_claudemir);
        if (_mgr != noone && point_distance(x, y, _mgr.x, _mgr.y) < 42) {
            global.manager_menu_open = true;
            global.manager_focus_player = _slot;
            exit;
        }
    }

    // Reposicao de prateleira
    var _shelf = instance_nearest(x, y, obj_shelf);
    if (_shelf != noone && point_distance(x, y, _shelf.x, _shelf.y) < 28) {
        scr_restock_category(_shelf.category_key, _slot);
    }
}
