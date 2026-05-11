# TASK: Phase 1 - TileMap System
# Priority: 3
# Status: PENDING
# Assigned to: agent-core-dev

## Requirements
- Task p1-godot-setup must be completed
- Task p1-character should be in progress or completed
- Continue building in: `/Users/jonathanlee/.openclaw/workspace/lineage-valley/code/phase1/`

## Deliverables

### 1. Base Tileset

Create a 32x32 pixel tileset with these base tiles:
- `grass_spring.png` - Vibrant green grass (base tile)
- `grass_summer.png` - Darker lush green  
- `grass_autumn.png` - Yellow-tinted grass
- `grass_winter.png` - Gray/brown dormant grass
- `dirt.png` - Brown tilled soil
- `path_dirt.png` - Lighter dirt path
- `water.png` - Blue water (animated 3 frames)
- `water_deep.png` - Darker deep water
- `sand.png` - Light beige sand
- `stone.png` - Gray stone path
- `farm_plot_empty.png` - Tilled soil ready for planting
- `farm_plot_growing.png` - Green sprouts
- `farm_plot_ready.png` - Mature crops

Create using Python PIL or ImageMagick. Each tile 32x32 PNG.

### 2. TileMap Scene

Create `scenes/world/farm.tscn`:

```godot
farm.tscn structure:
Node2D (positioned at world origin)
├── TileMap (ground_layer)
│   └── Uses grass tiles as default
├── TileMap (decoration_layer) 
│   └── Flowers, rocks, grass tufts
├── TileMap (building_layer)
│   └── Farm buildings, fences
└── CollisionTileMap (collision_layer)
    └── Wall collision tiles
```

**TileMap Layers:**
1. **Ground Layer** (z-index: 0) - Grass, dirt, paths, water
2. **Decoration Layer** (z-index: 1) - Flowers, rocks, bushes
3. **Building Layer** (z-index: 2) - Houses, barns, fences
4. **Collision Layer** (z-index: 3, separate TileMap) - Invisible walls

### 3. TileMap Script

Create `scripts/world/tilemap_manager.gd`:

```gdscript
extends Node2D

enum TileLayers { GROUND, DECORATION, BUILDING, COLLISION }

@export var ground_tilemap: TileMap
@export var decoration_tilemap: TileMap
@export var building_tilemap: TileMap

# Tile IDs
const GRASS_SPRING = 0
const GRASS_SUMMER = 1
const GRASS_AUTUMN = 2
const GRASS_WINTER = 3
const DIRT = 4
const PATH = 5
const WATER = 6
const WATER_DEEP = 7
const SAND = 8
const FARM_PLOT = 9

func _ready():
    # Load tilesets for each layer
    pass

func set_tile(layer: TileLayers, x: int, y: int, tile_id: int):
    match layer:
        TileLayers.GROUND:
            ground_tilemap.set_cell(0, Vector2i(x, y), 0, Vector2i(tile_id, 0))
        # ... etc

func get_tile(layer: TileLayers, x: int, y: int) -> int:
    pass

func update_season_tiles(season: String):
    # Swap grass tiles based on current season
    pass

func _generate_farm_map():
    # Create starting 32x32 farm area
    # Fill with grass
    # Place farm plots in center
    # Add path from home to road
    pass
```

### 4. Farm Layout

Create a 32x24 tile starting farm:
```
[Tree border on top and left]
[Road on right edge]
[House in top-left quadrant]
[Barn below house]
[6-8 farm plots in center-right area]
[Fence around property]
```

### 5. Camera Bounds

Set camera limits so player can't scroll beyond map edges.

## Completion Criteria
- [ ] All base tiles are 32x32 PNG
- [ ] TileMap renders correctly with ground tiles
- [ ] Farm layout matches description
- [ ] Player can walk on grass/dirt but not through water/walls
- [ ] Season tile switching works

## After This Task
Move to: `p1-time.md` (Time System)