# LINEAGE VALLEY — Complete Game Design Specification

## 1. Vision & Concept

**Lineage Valley** is a 2D open-world life-simulation RPG with generational gameplay, combining the cozy charm of Stardew Valley with the dynasty mechanics of Crusader Kings. You live a complete life — then your story continues through your bloodline. The goal is to build the most prosperous, influential family across generations while the persistent world grows and changes around you.

**Core Fantasy:** Your family's legacy is immortal. You are not.

**Tone:** Wholesome, cozy, heartwarming. Moments of genuine emotion when characters die or children are born. Light drama, never grim.

---

## 2. Visual & Rendering Specification

### Resolution & Display
- **Internal Resolution:** 1280×720 (16:9)
- **Render Scale:** Pixel-perfect at 2x (640×360 base, scaled up)
- **Pixel Art Style:** 16×16 or 32×32 tile sizes, hand-drawn aesthetic
- **Color Palette:** Warm, saturated, seasonal shifts
  - Spring: Pastels, greens, pinks
  - Summer: Vibrant greens, golden yellows, blues
  - Autumn: Oranges, reds, browns
  - Winter: Whites, grays, soft blues

### Scene Setup
- **Camera:** Top-down follow camera with smooth lerp, slight look-ahead in movement direction
- **Lighting:** Ambient (soft), with time-of-day color grading (dawn warm, midday neutral, dusk orange, night blue)
- **Day/Night Cycle:** 20-minute real-time day (10 min day / 10 min night), affects NPC schedules and visibility

### World Layout (Valley Map)
```
    [MOUNTAINS - Mines, Cave Entrances]
              |
    [FOREST] - [VILLAGE CENTER] - [BEACH/PORT]
       |           |                  |
    [FARM] -----[RIVER]----------[OCEAN]
       |           |                  |
    [HILLS] ----[SOUTH FIELDS]----[ISLANDS]
```

**Tile Regions:**
- **Home Farm:** Starting area, expandable
- **Village Center:** Town Hall, Shops, Tavern, Forge, Church
- **Forest:** Foraging, lumber, light enemies
- **River:** Fishing spots, bridge crossings
- **Ocean/Beach:** Fishing, boating, sailing to islands
- **Mountains:** Mines, stone quarry, cave systems
- **South Fields:** Large open farmland expansion
- **Islands:** Unlockable via sailing, unique resources/races

### UI Style
- **Menus:** Semi-transparent dark panels with pixel-font text
- **Font:** "Press Start 2P" or similar pixel font
- **Color Scheme:** Warm earth tones with gold accents
- **Family Tree:** Parchment-style visual tree with character portraits

---

## 3. Simulation Specification

### Time System
- **1 In-Game Year:** ~10 hours real-time (adjustable in settings)
- **1 Season:** ~2.5 hours real-time
- **1 Day:** ~25 minutes real-time
- **Time Speed Options:** 1x, 2x, 5x, Pause

### Aging & Death
- **Lifespan:** 70-80 in-game years (can be extended by "Elixir of Life" item)
- **Aging Stages:** Young (0-30), Adult (30-55), Middle-aged (55-70), Elder (70+)
- **Death Trigger:** After year 70, chance increases each year
- **Death Types:** Natural (old age), Rare accident (mining, sailing), Combat (optional)
- **Death Screen:** Photo montage of life highlights, stats summary, burial in family plot

### Seasons & Weather
- **Spring:** Rain, blooming flowers, planting season
- **Summer:** Sunny, festivals, harvest preparation
- **Autumn:** Falling leaves, harvest, hunting
- **Winter:** Snow, ice, shorter days, mining focus
- **Weather Types:** Clear, Cloudy, Rain, Storm, Snow (winter), Fog

### World Persistence
- All buildings, relationships, economy state saved to JSON
- NPC schedules and memories persist across generations
- Family graveyards grow with each death
- Abandoned buildings can decay if not maintained

---

## 4. Character & Family Systems

### Character Creation
- **Races:** Human (default), Elf, Orc, Goblin, Dwarf, Halfling, Dragon-kin
- **Appearance:** Customizable hair, eyes, skin, build, clothing
- **Starting Stats:** Randomized base stats with racial bonuses
- **Starting Profession:** Choose from Farmer, Fisherman, Blacksmith, Tavern Owner, Shopkeeper

### Stats & Skills
**Base Stats:**
- Health (0-100)
- Energy (0-100, regenerates with rest/food)
- Strength, Intelligence, Charisma, Luck, Vitality

**Skill Trees per Profession:**
Each profession has 5 tiers with unique abilities:

**Farmer:**
- Tier 1: Basic Crops
- Tier 2: Advanced Crops + Irrigation
- Tier 3: Animal Husbandry
- Tier 4: Greenhouse + Rare Seeds
- Tier 5: Agricultural Legend (auto-harvest, crop master)

**Blacksmith:**
- Tier 1: Basic Tools
- Tier 2: Weapons + Armor
- Tier 3: Enchanting Basics
- Tier 4: Master Forging
- Tier 5: Legendary Artifacts

**Fisherman:**
- Tier 1: Basic Fishing
- Tier 2: Advanced Techniques + Boats
- Tier 3: Fish Market + Rare Fish
- Tier 4: Sailing + Navigation
- Tier 5: Legendary Fisher (all fish, island discovery)

**Mayor:**
- Tier 1: Town Council
- Tier 2: Tax System + Policies
- Tier 3: Festival Organization
- Tier 4: Town Expansion
- Tier 5: Legendary Leader (economic miracles)

**Tavern Owner:**
- Tier 1: Basic Bartending
- Tier 2: Food Service + Reputation
- Tier 3: Entertainment + Events
- Tier 4: Inn + Accommodations
- Tier 5: Legendary Host (all NPCs share rumors)

**Shopkeeper:**
- Tier 1: Basic Store
- Tier 2: Stock Management + Pricing
- Tier 3: Trade Routes + Import/Export
- Tier 4: Multiple Locations
- Tier 5: Trade Empire (global market influence)

### Family & Lineage
- **Marriage:** Date → Propose → Wedding ceremony
- **Pregnancy:** In-game 9-month cycle (fastened for gameplay)
- **Children:** 0-4 children per family, inherit mixed traits
- **Traits Passed:** ~60% of parent traits + 40% randomization
- **Traits System:**
  - Physical: Hair color, eye color, skin, build (visual only)
  - Personality: Shy, Brave, Greedy, Kind, Ambitious, Lazy, etc.
  - Skills: 30% bonus to random inherited skill

### Succession
- **Heir Selection:** Before death, designate primary heir
- **Inheritance:** Assets split (70% heir, 30% distributed)
- **Will System:** Give specific items to specific descendants
- **Ghost ANCESTORS:** Deceased characters appear as ghosts, provide advice and small bonuses

---

## 5. World & NPC Systems

### NPCs (8 Core NPCs + Expandable)
1. **Elder Miriam** — Village elder, remembers all past generations
2. **Blacksmith Gareth** — Grumpy but fair, remembers family trades
3. **Fisherman Alistair** — Cheerful, knows the river and ocean
4. **Merchant Lucia** — Runs the general store, trade expert
5. **Tavern Keeper Brennan** — All-knowing gossip, hosts events
6. **Farmer Cora** — Rival farmer, competitive but friendly
7. **Priest Elias** — Runs the church, conducts ceremonies
8. **Explorer Xin** — Adventurer, knows about islands and ruins

### NPC Memory System
Each NPC stores:
- Relationship level with ALL past characters
- Major events witnessed (wedding, death, achievements)
- Opinion of family lineage (+/- cumulative)

### NPC Schedules
- Each NPC has daily schedule (sleep, work, leisure, social)
- Schedules change on seasons, holidays, and world events
- NPCs can be invited to events, give gifts, hold conversations

---

## 6. Sailing & Exploration

### Boats & Sailing
- **Rowboat:** Basic, single-person, short range
- **Sloop:** Single mast, 2-3 crew, island travel
- **Galleon:** Multi-mast, large cargo, ocean exploration

### Pirates
- **Pirate NPCs:** Appear on ocean tiles, can be fought or traded with
- **Pirate Encounters:** Risk/reward — lose cargo or win plunder
- **Anti-Pirate Measures:** Hire guards, sail in groups, buy protection

### Islands
- **Starting Islands:** 3 unlockable islands with unique resources
- **Island Types:** Resource-rich, ruins, pirate hideout, foreign traders
- **Expansion:** More islands added in future updates

---

## 7. Economy & Trade

### Currency
- **Gold (G)** — Standard currency
- **Family Wealth** — Tracked per bloodline

### Income Systems
- **Farming:** Sell crops, animal products
- **Blacksmithing:** Sell tools, weapons
- **Fishing:** Sell fish, boat services
- **Tavern:** Food, drink, entertainment income
- **Shop:** Markup on bought/sold goods
- **Mayor:** Taxes from town businesses
- **Sailing:** Trade routes between ports

### Buildings & Housing
- **Home Farm:** Starting property, expandable
- **Family Manor:** Upgraded home over generations
- **Village Properties:** Purchase shops, taverns, farmland
- **Rental Income:** Owned buildings generate passive income

---

## 8. Technical Architecture

### Engine Choice
**Godot 4.x** — Best 2D game engine for pixel art games
- Native tilemap support
- Scene system (perfect for generational characters)
- GDScript (Python-like, AI-friendly)
- Free, open-source, no royalties

### Project Structure
```
lineage-valley/
├── assets/
│   ├── sprites/
│   │   ├── characters/    # PC and NPC sprites
│   │   ├── tiles/         # World tilesets
│   │   ├── items/         # Inventory items
│   │   ├── ui/            # Menus, icons, fonts
│   │   └── effects/       # Particles, animations
│   ├── audio/
│   │   ├── music/         # Ambient, seasonal tracks
│   │   └── sfx/           # Tool sounds, UI clicks
│   └── fonts/             # Pixel fonts
├── scenes/
│   ├── world/             # Map scenes
│   ├── characters/        # Character scenes
│   ├── ui/                # Menu scenes
│   └── systems/           # Game managers
├── scripts/
│   ├── world/             # World simulation
│   ├── characters/        # Character logic
│   ├── economy/           # Trade, shop systems
│   ├── family/            # Lineage, inheritance
│   └── ui/                # Menu controllers
├── data/
│   ├── saves/             # Save files (JSON)
│   ├── configs/           # Game configs
│   └── dialog/            # NPC dialogue trees
└── docs/                  # Design docs
```

### Save System
**JSON-based with the following structure:**
```json
{
  "version": "1.0",
  "playTime": 36000,
  "currentYear": 15,
  "currentSeason": "spring",
  "currentDay": 7,
  "currentCharacter": {
    "id": "char_001",
    "name": "Aldric",
    "race": "human",
    "age": 45,
    "profession": "farmer",
    "stats": {...},
    "skills": {...},
    "inventory": [...],
    "familyPosition": {...}
  },
  "family": {
    "lineage": {...},
    "relationships": {...},
    "graveyard": [...]
  },
  "world": {
    "buildings": [...],
    "ownedProperties": [...],
    "npcStates": {...}
  },
  "economy": {
    "gold": 5000,
    "familyWealth": 25000
  }
}
```

### Multiplayer (Future)
- Local co-op (2 players)
- Turn-based succession (pass controller)

---

## 9. Implementation Phases

### Phase 1: Core Prototype (Month 1-3)
- [ ] Godot project setup with tilemap system
- [ ] Character creation (human only, basic appearance)
- [ ] Farm map tileset and movement
- [ ] Basic farming profession (plant/grow/harvest)
- [ ] Day/night cycle and seasons
- [ ] Aging and death system (single generation)
- [ ] Save/load system
- [ ] Basic UI (inventory, stats, menu)

### Phase 2: Family System (Month 3-5)
- [ ] Marriage and children
- [ ] Trait inheritance system
- [ ] Family tree visualization
- [ ] Heir selection and succession
- [ ] Ghost/ancestor system
- [ ] Basic NPC relationships

### Phase 3: Professions (Month 5-8)
- [ ] Blacksmith, Fisherman, Tavern, Shop full systems
- [ ] Skill trees and progression
- [ ] Profession-specific tools and items
- [ ] Income and economy balance

### Phase 4: World Expansion (Month 8-11)
- [ ] Full valley map (village, forest, river, beach, mountains)
- [ ] All 8 core NPCs with dialogue and schedules
- [ ] NPC memory system
- [ ] Buildings and expansion
- [ ] Weather and seasonal events

### Phase 5: Sailing (Month 11-14)
- [ ] Boat building and upgrades
- [ ] Ocean tiles and navigation
- [ ] 3 starter islands
- [ ] Pirate encounters
- [ ] Island resources and trade

### Phase 6: Polish (Month 14-16)
- [ ] Pixel art assets (all characters, tiles, items)
- [ ] Music and SFX
- [ ] Tutorial system
- [ ] Achievements
- [ ] Accessibility options
- [ ] Performance optimization

---

## 10. Art Asset Pipeline

### Sprite Generation Strategy
1. **Character Sprites:** Generate base human template → customize per race
2. **Tilesets:** Generate 16x16 and 32x32 tiles for each terrain type
3. **Animations:** Walk cycles (4-8 frames), tool use, idle animations
4. **UI Elements:** Menu frames, icons, buttons in pixel art style

### Asset Tools
- **Aseprite:** Sprite editing (manual refinement)
- **Leonardo.ai / Midjourney:** Concept art and tile inspiration
- **Custom Scripts:** Generate sprite variations procedurally

---

## 11. Audio Design

### Music Themes
- **Spring:** Cheerful flute, birdsong
- **Summer:** Upbeat acoustic guitar, warm
- **Autumn:** Gentle piano, falling leaves
- **Winter:** Soft strings, quiet
- **Village:** Town themes, NPC themes per character
- **Combat:** (Optional) Light adventure music
- **Death/Memorial:** Emotional, bittersweet

### SFX Categories
- **Tools:** Hoe, watering can, hammer, fishing rod
- **Environment:** Wind, rain, fire, animals
- **UI:** Menu clicks, notifications, achievements
- **Character:** Footsteps, voice lines (optional)

---

## 12. Accessibility

- **Colorblind Modes:** Protanopia, Deuteranopia, Tritanopia filters
- **Adjustable Game Speed:** 0.5x to 5x
- **Large Text Mode:** 150% UI scaling
- **Tutorial System:** Contextual pop-ups for new players
- **Difficulty Settings:** Easy (slower time), Normal, Hard (faster aging)

---

## 13. Success Metrics

- **Playable Prototype:** Month 3 (farming + aging + one succession)
- **Full Game Feel:** Month 8 (all professions, full map, NPCs)
- **Complete Experience:** Month 16 (sailing, all systems, polish)
- **Target:** 10+ hours of engaging gameplay per generation × 3 generations minimum

---

*This document is the source of truth. All implementation must match this spec.*
*Last Updated: 2026-05-11*