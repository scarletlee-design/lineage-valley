# LINEAGE VALLEY — Implementation Plan

## Prerequisites
- Godot 4.2+ installed
- Git for version control
- Pixel art tools (Aseprite, or web-based alternatives like Lossed's Pixel Art Editor)
- Audio tools for music/SFX

---

## Phase 1 Tasks (Weeks 1-4)

### Week 1: Project Setup
- [ ] Create Godot project `lineage-valley`
- [ ] Set up folder structure (see ARCHITECTURE.md)
- [ ] Configure project.godot (1280×720, pixel-perfect rendering)
- [ ] Set up autoloads: GameManager, SaveManager, AudioManager, EventBus
- [ ] Initialize git repo
- [ ] Create README.md with setup instructions

### Week 2: Core Movement & World
- [ ] Create base Character scene (KinematicBody2D)
- [ ] Implement 4-directional movement (WASD)
- [ ] Set up TileMap with placeholder grass tiles (32×32)
- [ ] Camera2D follows player with smooth lerp
- [ ] Basic collision layer
- [ ] Placeholder player sprite (colored square is fine for now)

### Week 3: Time System
- [ ] TimeManager autoload
- [ ] Day/night cycle (20-min real-time day)
- [ ] Season system (Spring/Summer/Autumn/Winter)
- [ ] In-game clock UI display
- [ ] Season indicator in HUD
- [ ] Time speed controls (1x, 2x, 5x, pause)

### Week 4: Aging & Death
- [ ] Character stats (age, health, energy)
- [ ] Aging system (young → adult → middle-aged → elder)
- [ ] Visual aging (sprite changes at elder stage)
- [ ] Death trigger at age 70+
- [ ] Death screen with life montage
- [ ] Basic save/load (JSON to user://saves/)

### Phase 1 Milestone: Playable farm with aging/death

---

## Phase 2 Tasks (Weeks 5-8)

### Week 5: Farming Profession
- [ ] Farm plots (clickable soil tiles)
- [ ] Seed planting & crop growth simulation
- [ ] Tools: hoe, watering can, sickle
- [ ] Crop harvest and inventory
- [ ] Basic economy (sell crops for gold)
- [ ] Tool sprite animations

### Week 6: Inventory & Items
- [ ] InventoryComponent
- [ ] InventoryUI (grid-based)
- [ ] Item pickup/drop
- [ ] Item use (seeds, tools, food)
- [ ] Basic items: seeds, crops, tools, food
- [ ] Gold currency display

### Week 7: Family System Basics
- [ ] Marriage system (dialog-based)
- [ ] Basic spouse relationship
- [ ] Pregnancy system (simplified timeline)
- [ ] Child birth (new character scene instance)
- [ ] Family link tracking (parent/child/spouse)

### Week 8: Succession
- [ ] Find living descendants
- [ ] Heir selection UI
- [ ] Character switch on death
- [ ] Partial inheritance transfer
- [ ] Basic family tree UI (text-based)
- [ ] Ghost ancestor system (visual indicator)

### Phase 2 Milestone: First full generation (birth → death → succession)

---

## Phase 3 Tasks (Weeks 9-12)

### Week 9: Skill Trees
- [ ] Skill component with profession tracking
- [ ] Skill tree UI
- [ ] XP gain system (farming XP from farming)
- [ ] Skill tiers and unlocks
- [ ] Profession switching
- [ ] Skill book items

### Week 10: NPC Foundation
- [ ] Base NPC scene (extends Character)
- [ ] 3 core NPCs: Miriam (elder), Gareth (blacksmith), Alistair (fisher)
- [ ] Basic dialog system
- [ ] NPC interaction area
- [ ] Dialog box UI
- [ ] Dialog choice buttons

### Week 11: NPC Schedules
- [ ] Schedule data structure
- [ ] NPC state machine (idle, working, sleeping, social)
- [ ] Schedule execution
- [ ] NPC pathfinding (simple waypoint system)
- [ ] Day/night NPC positioning
- [ ] Seasonal schedule variations

### Week 12: NPC Memory
- [ ] NPC memory log
- [ ] Record PC events to NPC memory
- [ ] Memory-influenced dialog responses
- [ ] Cumulative family reputation
- [ ] Relationship scoring

### Phase 3 Milestone: 3 NPCs remember past generations

---

## Phase 4 Tasks (Weeks 13-16)

### Week 13: World Expansion
- [ ] Expanded tilemap (village center tiles)
- [ ] Building tiles (house, shop, tavern)
- [ ] Place interaction for buildings
- [ ] Village center scene
- [ ] Forest area tiles
- [ ] River and beach tiles

### Week 14: Buildings & Professions
- [ ] Blacksmith profession
- [ ] Fisherman profession + fishing mini-game
- [ ] Tavern owner profession
- [ ] Shopkeeper profession
- [ ] Building interactions (enter, use)
- [ ] Profession-specific locations

### Week 15: Mayor System
- [ ] Town hall building
- [ ] Mayor profession
- [ ] Policy decisions (tax rate, festival scheduling)
- [ ] Town approval rating
- [ ] Rival candidate NPC
- [ ] Town growth simulation

### Week 16: Weather & Events
- [ ] Weather system (clear, cloudy, rain, storm, snow)
- [ ] Weather effects (darker sky, particles)
- [ ] Random event system
- [ ] Festival events (seasonal)
- [ ] Disaster events (rare)
- [ ] NPC reactions to events

### Phase 4 Milestone: Full map with 8 NPCs and all professions

---

## Phase 5 Tasks (Weeks 17-20)

### Week 17: Sailing Basics
- [ ] Dock building
- [ ] Boat purchase
- [ ] Basic ocean tiles
- [ ] Boat movement (click to sail)
- [ ] Simple wave animation
- [ ] Port arrival detection

### Week 18: Islands
- [ ] 3 island map locations
- [ ] Island discovery system
- [ ] Island resources
- [ ] Island NPCs
- [ ] Trade with island merchants
- [ ] Travel time (in-game)

### Week 19: Pirates
- [ ] Pirate NPC sprites
- [ ] Pirate encounter trigger
- [ ] Fight or flee choice
- [ ] Pirate loot (if defeated)
- [ ] Trade with pirates
- [ ] Anti-pirate measures

### Week 20: Economy Finalization
- [ ] Global market prices
- [ ] Trade route system
- [ ] Passive income from buildings
- [ ] Family wealth tracking
- [ ] Legacy achievements
- [ ] End-game scoring

### Phase 5 Milestone: Sailing and pirates functional

---

## Phase 6 Tasks (Weeks 21-24)

### Week 21: Visual Polish
- [ ] Character sprite with walk animations (8 directions or 4)
- [ ] Idle animations
- [ ] Tool use animations
- [ ] Season-specific ground tiles
- [ ] Day/night lighting overlay
- [ ] Weather particles

### Week 22: Audio
- [ ] Background music (seasonal themes)
- [ ] Tool SFX
- [ ] UI click sounds
- [ ] Ambient sounds (birds, water, wind)
- [ ] Footstep sounds
- [ ] Event notification sounds

### Week 23: UI Polish
- [ ] Tutorial pop-up system
- [ ] Settings menu (time speed, sound, difficulty)
- [ ] Colorblind mode options
- [ ] Text size options
- [ ] Key binding display
- [ ] Save/load UI redesign

### Week 24: Tutorial & Game Loop
- [ ] New game tutorial sequence
- [ ] First-year tutorial goals
- [ ] Tutorial arrow/highlight system
- [ ] Achievement system
- [ ] Main menu redesign
- [ ] Title screen with family tree art

### Phase 6 Milestone: Playable from start to generational succession

---

## Phase 7: Asset Production (Parallel to coding)

### Pixel Art (Weeks 1-20, ongoing)
- [ ] Base human character template (idle, walk 4-dir, tools)
- [ ] Character creation options (hair, clothing, colors)
- [ ] Race variants (elf ears, orc tusks, etc.)
- [ ] All 32×32 tiles (grass, dirt, water, stone, sand, wood)
- [ ] Building sprites (house, barn, shop, tavern, etc.)
- [ ] Item sprites (tools, seeds, crops, fish, weapons)
- [ ] UI frame sprites
- [ ] NPC sprites (8 core NPCs)
- [ ] Animal sprites (chicken, cow, sheep)
- [ ] Boat sprites (rowboat, sloop, galleon)
- [ ] Island tilesets
- [ ] Season variants (snow, fall colors, spring flowers)

### Audio Production (Weeks 8-20)
- [ ] Spring theme
- [ ] Summer theme
- [ ] Autumn theme
- [ ] Winter theme
- [ ] Village theme
- [ ] Menu theme
- [ ] Death/memorial theme
- [ ] All tool SFX
- [ ] Footstep SFX
- [ ] UI SFX

---

## Key Technical Notes

### Save System Priority
Save/load must work from Week 4 onward. Everything depends on persistent data. Test save/load every week.

### NPC Memory Architecture
NPC memory is critical — design the data model carefully in Phase 1 so it can scale to 20+ generations without performance issues. Use generational indices, not full character copies.

### Performance Targets
- 60 FPS on mid-range hardware
- < 100ms save time
- < 500MB memory usage
- Tile map chunking for large worlds

### Git Branch Strategy
```
main - stable, tested
├── prototype - core systems
├── world - map and tiles
├── characters - character system
├── npcs - NPC AI
├── sailing - sailing system
└── assets - art and audio
```

Merge to main when phase is complete and tested.

---

## Definition of Done

### Phase 1 Complete When:
- [ ] Player can move in 4 directions on a tile map
- [ ] Day/night cycle runs at correct speed
- [ ] Player ages and dies naturally
- [ ] Game saves and loads correctly
- [ ] No crashes during 1 in-game year

### Phase 2 Complete When:
- [ ] Player can farm, harvest, and sell crops
- [ ] Inventory works (add/remove/use items)
- [ ] Player can marry and have children
- [ ] Death transitions to heir selection
- [ ] Inheritance transfers to selected heir

### Full Game Complete When:
- [ ] All 6 professions playable
- [ ] All 8 core NPCs remember past generations
- [ ] Sailing and pirates work
- [ ] 3 generations can pass with full continuity
- [ ] Family tree displays correctly
- [ ] No critical bugs in main game loop

---

*This plan is a living document. Update as scope evolves.*