# TASK: Pixel Art - Character Sprites
# Priority: 1 (highest)
# Status: PENDING
# Assigned to: agent-pixel-art

## Requirements
- Generate pixel art at 32x32 or 16x16 resolution
- Stardew Valley aesthetic: charming, hand-drawn, vibrant 16-bit style
- Output format: PNG with transparency where needed
- Save to: `/Users/jonathanlee/.openclaw/workspace/lineage-valley/art/characters/`

## Deliverables

### 1. Base Human Character (Required First)
**File:** `human_base_32x32.png`

Create a cute pixel art human character template:
- Front-facing idle stance
- Simple but expressive: big eyes, warm smile
- Earth tones clothing (green/brown simple outfit)
- Transparent background
- 32x32 pixels
- Include basic color palette: skin (#E8C4A0), hair (#4A3728), shirt (#5D8A4B), pants (#8B7355)

**Animations needed:**
- `human_idle_down.png` (4 frames, loop)
- `human_idle_up.png` (4 frames, loop) 
- `human_idle_side.png` (4 frames, loop)
- `human_walk_down.png` (4 frames, loop)
- `human_walk_up.png` (4 frames, loop)
- `human_walk_side.png` (4 frames, loop)

### 2. Basic Tool Sprites
**Files:** `tool_hoe_32x32.png`, `tool_sickle_32x32.png`, `tool_watering_can_32x32.png`
- Simple, recognizable pixel icons
- Consistent style with character

### 3. Placeholder Item Icons (32x32)
- `item_seed_wheat.png` (golden wheat seed packet)
- `item_crop_wheat.png` (golden wheat bundle)
- `item_gold_coin.png` (simple gold coin)

## Style Guidelines
- 32x32 base size (can be 16x16 for finer detail)
- Clean pixel outlines, no anti-aliasing
- Warm, saturated colors
- 4-8 frame animations (standing idle, walking)
- Export as PNG with alpha channel

## Tool Options
Use whatever tools available:
- ImageMagick convert command
- Python PIL/Pillow
- Any pixel art generator

If generating with AI image tools, use prompts like:
"pixel art character sprite, 32x32, cute human farmer, green shirt, brown pants, transparent background, top-down view, game asset"

## Completion Criteria
- [ ] All character sprites are 32x32 PNG
- [ ] Animations have consistent pixel scale
- [ ] Files saved to correct directory
- [ ] Preview images visible/inspectable

## Notes
More tasks will follow for: NPC sprites, race variants (elf, orc, goblin, dwarf), buildings, tilesets.