// obj_game_controller - Create
persistent = true;

if (!variable_global_exists("game_booted")) {
    scr_bootstrap_globals();
    global.game_booted = true;
}

if (!instance_exists(obj_input_manager)) instance_create_layer(0, 0, scr_get_instance_layer(), obj_input_manager);
if (!instance_exists(obj_viewport_controller)) instance_create_layer(0, 0, scr_get_instance_layer(), obj_viewport_controller);

scr_ensure_core_instances();
