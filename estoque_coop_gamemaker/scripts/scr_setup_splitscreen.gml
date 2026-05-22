/// scr_setup_splitscreen()
function scr_setup_splitscreen() {
    view_enabled = true;

    var _sw = max(1, window_get_width());
    var _sh = max(1, window_get_height());

    if (!camera_exists(global.cam_p1)) {
        global.cam_p1 = camera_create_view(0, 0, 960, 540, 0, noone, -1, -1, -1, -1);
    }
    if (!camera_exists(global.cam_p2)) {
        global.cam_p2 = camera_create_view(0, 0, 480, 540, 0, noone, -1, -1, -1, -1);
    }

    view_camera[0] = global.cam_p1;
    view_camera[1] = global.cam_p2;

    if (instance_exists(obj_player1)) global.player1_id = instance_find(obj_player1, 0);
    if (instance_exists(obj_player2)) global.player2_id = instance_find(obj_player2, 0);

    if (!global.multiplayer || !instance_exists(obj_player2)) {
        view_visible[0] = true;
        view_visible[1] = false;

        view_xport[0] = 0;
        view_yport[0] = 0;
        view_wport[0] = _sw;
        view_hport[0] = _sh;

        camera_set_view_size(global.cam_p1, 960, 540);
    } else {
        view_visible[0] = true;
        view_visible[1] = true;

        view_xport[0] = 0;
        view_yport[0] = 0;
        view_wport[0] = _sw div 2;
        view_hport[0] = _sh;

        view_xport[1] = _sw div 2;
        view_yport[1] = 0;
        view_wport[1] = _sw div 2;
        view_hport[1] = _sh;

        camera_set_view_size(global.cam_p1, 480, 540);
        camera_set_view_size(global.cam_p2, 480, 540);
    }

    if (instance_exists(global.player1_id)) camera_set_view_target(global.cam_p1, global.player1_id);
    if (instance_exists(global.player2_id)) camera_set_view_target(global.cam_p2, global.player2_id);
}
