/// scr_bootstrap_globals()
function scr_bootstrap_globals() {
    randomize();

    global.multiplayer = false;
    global.player1_id = noone;
    global.player2_id = noone;

    global.player_gold = 2500;
    global.transaction_log = [];

    global.day_index = 1;
    global.day_progress = 0;
    global.day_length_seconds = 480;

    global.player1_task = "";
    global.player2_task = "";
    global.player1_task_done = false;
    global.player2_task_done = false;

    global.fade_active = false;
    global.fade_alpha = 0;
    global.fade_dir = 1;
    global.fade_target_room = -1;
    global.fade_origin_room = -1;

    global.cam_p1 = -1;
    global.cam_p2 = -1;

    // Paleta retro 90s
    global.palette = {
        neon_pink: make_color_rgb(255, 0, 127),
        green_horti: make_color_rgb(46, 139, 87),
        brown_claudemir: make_color_rgb(74, 46, 43),
        retro_ui_blue: make_color_rgb(26, 28, 44),
        gold: make_color_rgb(243, 177, 26),
        tile_white: make_color_rgb(244, 244, 247)
    };

    global.ui = {
        panel_w: 330,
        panel_alpha: 0.72,
        minimap_single: 124,
        minimap_multi: 108
    };

    global.categories = {
        hortifruti: { name: "Hortifruti", items: ["Frutas", "Legumes", "Verduras", "Temperos"], stock: 40, min_stock: 20, max_stock: 100 },
        acougue: { name: "Acougue e Peixaria", items: ["Carne Bovina", "Suina", "Aves", "Pescado"], stock: 40, min_stock: 20, max_stock: 100 },
        mercearia: { name: "Mercearia e Despensa", items: ["Arroz", "Feijao", "Massas", "Oleo"], stock: 40, min_stock: 20, max_stock: 100 },
        padaria: { name: "Padaria e Confeitaria", items: ["Paes", "Bolos", "Tortas", "Doces"], stock: 40, min_stock: 20, max_stock: 100 },
        frios: { name: "Frios e Laticinios", items: ["Queijos", "Presunto", "Iogurtes"], stock: 40, min_stock: 20, max_stock: 100 },
        bebidas: { name: "Bebidas", items: ["Agua", "Refrigerante", "Cerveja", "Vinho"], stock: 40, min_stock: 20, max_stock: 100 },
        higiene: { name: "Higiene e Beleza", items: ["Sabonete", "Xampu", "Creme Dental"], stock: 40, min_stock: 20, max_stock: 100 },
        limpeza: { name: "Limpeza da Casa", items: ["Detergente", "Sabao em Po", "Desinfetante"], stock: 40, min_stock: 20, max_stock: 100 },
        bazar: { name: "Bazar e Utilidades", items: ["Panelas", "Potes", "Talheres"], stock: 40, min_stock: 20, max_stock: 100 },
        eletro: { name: "Eletro e Eletronicos", items: ["Liquidificador", "Batedeira", "TV"], stock: 40, min_stock: 20, max_stock: 100 },
        vestuario: { name: "Vestuario e Textil", items: ["Roupas", "Calcados", "Toalhas"], stock: 40, min_stock: 20, max_stock: 100 },
        pet: { name: "Pet Shop", items: ["Racao Cao", "Racao Gato", "Areia Sanitaria"], stock: 40, min_stock: 20, max_stock: 100 },
        papelaria: { name: "Papelaria", items: ["Cadernos", "Canetas", "Lapis"], stock: 40, min_stock: 20, max_stock: 100 }
    };
    global.category_keys = variable_struct_get_names(global.categories);

    global.npc_archetypes = {
        marombeiro: {
            name: "Marombeiro de Neon",
            speed_mul: 1.20,
            wait_mul: 0.65,
            prefers: ["acougue", "frios"],
            block_lane: false,
            direct_exit: false
        },
        pai_domingo: {
            name: "Pai de Familia",
            speed_mul: 0.78,
            wait_mul: 1.85,
            prefers: ["mercearia", "bebidas"],
            block_lane: true,
            direct_exit: false
        },
        grunge: {
            name: "Grunge de Garagem",
            speed_mul: 0.90,
            wait_mul: 2.10,
            prefers: ["bebidas", "eletro"],
            block_lane: false,
            direct_exit: false
        },
        executiva: {
            name: "Executiva Power Dressing",
            speed_mul: 1.15,
            wait_mul: 0.70,
            prefers: ["frios", "bebidas", "saida"],
            block_lane: false,
            direct_exit: true
        },
        nerd: {
            name: "Nerd dos Eletronicos",
            speed_mul: 0.72,
            wait_mul: 2.50,
            prefers: ["eletro", "papelaria"],
            block_lane: false,
            direct_exit: false
        },
        socialite: {
            name: "Socialite Retro",
            speed_mul: 0.95,
            wait_mul: 1.15,
            prefers: ["higiene", "bazar", "bebidas"],
            block_lane: false,
            direct_exit: false
        }
    };
    global.npc_archetype_keys = variable_struct_get_names(global.npc_archetypes);

    global.upgrades = {
        helper:       { name: "Contratar NPC Ajudante", cost: 800, bought: false },
        restock_speed:{ name: "Reducao Tempo Reposicao", cost: 650, bought: false },
        capacity:     { name: "Ampliar Capacidade", cost: 1200, bought: false },
        specialist:   { name: "NPC Especializado", cost: 900, bought: false },
        lighting:     { name: "Luzes Neon", cost: 500, bought: false },
        auto_restock: { name: "Reposicao Automatica", cost: 1600, bought: false }
    };
    global.upgrade_order = ["restock_speed", "helper", "lighting", "capacity", "specialist", "auto_restock"];

    global.restock_amount = 10;
    global.restock_cooldown_frames = room_speed * 3;
    global.restock_timer = global.restock_cooldown_frames;

    // Gestao macro do Claudemir
    global.manager_menu_open = false;
    global.manager_focus_player = 1;
    global.sales_goal = 35000;
    global.current_sales = 0;
    global.staff_slots = 3;
    global.expansion_level = 1;

    // Fluxo de NPCs compradores no supermercado
    global.supermarket_spawn_enabled = true;
    global.supermarket_npc_cap = 12;
    global.supermarket_spawn_min = room_speed * 2;
    global.supermarket_spawn_max = room_speed * 5;

    global.nav_grid = -1;
    global.nav_cell = 32;

    scr_generate_daily_tasks();
}
