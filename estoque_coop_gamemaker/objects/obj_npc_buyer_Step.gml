// obj_npc_buyer - Step
if (global.nav_grid == -1 || !instance_exists(obj_npc_stop)) exit;

if (state == 0) {
    if (target_stop == noone || !instance_exists(target_stop)) {
        // Executiva pode forcar saida com mais frequencia
        if (direct_exit && random(1) < 0.35) {
            target_stop = scr_pick_npc_stop(["saida"]);
        }

        if (target_stop == noone) {
            target_stop = scr_pick_npc_stop(pref_tags);
        }

        if (target_stop != noone) {
            if (mp_grid_path(global.nav_grid, pth, x, y, target_stop.x, target_stop.y, true)) {
                path_start(pth, spd, path_action_stop, false);
            }
        }
    }

    if (target_stop != noone && point_distance(x, y, target_stop.x, target_stop.y) < 10) {
        path_end();

        var _min_w = max(1, floor(room_speed * wait_mul));
        var _max_w = max(_min_w + 1, floor(room_speed * 3 * wait_mul));
        wait_timer = irandom_range(_min_w, _max_w);

        // Pai de familia tende a "travar" corredor por mais tempo
        if (block_lane) wait_timer += irandom(room_speed * 2);

        state = 1;
    }
} else {
    wait_timer--;

    if (wait_timer <= 0) {
        state = 0;
        target_stop = noone;
    }
}
