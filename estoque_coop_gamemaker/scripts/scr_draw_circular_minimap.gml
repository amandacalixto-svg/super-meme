/// scr_draw_circular_minimap(_view_index, _gui_x, _gui_y, _diameter)
/// Desenha minimapa circular usando surface + mascara alpha.
function scr_draw_circular_minimap(_view_index, _gui_x, _gui_y, _diameter) {
    if (!view_enabled || !view_visible[_view_index]) return;

    var _cam = view_camera[_view_index];
    if (!camera_exists(_cam)) return;

    static _map_surf = -1;
    static _mask_surf = -1;
    static _size = -1;

    var _size_now = max(16, _diameter);

    if (!surface_exists(_map_surf) || !surface_exists(_mask_surf) || _size != _size_now) {
        if (surface_exists(_map_surf)) surface_free(_map_surf);
        if (surface_exists(_mask_surf)) surface_free(_mask_surf);

        _map_surf = surface_create(_size_now, _size_now);
        _mask_surf = surface_create(_size_now, _size_now);
        _size = _size_now;

        surface_set_target(_mask_surf);
        draw_clear_alpha(c_black, 0);
        draw_set_color(c_white);
        draw_circle(_size * 0.5, _size * 0.5, _size * 0.5 - 1, false);
        surface_reset_target();
    }

    surface_set_target(_map_surf);
    draw_clear_alpha(c_black, 0);

    var _bg = make_color_rgb(20, 30, 35);
    if (variable_global_exists("palette")) _bg = global.palette.retro_ui_blue;

    draw_set_color(_bg);
    draw_rectangle(0, 0, _size, _size, false);

    var _sx = _size / room_width;
    var _sy = _size / room_height;

    draw_set_color(make_color_rgb(90, 90, 90));
    with (obj_shelf) {
        draw_rectangle(x * _sx - 2, y * _sy - 2, x * _sx + 2, y * _sy + 2, false);
    }

    if (instance_exists(obj_player1)) {
        draw_set_color(c_lime);
        draw_circle(obj_player1.x * _sx, obj_player1.y * _sy, 2, false);
    }

    if (instance_exists(obj_player2)) {
        draw_set_color(c_aqua);
        draw_circle(obj_player2.x * _sx, obj_player2.y * _sy, 2, false);
    }

    with (obj_door_manager) {
        draw_set_color(c_yellow);
        draw_rectangle(x * _sx - 2, y * _sy - 2, x * _sx + 2, y * _sy + 2, false);
    }

    surface_reset_target();

    var _dx = _gui_x - (_size * 0.5);
    var _dy = _gui_y - (_size * 0.5);

    draw_surface(_mask_surf, _dx, _dy);
    gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);
    draw_surface(_map_surf, _dx, _dy);
    gpu_set_blendmode(bm_normal);

    draw_set_color(c_white);
    draw_circle(_gui_x, _gui_y, _size * 0.5, true);
}
