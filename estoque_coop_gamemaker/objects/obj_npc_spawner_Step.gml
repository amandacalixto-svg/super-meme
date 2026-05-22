// obj_npc_spawner - Step
if (room != rm_supermarket) exit;

spawn_timer--;

if (spawn_timer <= 0) {
    if (instance_number(obj_npc_buyer) < global.supermarket_npc_cap) {
        var _x = 24;
        var _y = irandom_range(80, room_height - 80);

        if (irandom(1) == 1) {
            _x = room_width - 24;
        }

        instance_create_layer(_x, _y, scr_get_instance_layer(), obj_npc_buyer);
    }

    spawn_timer = irandom_range(global.supermarket_spawn_min, global.supermarket_spawn_max);
}
