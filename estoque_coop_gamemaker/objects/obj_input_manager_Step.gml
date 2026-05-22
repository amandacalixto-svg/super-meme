// obj_input_manager - Step
global.in_p1_x = keyboard_check(ord("D")) - keyboard_check(ord("A"));
global.in_p1_y = keyboard_check(ord("S")) - keyboard_check(ord("W"));
global.in_p1_interact = keyboard_check_pressed(vk_space);

if (instance_exists(obj_player2)) {
    global.in_p2_x = keyboard_check(vk_right) - keyboard_check(vk_left);
    global.in_p2_y = keyboard_check(vk_down) - keyboard_check(vk_up);
    global.in_p2_interact = keyboard_check_pressed(vk_enter);
} else {
    global.in_p2_x = 0;
    global.in_p2_y = 0;
    global.in_p2_interact = false;
}
