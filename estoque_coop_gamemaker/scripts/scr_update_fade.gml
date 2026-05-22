/// scr_update_fade()
function scr_update_fade() {
    if (!global.fade_active) return;

    global.fade_alpha += 0.06 * global.fade_dir;

    if (global.fade_dir == 1 && global.fade_alpha >= 1) {
        global.fade_alpha = 1;
        room_goto(global.fade_target_room);
        global.fade_dir = -1;
    } else if (global.fade_dir == -1 && global.fade_alpha <= 0) {
        global.fade_alpha = 0;
        global.fade_active = false;
    }
}
