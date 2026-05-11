# TASK: Phase 1 - Character & Movement
# Priority: 2
# Status: PENDING
# Assigned to: agent-core-dev

## Requirements
- Continue from p1-godot-setup
- Godot project at: /Users/jonathanlee/.openclaw/workspace/lineage-valley/code/phase1/

## Deliverables

### 1. Enhanced Player Scene
Update `scenes/character/player.tscn` to include:
- SpriteSheet support (4-direction walk + idle animations)
- Proper collision shape (24x24 centered)
- Interaction area for talking to NPCs, using objects
- Tool attachment points

### 2. Movement System (player.gd)
Update `scripts/character/player.gd`:
- WASD movement (already exists, enhance smoothness)
- Arrow key support
- Collision with world tilemap
- Grid-snapped movement option for precise farm work
- Running (hold Shift for 2x speed)
- Movement direction tracking for animation

### 3. Input Actions
Add to project.godot:
```
[input]
move_up={
"deadzone": 0.5,
"events": [InputEventKey("keycode": 4194320), InputEventKey("keycode": 87)]
}
move_down={
"deadzone": 0.5,
"events": [InputEventKey("keycode": 4194322), InputEventKey("keycode": 83)]
}
move_left={
"deadzone": 0.5,
"events": [InputEventKey("keycode": 4194321), InputEventKey("keycode": 65)]
}
move_right={
"deadzone": 0.5,
"events": [InputEventKey("keycode": 4194323), InputEventKey("keycode": 68)]
}
```

### 4. Basic Tilemap
Create `scenes/world/farm_map.tscn`:
- TileMap node with 32x32 tiles
- Simple grass tileset (can use placeholder colors)
- Add `scripts/world/farm_map.gd` for map data

### 5. Camera System
Create `scripts/systems/camera.gd`:
- Camera2D follows player
- Smooth follow with lerp
- Bounds limiting (don't show outside map)
- Slight look-ahead in movement direction

## Completion Criteria
- [ ] Player moves smoothly in all 4 directions
- [ ] Player collides with tilemap boundaries
- [ ] Camera follows player smoothly
- [ ] Camera doesn't show outside map bounds
- [ ] Basic farm tilemap renders
- [ ] Movement feels good (not too fast, not sluggish)

## Notes
- Use placeholder colored squares for sprites until art agent provides assets
- Focus on feel of movement before visual polish