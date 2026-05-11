# TASK: Phase 1 - Godot Project Setup
# Priority: 1 (highest)
# Status: PENDING
# Assigned to: agent-core-dev

## Requirements
- Godot 4.2+ installed on system
- Create project in: /Users/jonathanlee/.openclaw/workspace/lineage-valley/code/phase1/

## Deliverables

### 1. Project Structure
Create these folders:
```
code/phase1/
├── scenes/
│   ├── main.tscn (main scene)
│   ├── world/
│   │   └── farm.tscn
│   ├── character/
│   │   └── player.tscn
│   ├── ui/
│   │   ├── hud.tscn
│   │   └── menu.tscn
│   └── systems/
│       └── time_manager.tscn
├── scripts/
│   ├── autoload/
│   │   ├── game_manager.gd
│   │   ├── save_manager.gd
│   │   ├── audio_manager.gd
│   │   └── event_bus.gd
│   ├── character/
│   │   └── player.gd
│   ├── world/
│   │   └── farm.gd
│   ├── systems/
│   │   └── time_manager.gd
│   └── ui/
│       ├── hud.gd
│       └── menu.gd
├── assets/
│   └── sprites/
│       └── placeholder.png (32x32 green square)
└── project.godot
```

### 2. project.godot Configuration
```godot
; config_version=5

[application]
config/name="Lineage Valley"
run/main_scene="res://scenes/main.tscn"
config/features=PackedStringArray("4.2", "Forward Plus")

[display]
window/size/viewport_width=1280
window/size/viewport_height=720
window/stretch/mode="canvas_items"
window/stretch/aspect="expand"

[rendering]
textures/canvas_textures/default_texture_filter=0
```

### 3. Autoloads
Create GameManager.gd with:
- current_character_id
- game_time (year, season, day, hour)
- game_speed_multiplier (1.0, 2.0, 5.0)
- pause() and resume() functions

Create SaveManager.gd with:
- save_game(path) 
- load_game(path)
- auto_save() on interval
- user://saves/ directory

Create EventBus.gd with:
- signal character_died
- signal day_changed
- signal season_changed
- signal year_changed

### 4. Main Scene
- CanvasLayer for UI
- Node2D for world
- Reference to player and camera

## Completion Criteria
- [ ] Project opens in Godot without errors
- [ ] All autoloads are registered and functional
- [ ] Main scene renders at 1280x720
- [ ] Basic game loop starts (prints "Game Loaded" to console)

## Notes
Use placeholder sprites (colored squares) for now. Art agent will replace later.