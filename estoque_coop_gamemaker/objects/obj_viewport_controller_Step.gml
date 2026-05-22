// obj_viewport_controller - Step
if (global.multiplayer != instance_exists(obj_player2)) {
    global.multiplayer = instance_exists(obj_player2);
    scr_setup_splitscreen();
}
