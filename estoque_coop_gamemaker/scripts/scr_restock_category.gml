/// scr_restock_category(_cat_key, _player_slot)
function scr_restock_category(_cat_key, _player_slot) {
    if (!variable_struct_exists(global.categories, _cat_key)) return false;

    var _cat = global.categories[$ _cat_key];
    if (_cat.stock >= _cat.max_stock) return false;

    var _add = min(global.restock_amount, _cat.max_stock - _cat.stock);

    var _cost = _add * 2;
    if (global.upgrades.specialist.bought) _cost = max(0, _cost - 4);

    if (global.player_gold < _cost) {
        array_push(global.transaction_log, "Saldo insuficiente para repor " + _cat.name);
        if (array_length(global.transaction_log) > 6) array_delete(global.transaction_log, 0, 1);
        return false;
    }

    _cat.stock += _add;
    global.categories[$ _cat_key] = _cat;

    global.player_gold -= _cost;
    global.current_sales += (_add * 9);

    var _reward = 0;

    if (_player_slot == 1 && string_pos(_cat.name, global.player1_task) > 0 && !global.player1_task_done) {
        global.player1_task_done = true;
        _reward += 120;
    }

    if (_player_slot == 2 && string_pos(_cat.name, global.player2_task) > 0 && !global.player2_task_done) {
        global.player2_task_done = true;
        _reward += 120;
    }

    if (_reward > 0) global.player_gold += _reward;

    var _line = "Reposicao " + _cat.name + " (-$" + string(_cost) + ")";
    if (_reward > 0) _line += " +bonus $" + string(_reward);
    array_push(global.transaction_log, _line);

    if (array_length(global.transaction_log) > 6) array_delete(global.transaction_log, 0, 1);

    return true;
}
