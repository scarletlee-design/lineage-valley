# LINEAGE VALLEY — Technical Architecture

## Engine: Godot 4.x

## Scene Tree Structure

```
LineageValley (MainLoop)
├── GameManager (autoload singleton)
│   ├── TimeManager
│   ├── SaveManager
│   ├── AudioManager
│   └── EventBus
│
├── WorldRoot (Node2D)
│   ├── Camera2D (follows player)
│   ├── TileMap (ground layer)
│   ├── TileMap (building layer)
│   ├── TileMap (decoration layer)
│   ├── TileMap (collision layer - separate)
│   └── Objects (Node2D container)
│       ├── Buildings[]
│       ├── NPCs[]
│       ├── Items[]
│       └── Player
│
├── UI (CanvasLayer)
│   ├── HUD
│   │   ├── TimeDisplay
│   │   ├── SeasonIndicator
│   │   ├── GoldDisplay
│   │   └── MiniMap
│   ├── MenuLayer
│   │   ├── InventoryUI
│   │   ├── CharacterSheet
│   │   ├── FamilyTreeUI
│   │   ├── SkillTreeUI
│   │   ├── SettingsMenu
│   │   └── SaveLoadMenu
│   └── DialogLayer
│       ├── DialogBox
│       └── ChoiceMenu
│
└── Audio (Node)
    ├── MusicPlayer
    └── SFXPlayer
```

## Character Scene Structure

```
Character (Area2D / KinematicBody2D)
├── Sprite2D (animated sprite)
├── CollisionShape2D
├── InteractionArea (Area2D for dialog/interaction)
├── StatsComponent
│   ├── Health
│   ├── Energy
│   └── Stats (str, int, cha, luk, vit)
├── SkillComponent
│   ├── ProfessionSkills[]
│   └── SkillTrees[]
├── InventoryComponent
├── RelationshipComponent
│   ├── FamilyTree
│   └── NpcRelationships{}
├── AgingComponent
│   ├── CurrentAge
│   ├── MaxAge
│   └── AgingStage
└── MemoryComponent
    └── MemoryLog[] (events witnessed)
```

## NPC Extended Structure

```
NPC (Character)
├── NpcAI (StateMachine)
│   ├── Idle
│   ├── Working
│   ├── Socializing
│   ├── Sleeping
│   └── Wandering
├── ScheduleData
│   ├── Monday: {7:00 work, 12:00 lunch, 18:00 home}
│   ├── ... (per day or per season)
│   └── Holiday: (special schedule)
├── DialogTree
│   ├── Topics[] (unlocked by events/memories)
│   ├── MemoryResponses[] (references past PC generations)
│   └── Quests[]
└── LineageMemory
    └── PastCharacterRelationships[]
        └── {charId, name, gen, relationship, events}
```

## World Data Structures

### Tile Types
```gdscript
enum TileType {
    GRASS, DIRT, STONE, WATER, DEEP_WATER,
    SAND, WOOD_FLOOR, PATH, ROAD,
    FARM_PLOT, GARDEN_BED
}
```

### Building Types
```gdscript
enum BuildingType {
    HOUSE, BARN, GREENHOUSE, MILL,
    BLACKSMITH_FORGE, TAVERN, SHOP, CHURCH,
    TOWN_HALL, DOCK, LIGHTHOUSE, GRAVEYARD
}
```

### Time System
```gdscript
class TimeOfDay:
    var hour: int      # 0-23
    var minute: int   # 0-59
    var day: int       # 1-28
    var season: Season
    var year: int

enum Season { SPRING, SUMMER, AUTUMN, WINTER }
enum Weather { CLEAR, CLOUDY, RAIN, STORM, SNOW, FOG }
```

## Data Models

### SaveFile (JSON)
```json
{
  "header": {
    "version": "1.0",
    "saveName": "My Family Legacy",
    "createdAt": "ISO8601",
    "lastPlayedAt": "ISO8601",
    "playTimeSeconds": 36000
  },
  "time": {
    "hour": 14,
    "minute": 30,
    "day": 7,
    "season": "spring",
    "year": 15
  },
  "currentPlayer": "char_001",
  "characters": {
    "char_001": {
      "id": "char_001",
      "name": "Aldric",
      "surname": "Greenfield",
      "race": "human",
      "gender": "male",
      "birthYear": 0,
      "age": 45,
      "isDead": false,
      "isGhost": false,
      "profession": "farmer",
      "skills": {
        "farming": {
          "level": 7,
          "xp": 3500,
          "tier": 3
        },
        "blacksmith": {...}
      },
      "stats": {
        "strength": 12,
        "intelligence": 8,
        "charisma": 14,
        "luck": 10,
        "vitality": 11
      },
      "traits": ["hardworking", "kind", "ambitious"],
      "appearance": {
        "hairColor": "#4a3728",
        "eyeColor": "#6b8e23",
        "skinTone": "#e8c4a0",
        "build": "average",
        "clothing": ["shirt_green", "pants_brown", "hat_straw"]
      },
      "inventory": [...],
      "position": {"x": 128, "y": 256},
      "homeLocation": {"tileX": 10, "tileY": 15},
      "familyId": "fam_greenfield",
      "parentIds": ["char_000", null],
      "spouseId": "char_002",
      "childIds": ["char_003", "char_004"]
    }
  },
  "family": {
    "fam_greenfield": {
      "name": "Greenfield",
      "founderId": "char_001",
      "currentHeadId": "char_001",
      "ancestors": ["char_000"],
      "allMembers": ["char_001", "char_002", "char_003"],
      "graveyardPosition": {"tileX": 12, "tileY": 16},
      "headstones": [
        {
          "characterId": "char_000",
          "deathYear": 15,
          "cause": "old_age",
          "epitaph": "Beloved founder of the Greenfield line"
        }
      ],
      "achievements": ["first_harvest", "first_marriage"],
      "totalWealth": 25000,
      "legacyScore": 1250
    }
  },
  "world": {
    "tileStates": {
      "farm_plots": {
        "plot_0": {"crop": "wheat", "growthDay": 5, "watered": true},
        "plot_1": null
      },
      "buildings": [
        {
          "id": "bld_001",
          "type": "barn",
          "ownerFamilyId": "fam_greenfield",
          "tileX": 8,
          "tileY": 14,
          "level": 2,
          "inventory": [...],
          "employees": []
        }
      ],
      "npcs": {
        "npc_miriam": {
          "currentSchedule": "monday",
          "position": {"x": 256, "y": 384},
          "currentState": "working",
          "relationshipToFamily": 75,
          "memoryLog": [
            {"characterId": "char_000", "year": 5, "event": "wedding", "opinion": 80},
            {"characterId": "char_001", "year": 10, "event": "became_head", "opinion": 85}
          ]
        }
      }
    }
  },
  "economy": {
    "globalGold": 50000,
    "familyBalances": {
      "fam_greenfield": 8500
    },
    "tradeRoutes": [],
    "marketPrices": {
      "wheat": 25,
      "iron_ore": 50,
      "fish": 30
    }
  },
  "weather": {
    "current": "clear",
    "forecast": ["clear", "cloudy", "rain", "clear"]
  },
  "settings": {
    "gameSpeed": 1.0,
    "timeOfDay": "realtime",
    "difficulty": "normal"
  }
}
```

## Key Systems Implementation

### 1. Aging System
```gdscript
func _process_age(delta):
    # Real-time aging
    game_time += delta * time_multiplier
    
    if game_time >= year_ticks:
        age += 1
        year_ticks += YEAR_LENGTH
        
        # Aging effects
        if age >= 70:
            death_chance = (age - 70) * 0.05  # 5% per year after 70
            
        if randf() < death_chance:
            trigger_death()
```

### 2. Succession System
```gdscript
func prepare_succession():
    var heirs = get_living_descendants(current_character_id)
    if heirs.size() == 0:
        # CHECK FOR GAME OVER
        check_lineage_extinct()
    else:
        show_heir_selection_ui(heirs)

func switch_to_heir(heir_id):
    var old_char = get_character(current_character_id)
    old_char.die()
    
    current_character_id = heir_id
    var new_char = get_character(heir_id)
    
    # Transfer partial inventory (inheritance rules)
    transfer_inheritance(old_char, new_char)
    
    # Switch player control
    player.reparent_to(new_char)
    camera.follow(new_char)
```

### 3. Trait Inheritance
```gdscript
func inherit_traits(child, mother, father):
    # 60% direct pass, 40% random
    var traits = []
    
    # Pick 2 traits from each parent (1 dominant each)
    traits.append(pick_dominant_trait(mother.traits))
    traits.append(pick_dominant_trait(father.traits))
    
    # Add random traits from full pool
    var pool = ALL_TRAITS
    pool.erase(traits[0])
    pool.erase(traits[1])
    traits.append(pick_random(pool, 2))
    
    child.traits = traits
    
    # Skill bonus: 30% chance to boost parent's best skill
    if randf() < 0.3:
        var parent_best = get_best_skill(mother) if randf() < 0.5 else get_best_skill(father)
        child.skill_bonus[parent_best] = 0.3
```

### 4. NPC Memory System
```gdscript
func record_event(npc_id, event_type, details):
    var memory = {
        "character_id": current_character_id,
        "character_name": get_character_name(current_character_id),
        "generation": get_current_generation(),
        "year": game_time.year,
        "event": event_type,
        "details": details
    }
    npcs[npc_id].memory_log.append(memory)
    npcs[npc_id].relationship_score += get_event_relationship_mod(event_type)

func get_npc_dialog(npc_id):
    var topic = active_topic
    
    # Check memory for personalized responses
    var memories = npcs[npc_id].memory_log
    for memory in memories:
        if memory.character_id == "char_000":
            # "I remember your grandmother's wedding..."
            return generate_memory_dialog(npc_id, memory)
    
    return get_standard_dialog(topic)
```

## Godot Project Files

### project.godot (essentials)
```
config_version=5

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

### Autoloads (Singletons)
```
GameManager - Central game state
SaveManager - File I/O, cloud save
AudioManager - Music, SFX
EventBus - Pub/sub for decoupled systems
```

---

## Next Steps

1. Set up Godot 4.x project with proper structure
2. Create base character and player scene
3. Implement tilemap with sample farm tileset
4. Build core time/aging system
5. Implement save/load

See `IMPLEMENTATION_PLAN.md` for detailed task breakdown.