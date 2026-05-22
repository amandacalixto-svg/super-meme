# Projeto Base - Gestao de Estoque (GameMaker / GML)

Este pacote contem a arquitetura de codigo para o jogo de gestao de estoque local co-op, com identidade retro anos 90.

## Rooms
- rm_warehouse
- rm_supermarket
- rm_manager_office

## Objetos de Controle
- obj_game_controller (Persistente)
- obj_input_manager (Persistente)
- obj_viewport_controller (Persistente)

## Objetos de Gameplay
- obj_player_parent
- obj_player1
- obj_player2
- obj_shelf
- obj_door_supermarket
- obj_door_manager
- obj_npc_buyer
- obj_npc_spawner
- obj_npc_helper
- obj_npc_stop
- obj_manager_claudemir

## Scripts Principais
- scr_bootstrap_globals
- scr_generate_daily_tasks
- scr_setup_splitscreen
- scr_draw_circular_minimap
- scr_rebuild_nav_grid
- scr_restock_category
- scr_start_fade_to_room
- scr_update_fade
- scr_get_clock_text
- scr_get_day_phase
- scr_pick_npc_stop
- scr_get_instance_layer
- scr_get_spawn_point
- scr_ensure_core_instances

## Paleta Integrada
- Rosa Neon Retro: #FF007F
- Verde Hortifruti: #2E8B57
- Marrom Claudemir: #4A2E2B
- Azul UI Retro: #1A1C2C
- Amarelo Ouro: #F3B11A
- Branco Azulejo: #F4F4F7

## Destaques Implementados
- Drop-in e drop-out de J2 no botao retro estilo Win95.
- Split-screen dinamico com minimapas circulares independentes.
- HUD lateral com saldo, relogio, fase do dia, checklist e upgrades.
- Missoes assimetricas para J1 e J2.
- NPC comprador com perfis comportamentais e rotas por stop_tag.
- Claudemir com menu macro (metas, equipe e expansao).
- Fluxo de rooms com fade e reposicionamento automatico de players.

## Ordem de Implementacao no IDE
1. Criar as 3 rooms e uma camada chamada `Instances` em todas elas.
2. Criar todos os objetos listados acima.
3. Colar os eventos da pasta `objects` em seus respectivos objetos/eventos.
4. Criar todos os scripts da pasta `scripts`.
5. Em `rm_warehouse`, instanciar apenas `obj_game_controller`.
6. Em cada `obj_shelf`, definir `category_key` no Creation Code.
7. Em `rm_supermarket`, adicionar `obj_npc_stop` e setar `stop_tag`.
8. Testar fluxo: drop-in, portas, split-screen, minimapas, menu do Claudemir.
