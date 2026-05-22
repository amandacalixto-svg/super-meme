/// scr_start_fade_to_room(_room)
function scr_start_fade_to_room(_room) {
    if (global.fade_active) return;

    global.fade_origin_room = room;
    global.fade_active = true;
    global.fade_target_room = _room;
    global.fade_dir = 1;
}
