// obj_game_controller - Draw GUI
var _gw = display_get_gui_width();
var _gh = display_get_gui_height();
var _mx = device_mouse_x_to_gui(0);
var _my = device_mouse_y_to_gui(0);
var _click = device_mouse_check_button_pressed(0, mb_left);

var _ui_blue = global.palette.retro_ui_blue;
var _gold = global.palette.gold;
var _pink = global.palette.neon_pink;
var _green = global.palette.green_horti;
var _tile = global.palette.tile_white;

// Tarefas individuais
if (!global.multiplayer) {
    draw_set_font(fnt_pixel_bold);
    draw_set_color(_tile);
    draw_text(18, 116, "Tarefa J1: " + global.player1_task);
} else {
    var _half = _gw div 2;

    draw_set_font(fnt_pixel_bold);
    draw_set_color(_tile);
    draw_text(18, 116, "Tarefa J1: " + global.player1_task);
    draw_text(_half + 18, 116, "Tarefa J2: " + global.player2_task);
}

// Botao Drop-in / Drop-out
var _bx = _gw - 230;
var _by = _gh - 50;
var _bw = 214;
var _bh = 32;
var _hover_drop = point_in_rectangle(_mx, _my, _bx, _by, _bx + _bw, _by + _bh);

draw_set_color(c_silver);
draw_rectangle(_bx, _by, _bx + _bw, _by + _bh, false);
draw_set_color(c_gray);
draw_rectangle(_bx + 1, _by + 1, _bx + _bw - 1, _by + _bh - 1, true);

var _drop_col = c_gray;
var _drop_txt = "+ INSERIR J2";
if (global.multiplayer && instance_exists(obj_player2)) {
    _drop_col = _green;
    _drop_txt = "CO-OP ATIVO";
} else {
    _drop_col = (_hover_drop || (current_time div 220) mod 2 == 0) ? _gold : c_dkgray;
}

draw_set_color(_drop_col);
draw_rectangle(_bx + 3, _by + 3, _bx + _bw - 3, _by + _bh - 3, false);

draw_set_color(c_black);
draw_set_font(fnt_pixel_bold);
draw_text(_bx + 16, _by + 9, _drop_txt);

if (!global.multiplayer) {
    var _join_by_mouse = _click && _hover_drop;
    var _join_by_key = keyboard_check_pressed(vk_enter);

    if ((_join_by_mouse || _join_by_key) && instance_exists(global.player1_id)) {
        var _layer = scr_get_instance_layer();
        global.player2_id = instance_create_layer(global.player1_id.x + 32, global.player1_id.y, _layer, obj_player2);
        global.multiplayer = true;
        scr_setup_splitscreen();
    }
} else {
    // Drop-out por clique para nao conflitar com interacao do P2
    if (_click && _hover_drop && instance_exists(obj_player2)) {
        with (obj_player2) instance_destroy();
        global.player2_id = noone;
        global.multiplayer = false;
        scr_setup_splitscreen();
    }
}

// HUD lateral no almoxarifado
if (room == rm_warehouse) {
    var _pw = global.ui.panel_w;
    var _pa = global.ui.panel_alpha;

    var _px = _gw - _pw;
    var _py = 18;

    draw_set_alpha(_pa);
    draw_set_color(_ui_blue);
    draw_rectangle(_px, _py, _gw - 16, _gh - 64, false);

    draw_set_alpha(1);
    draw_set_font(fnt_pixel_bold);

    draw_set_color(_gold);
    draw_text(_px + 12, _py + 12, "Saldo: $" + string(global.player_gold));

    draw_set_color(_tile);
    draw_text(_px + 12, _py + 36, "Hora: " + scr_get_clock_text());
    draw_text(_px + 12, _py + 58, "Fase: " + scr_get_day_phase());

    // Barra de tempo do turno
    var _bar_x1 = _px + 12;
    var _bar_y1 = _py + 84;
    var _bar_x2 = _gw - 28;
    var _bar_y2 = _bar_y1 + 12;

    draw_set_color(c_black);
    draw_rectangle(_bar_x1, _bar_y1, _bar_x2, _bar_y2, false);
    draw_set_color(_pink);
    draw_rectangle(_bar_x1 + 1, _bar_y1 + 1, _bar_x1 + 1 + ((_bar_x2 - _bar_x1 - 2) * clamp(global.day_progress, 0, 1)), _bar_y2 - 1, false);

    draw_set_color(_tile);
    draw_text(_px + 12, _py + 102, "Checklist Turno:");
    draw_text(_px + 12, _py + 120, "J1: " + (global.player1_task_done ? "OK" : "PENDENTE"));
    draw_text(_px + 12, _py + 138, "J2: " + (global.multiplayer ? (global.player2_task_done ? "OK" : "PENDENTE") : "--"));

    draw_set_color(_tile);
    draw_text(_px + 12, _py + 166, "UPGRADES (clique):");

    var _y = _py + 188;
    for (var i = 0; i < array_length(global.upgrade_order); i++) {
        var _key = global.upgrade_order[i];
        var _up = global.upgrades[$ _key];

        var _rx1 = _px + 12;
        var _ry1 = _y + i * 26;
        var _rx2 = _gw - 28;
        var _ry2 = _ry1 + 20;

        var _hover = point_in_rectangle(_mx, _my, _rx1, _ry1, _rx2, _ry2);

        if (_up.bought) {
            draw_set_color(make_color_rgb(70, 70, 70));
        } else {
            draw_set_color(_hover ? _pink : _green);
        }
        draw_rectangle(_rx1, _ry1, _rx2, _ry2, false);

        draw_set_color(c_black);
        var _label = _up.name + " ($" + string(_up.cost) + ")";
        if (_up.bought) _label = _up.name + " (OK)";
        draw_text(_rx1 + 5, _ry1 + 3, _label);

        if (_click && _hover) {
            if (!_up.bought && global.player_gold >= _up.cost) {
                global.player_gold -= _up.cost;
                _up.bought = true;
                global.upgrades[$ _key] = _up;

                if (_key == "restock_speed") {
                    global.restock_cooldown_frames = max(room_speed, floor(global.restock_cooldown_frames * 0.7));
                }

                if (_key == "capacity") {
                    for (var j = 0; j < array_length(global.category_keys); j++) {
                        var _k = global.category_keys[j];
                        global.categories[$ _k].max_stock += 30;
                    }
                }

                if (_key == "auto_restock") {
                    global.restock_timer = room_speed;
                }

                if (_key == "helper" && !instance_exists(obj_npc_helper) && instance_exists(global.player1_id)) {
                    instance_create_layer(global.player1_id.x + 24, global.player1_id.y + 24, scr_get_instance_layer(), obj_npc_helper);
                }
            }
        }
    }

    draw_set_color(_gold);
    draw_text(_px + 12, _gh - 132, "Transacoes:");
    draw_set_color(_tile);
    for (var t = 0; t < array_length(global.transaction_log); t++) {
        draw_text(_px + 12, _gh - 114 + t * 14, "- " + global.transaction_log[t]);
    }
}

// Menu do Claudemir
if (room == rm_manager_office) {
    if (instance_exists(obj_manager_claudemir)) {
        var _near_mgr = false;

        if (instance_exists(obj_player1) && point_distance(obj_player1.x, obj_player1.y, obj_manager_claudemir.x, obj_manager_claudemir.y) <= 40) _near_mgr = true;
        if (instance_exists(obj_player2) && point_distance(obj_player2.x, obj_player2.y, obj_manager_claudemir.x, obj_manager_claudemir.y) <= 40) _near_mgr = true;

        if (_near_mgr && !global.manager_menu_open) {
            draw_set_color(_tile);
            draw_set_font(fnt_pixel_bold);
            draw_text(22, _gh - 80, "[SPACE/ENTER] Falar com Claudemir");
        }
    }

    if (global.manager_menu_open) {
        var _mw = 540;
        var _mh = 300;
        var _mx1 = (_gw - _mw) * 0.5;
        var _my1 = (_gh - _mh) * 0.5;
        var _mx2 = _mx1 + _mw;
        var _my2 = _my1 + _mh;

        draw_set_alpha(0.86);
        draw_set_color(global.palette.brown_claudemir);
        draw_rectangle(_mx1, _my1, _mx2, _my2, false);
        draw_set_alpha(1);

        draw_set_font(fnt_pixel_bold);
        draw_set_color(_tile);
        draw_text(_mx1 + 16, _my1 + 16, "CLAUDEMIR - GESTAO MACRO");
        draw_text(_mx1 + 16, _my1 + 42, "Meta Vendas: $" + string(global.sales_goal));
        draw_text(_mx1 + 16, _my1 + 62, "Vendas Atual: $" + string(global.current_sales));
        draw_text(_mx1 + 16, _my1 + 82, "Equipe: " + string(global.staff_slots));
        draw_text(_mx1 + 16, _my1 + 102, "Nivel Expansao: " + string(global.expansion_level));

        var _opts = [
            { txt: "Aumentar meta (+5000)  Custo: $300", cost: 300, kind: "goal" },
            { txt: "Contratar equipe (+1)   Custo: $1200", cost: 1200, kind: "staff" },
            { txt: "Aprovar expansao        Custo: $5000", cost: 5000, kind: "expansion" },
            { txt: "Fechar menu", cost: 0, kind: "close" }
        ];

        for (var m = 0; m < array_length(_opts); m++) {
            var _o = _opts[m];
            var _ox1 = _mx1 + 16;
            var _oy1 = _my1 + 136 + m * 34;
            var _ox2 = _mx2 - 16;
            var _oy2 = _oy1 + 26;
            var _h = point_in_rectangle(_mx, _my, _ox1, _oy1, _ox2, _oy2);

            draw_set_color(_h ? _pink : _green);
            draw_rectangle(_ox1, _oy1, _ox2, _oy2, false);
            draw_set_color(c_black);
            draw_text(_ox1 + 8, _oy1 + 6, _o.txt);

            if (_click && _h) {
                switch (_o.kind) {
                    case "goal":
                        if (global.player_gold >= _o.cost) {
                            global.player_gold -= _o.cost;
                            global.sales_goal += 5000;
                            array_push(global.transaction_log, "Claudemir: Meta +5000");
                        }
                    break;

                    case "staff":
                        if (global.player_gold >= _o.cost) {
                            global.player_gold -= _o.cost;
                            global.staff_slots += 1;
                            global.supermarket_npc_cap = min(20, global.supermarket_npc_cap + 1);
                            array_push(global.transaction_log, "Claudemir: +1 equipe");
                        }
                    break;

                    case "expansion":
                        if (global.player_gold >= _o.cost) {
                            global.player_gold -= _o.cost;
                            global.expansion_level += 1;
                            for (var c = 0; c < array_length(global.category_keys); c++) {
                                var _kexp = global.category_keys[c];
                                global.categories[$ _kexp].max_stock += 20;
                            }
                            array_push(global.transaction_log, "Claudemir: Expansao aprovada");
                        }
                    break;

                    case "close":
                        global.manager_menu_open = false;
                    break;
                }

                if (array_length(global.transaction_log) > 6) {
                    array_delete(global.transaction_log, 0, 1);
                }
            }
        }
    }
}

// Minimapas circulares
if (!global.multiplayer) {
    scr_draw_circular_minimap(0, 72, 70, global.ui.minimap_single);
} else {
    scr_draw_circular_minimap(0, 64, 68, global.ui.minimap_multi);
    scr_draw_circular_minimap(1, _gw - 64, 68, global.ui.minimap_multi);
}

// Fade overlay
if (global.fade_alpha > 0) {
    draw_set_alpha(global.fade_alpha);
    draw_set_color(c_black);
    draw_rectangle(0, 0, _gw, _gh, false);
    draw_set_alpha(1);
}
