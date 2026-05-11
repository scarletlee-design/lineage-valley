# LINEAGE VALLEY — Project Command Center

## Mission
Build a complete 2D open-world life-sim RPG with generational gameplay. AI agents working 24/7 until done.

## Project Directory
`/Users/jonathanlee/.openclaw/workspace/lineage-valley/`

## Design Documents
- `design/SPEC.md` — Full game specification
- `design/ARCHITECTURE.md` — Technical architecture (Godot 4.x)
- `design/IMPLEMENTATION_PLAN.md` — 24-week execution plan

## Asset Directories
```
assets/
  art/
    characters/     # Character sprites, portraits
    tilesets/       # World tiles (grass, water, buildings)
    items/          # Item sprites
    ui/             # Menu frames, icons
  audio/
    music/          # Seasonal themes
    sfx/            # Sound effects

art/                  # Output for generated pixel art
code/
  phase1/            # Core prototype code (Godot GDScript)
  phase2/            # Family systems
  phase3/            # Professions
  phase4/            # World/NPCs
  phase5/            # Sailing
  phase6/            # Polish
```

## Work Queues

### Phase 1 Tasks (Priority Order)
1. **Godot Project Setup** — `code/phase1/`
   - Create project.godot with proper config
   - Set up folder structure
   - Autoloads: GameManager, SaveManager, AudioManager, EventBus

2. **Character & Movement** — `code/phase1/character/`
   - Character.tscn scene
   - 4-directional movement (WASD)
   - Camera follow
   - Basic collision

3. **TileMap System** — `code/phase1/world/`
   - Base grass tileset
   - TileMap with multiple layers
   - Farm plot tiles

4. **Time System** — `code/phase1/systems/`
   - TimeManager autoload
   - Day/night cycle (20 min)
   - 4 seasons

5. **Aging & Death** — `code/phase1/systems/`
   - Character stats
   - Aging stages
   - Death trigger
   - Save/load

6. **Farming** — `code/phase1/farming/`
   - Farm plots
   - Crops (plant/grow/harvest)
   - Tools (hoe, watering can)
   - Basic economy

### Asset Tasks (Priority Order)
1. **Character Base Sprites**
   - Human idle (4-dir)
   - Walk cycles (4-dir)
   - Tool animations
   - All races variants

2. **Tile Sets**
   - Grass (spring/summer/autumn/winter variants)
   - Dirt, path, water, sand
   - Buildings (house, barn, shop, tavern)

3. **Item Sprites**
   - Tools (hoe, sickle, axe, fishing rod)
   - Seeds, crops
   - Food items

4. **UI Assets**
   - Menu frames (pixel art style)
   - Icons (inventory, skills)
   - Character portraits for family tree

## Current Status

### Phase 1 Progress
- [ ] Godot project created
- [ ] Character movement working
- [ ] TileMap rendering
- [ ] Time system running
- [ ] Aging/death functional
- [ ] Farming complete
- [ ] Save/load working

### Assets Progress
- [ ] Base character sprites
- [ ] All tile sets
- [ ] Item sprites
- [ ] UI assets

## Agent Roles

### agent-core-dev
Handles: Godot project setup, core systems, gameplay code
Session: Persistent subagent
Work: Phase 1 code tasks

### agent-pixel-art
Handles: All pixel art asset generation
Session: Persistent subagent  
Work: Character sprites, tilesets, items, UI

### agent-systems
Handles: Game design, systems architecture, balancing
Session: As-needed subagent
Work: Design documents, system specs, tuning

## Active Sessions

| Session | Role | Current Task | Status |
|---------|------|--------------|--------|
| main (this) | Coordinator | Project initialization | running |

## How to Contribute

When an agent completes a task:
1. Update project.state.json with completed work
2. Pick next task from queue
3. If blocked, signal coordinator

## Commands

- `spawn agent-core-dev` — Start core dev subagent
- `spawn agent-pixel-art` — Start pixel art subagent
- `check-status` — Review project.state.json

---

*Last Updated: 2026-05-11 11:35 PDT*