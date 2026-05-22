// obj_npc_helper - Step
// Auxiliar simples: segue P1 e ajuda em auto reposição leve por proximidade.
if (instance_exists(global.player1_id)) {
    x = lerp(x, global.player1_id.x + 20, 0.08);
    y = lerp(y, global.player1_id.y + 20, 0.08);
}

if (current_time mod 800 < 16) {
    var _s = instance_nearest(x, y, obj_shelf);
    if (_s != noone && point_distance(x, y, _s.x, _s.y) < 40) {
        scr_restock_category(_s.category_key, 1);
    }
}
