/// scr_generate_daily_tasks()
function scr_generate_daily_tasks() {
    var _keys = global.category_keys;
    var _n = array_length(_keys);
    var _i1 = irandom(_n - 1);
    var _i2 = irandom(_n - 1);

    while (_n > 1 && _i2 == _i1) _i2 = irandom(_n - 1);

    var _c1 = global.categories[$ _keys[_i1]].name;
    var _c2 = global.categories[$ _keys[_i2]].name;

    var _verbs_p1 = ["Abastecer ", "Repor ", "Conferir estoque de "];
    var _verbs_p2 = ["Organizar ", "Limpar corredor de ", "Auditar secao de "];

    var _v1 = _verbs_p1[irandom(array_length(_verbs_p1) - 1)];
    var _v2 = _verbs_p2[irandom(array_length(_verbs_p2) - 1)];

    global.player1_task = _v1 + _c1;
    global.player2_task = _v2 + _c2;

    global.player1_task_done = false;
    global.player2_task_done = false;
}
