/// scr_rebuild_nav_grid()
function scr_rebuild_nav_grid() {
    if (global.nav_grid != -1) mp_grid_destroy(global.nav_grid);

    var _cell = global.nav_cell;
    var _hcells = room_width div _cell;
    var _vcells = room_height div _cell;

    global.nav_grid = mp_grid_create(0, 0, _hcells, _vcells, _cell, _cell);
    mp_grid_add_instances(global.nav_grid, obj_shelf, false);
}
