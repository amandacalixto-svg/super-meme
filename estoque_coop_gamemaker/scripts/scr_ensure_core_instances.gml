/// scr_ensure_core_instances()
function scr_ensure_core_instances() {
    static _last_mp = -1;
    static _last_room = -1;

    var _layer = scr_get_instance_layer();

    if (!instance_exists(obj_player1)) {
        var _p1 = scr_get_spawn_point(room, 1);
        global.player1_id = instance_create_layer(_p1[0], _p1[1], _layer, obj_player1);
    } else {
        global.player1_id = instance_find(obj_player1, 0);
    }

    if (global.multiplayer) {
        if (!instance_exists(obj_player2)) {
            var _p2 = scr_get_spawn_point(room, 2);
            global.player2_id = instance_create_layer(_p2[0], _p2[1], _layer, obj_player2);
        } else {
            global.player2_id = instance_find(obj_player2, 0);
        }
    } else {
        if (instance_exists(obj_player2)) {
            with (obj_player2) instance_destroy();
        }
        global.player2_id = noone;
    }

    if (room == rm_supermarket && global.supermarket_spawn_enabled) {
        if (!instance_exists(obj_npc_spawner)) {
            instance_create_layer(32, 32, _layer, obj_npc_spawner);
        }
    }

    if (room == rm_manager_office) {
        if (!instance_exists(obj_manager_claudemir)) {
            instance_create_layer(room_width * 0.55, room_height * 0.45, _layer, obj_manager_claudemir);
        }
    } else {
        global.manager_menu_open = false;
    }

    var _need_layout = (_last_mp != global.multiplayer) || (_last_room != room);
    if (_need_layout) {
        scr_setup_splitscreen();
        _last_mp = global.multiplayer;
        _last_room = room;
    } else {
        // Mantem cameras travadas no player correto sem reconstruir viewports.
        if (camera_exists(global.cam_p1) && instance_exists(global.player1_id)) {
            camera_set_view_target(global.cam_p1, global.player1_id);
        }
        if (camera_exists(global.cam_p2) && instance_exists(global.player2_id)) {
            camera_set_view_target(global.cam_p2, global.player2_id);
        }
    }
}
