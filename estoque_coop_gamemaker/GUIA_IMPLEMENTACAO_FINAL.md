# Guia Final de Implementacao (GameMaker)

Este guia fecha tudo que falta para o jogo funcionar de ponta a ponta.

## 1) Objetos e Eventos

### obj_game_controller
- Create: usar `objects/obj_game_controller_Create.gml`
- Room Start: usar `objects/obj_game_controller_RoomStart.gml`
- Step: usar `objects/obj_game_controller_Step.gml`
- Draw GUI: usar `objects/obj_game_controller_DrawGUI.gml`

### obj_input_manager
- Create: `objects/obj_input_manager_Create.gml`
- Step: `objects/obj_input_manager_Step.gml`

### obj_viewport_controller
- Create: `objects/obj_viewport_controller_Create.gml`
- Step: `objects/obj_viewport_controller_Step.gml`

### obj_player_parent
- Step: `objects/obj_player_parent_Step.gml`

### obj_player1
- Create: `objects/obj_player1_Create.gml`

### obj_player2
- Create: `objects/obj_player2_Create.gml`

### obj_shelf
- Create: `objects/obj_shelf_Create.gml`

### obj_npc_buyer
- Create: `objects/obj_npc_buyer_Create.gml`
- Step: `objects/obj_npc_buyer_Step.gml`
- Clean Up: `objects/obj_npc_buyer_CleanUp.gml`

### obj_npc_spawner
- Create: `objects/obj_npc_spawner_Create.gml`
- Step: `objects/obj_npc_spawner_Step.gml`

### obj_npc_helper
- Step: `objects/obj_npc_helper_Step.gml`

### obj_npc_stop
- Create: `objects/obj_npc_stop_Create.gml`

### obj_manager_claudemir
- Create: `objects/obj_manager_claudemir_Create.gml`

## 2) Creation Code de Instancias

### obj_shelf
Defina por prateleira, por exemplo:
- `category_key = "hortifruti";`
- `category_key = "padaria";`
- `category_key = "pet";`

### obj_npc_stop (somente em rm_supermarket)
Defina por ponto de parada:
- `stop_tag = "padaria";`
- `stop_tag = "acougue";`
- `stop_tag = "frios";`
- `stop_tag = "bebidas";`
- `stop_tag = "eletro";`
- `stop_tag = "saida";`

## 3) Portas e Fluxo

- `obj_door_supermarket`: serve para ida/volta entre `rm_warehouse` e `rm_supermarket`.
- `obj_door_manager`: serve para ida/volta entre `rm_supermarket` e `rm_manager_office`.
- O fade + troca de room ocorre via `scr_start_fade_to_room` + `scr_update_fade`.

## 4) Testes Minimos

1. Inicie em `rm_warehouse` com `obj_game_controller` na room.
2. Teste movimento J1 (WASD + SPACE).
3. Clique no botao para inserir J2 e teste setas + ENTER.
4. Valide split-screen e minimapas circulares.
5. Interaja com prateleiras e confirme atualizacao de saldo/estoque.
6. Use portas para trocar rooms e confirmar respawn automatico dos players.
7. Em `rm_manager_office`, interaja com Claudemir para abrir menu macro.
8. Em `rm_supermarket`, confira spawn de compradores e navegacao com pathfinding.
