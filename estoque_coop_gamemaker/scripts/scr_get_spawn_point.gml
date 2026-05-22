/// scr_get_spawn_point(_room, _player_slot)
function scr_get_spawn_point(_room, _player_slot) {
    var _x = 160;
    var _y = 160;

    switch (_room) {
        case rm_warehouse:
            if (global.fade_origin_room == rm_supermarket) {
                _x = 120;
                _y = 90;
            } else {
                _x = 210;
                _y = 250;
            }
        break;

        case rm_supermarket:
            if (global.fade_origin_room == rm_manager_office) {
                _x = room_width - 180;
                _y = room_height - 170;
            } else {
                _x = 140;
                _y = room_height - 120;
            }
        break;

        case rm_manager_office:
            _x = 130;
            _y = room_height - 120;
        break;
    }

    if (_player_slot == 2) _x += 34;

    return [_x, _y];
}
