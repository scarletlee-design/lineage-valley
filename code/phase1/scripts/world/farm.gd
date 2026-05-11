# Farm.gd
# Basic farm plot management
# Handles: soil tiles, crop planting, growth, harvest

extends Node2D

# Farm plot grid (8x8 for starter farm)
const GRID_WIDTH: int = 8
const GRID_HEIGHT: int = 8
const TILE_SIZE: int = 32

# Farm state
var farm_plots: Array = []
var crop_data: Dictionary = {}

# Crop definitions
const CROPS: Dictionary = {
	"wheat": {
		"seed_cost": 10,
		"grow_time": 5,  # days
		"sell_price": 25,
		"color": Color(0.9, 0.8, 0.3)
	},
	"carrot": {
		"seed_cost": 5,
		"grow_time": 3,
		"sell_price": 15,
		"color": Color(1.0, 0.5, 0.1)
	},
	"potato": {
		"seed_cost": 5,
		"grow_time": 4,
		"sell_price": 18,
		"color": Color(0.8, 0.6, 0.4)
	},
	"tomato": {
		"seed_cost": 8,
		"grow_time": 6,
		"sell_price": 30,
		"color": Color(1.0, 0.2, 0.2)
	}
}

func _ready():
	print("Farm initialized")
	_initialize_plots()

func _initialize_plots():
	for y in range(GRID_HEIGHT):
		for x in range(GRID_WIDTH):
			farm_plots.append({
				"x": x,
				"y": y,
				"crop": null,
				"growth_day": 0,
				"watered": false
			})

func _process(delta):
	# Update crop growth visual
	queue_redraw()

func _draw():
	# Draw farm plots
	for plot in farm_plots:
		var pos = Vector2(plot.x * TILE_SIZE, plot.y * TILE_SIZE)
		
		if plot.crop == null:
			# Empty plot - show tilled soil
			draw_rect(Rect2(pos, Vector2(TILE_SIZE, TILE_SIZE)), Color(0.4, 0.3, 0.2))
		else:
			# Plot with crop
			var crop_info = CROPS.get(plot.crop)
			if crop_info != null:
				# Draw soil
				draw_rect(Rect2(pos, Vector2(TILE_SIZE, TILE_SIZE)), Color(0.5, 0.4, 0.3))
				
				# Draw crop based on growth stage
				var growth_progress = float(plot.growth_day) / crop_info.grow_time
				var crop_color = crop_info.color
				
				# Crop size based on growth
				var crop_size = TILE_SIZE * growth_progress
				var crop_offset = (TILE_SIZE - crop_size) / 2
				
				draw_rect(Rect2(pos + Vector2(crop_offset, crop_offset), Vector2(crop_size, crop_size)), crop_color)
				
				# Watered indicator
				if plot.watered:
					draw_rect(Rect2(pos + Vector2(2, 2), Vector2(6, 6)), Color(0.3, 0.5, 1.0))

# Try to plant at plot position
func plant_crop(plot_index: int, crop_type: String) -> bool:
	if plot_index < 0 or plot_index >= farm_plots.size():
		return false
	
	var plot = farm_plots[plot_index]
	if plot.crop != null:
		return false  # Already has crop
	
	if not CROPS.has(crop_type):
		return false  # Unknown crop
	
	# Check gold for seeds
	# TODO: Integrate with economy system
	# var seed_cost = CROPS[crop_type].seed_cost
	# if GameManager.gold < seed_cost:
	#     return false
	
	plot.crop = crop_type
	plot.growth_day = 0
	plot.watered = false
	
	AudioManager.play_tool_use()
	queue_redraw()
	return true

# Water a plot
func water_plot(plot_index: int) -> bool:
	if plot_index < 0 or plot_index >= farm_plots.size():
		return false
	
	var plot = farm_plots[plot_index]
	if plot.crop == null:
		return false  # No crop to water
	
	plot.watered = true
	AudioManager.play_sfx("water")
	return true

# Harvest a mature crop
func harvest_crop(plot_index: int) -> Dictionary:
	if plot_index < 0 or plot_index >= farm_plots.size():
		return {}
	
	var plot = farm_plots[plot_index]
	if plot.crop == null:
		return {}
	
	var crop_info = CROPS.get(plot.crop)
	if crop_info == null:
		return {}
	
	# Check if ready to harvest
	if plot.growth_day < crop_info.grow_time:
		return {}
	
	# Harvest!
	var result = {
		"crop": plot.crop,
		"sell_price": crop_info.sell_price,
		"color": crop_info.color
	}
	
	# Clear plot
	plot.crop = null
	plot.growth_day = 0
	plot.watered = false
	
	AudioManager.play_item_pickup()
	EventBus.emit_signal("crop_harvested", result.crop, 1)
	queue_redraw()
	
	return result

# Advance crop growth (called daily)
func advance_day():
	for plot in farm_plots:
		if plot.crop != null:
			# Growth only if watered (or rain)
			var should_grow = plot.watered || _is_rainy_day()
			if should_grow:
				plot.growth_day += 1
			plot.watered = false  # Reset watered state
	
	queue_redraw()

func _is_rainy_day() -> bool:
	var weather = TimeManager._get_current_weather() if has_node("/root/TimeManager") else "clear"
	return weather in ["rain", "storm"]

# Get plot info
func get_plot(plot_index: int) -> Dictionary:
	if plot_index < 0 or plot_index >= farm_plots.size():
		return {}
	return farm_plots[plot_index]

# Get total crops ready for harvest
func get_harvestable_count() -> int:
	var count = 0
	for plot in farm_plots:
		if plot.crop != null:
			var crop_info = CROPS.get(plot.crop)
			if crop_info != null and plot.growth_day >= crop_info.grow_time:
				count += 1
	return count