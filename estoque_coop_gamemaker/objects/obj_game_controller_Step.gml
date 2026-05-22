// obj_game_controller - Step
scr_ensure_core_instances();

global.day_progress += 1 / (room_speed * global.day_length_seconds);
if (global.day_progress >= 1) {
    global.day_progress = 0;
    global.day_index += 1;
    scr_generate_daily_tasks();
}

if (global.upgrades.auto_restock.bought) {
    global.restock_timer--;
    if (global.restock_timer <= 0) {
        for (var i = 0; i < array_length(global.category_keys); i++) {
            var _k = global.category_keys[i];
            var _c = global.categories[$ _k];

            if (_c.stock <= _c.min_stock) {
                _c.stock = min(_c.stock + 5, _c.max_stock);
                global.categories[$ _k] = _c;
            }
        }
        global.restock_timer = global.restock_cooldown_frames;
    }
}

if (room == rm_supermarket && global.nav_grid == -1) scr_rebuild_nav_grid();
if (room != rm_supermarket && global.nav_grid != -1) {
    mp_grid_destroy(global.nav_grid);
    global.nav_grid = -1;
}

scr_update_fade();
