// obj_npc_buyer - Create
base_spd = 1.1;
spd = base_spd;
pth = path_add();
target_stop = noone;
wait_timer = 0;
state = 0; // 0=indo, 1=esperando

archetype_key = "marombeiro";
archetype_name = "NPC";
wait_mul = 1.0;
block_lane = false;
direct_exit = false;
pref_tags = ["mercearia"];

if (variable_global_exists("npc_archetype_keys") && array_length(global.npc_archetype_keys) > 0) {
    archetype_key = global.npc_archetype_keys[irandom(array_length(global.npc_archetype_keys) - 1)];
    var _a = global.npc_archetypes[$ archetype_key];

    archetype_name = _a.name;
    spd = base_spd * _a.speed_mul;
    wait_mul = _a.wait_mul;
    block_lane = _a.block_lane;
    direct_exit = _a.direct_exit;
    pref_tags = _a.prefers;
}
