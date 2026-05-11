# TimeManager.gd
# Manages game time, day/night cycle, and season changes
# Connected to GameManager for central state

extends Node2D

# Time settings
const TICKS_PER_DAY: int = 12000  # 12000 ticks = 1 in-game day (20 min real-time)
const DAYS_PER_SEASON: int = 28
const SEASONS_PER_YEAR: int = 4

# Current time state
var ticks: int = 0
var hour_length_ticks: int = 500

# Day/night lighting
@onready var day_night_overlay: ColorRect = $DayNightOverlay
var base_day_color: Color = Color(1.0, 1.0, 1.0, 0.0)
var night_color: Color = Color(0.1, 0.1, 0.3, 0.4)

# Time display
var display_hour: int = 6
var display_minute: int = 0

func _ready():
	print("TimeManager initialized")
	
	# Connect to GameManager time events
	EventBus.hour_changed.connect(_on_hour_changed)
	EventBus.day_changed.connect(_on_day_changed)
	EventBus.season_changed.connect(_on_season_changed)

func _process(delta):
	# Advance time based on game speed
	if GameManager.is_paused:
		return
	
	var ticks_per_second = 10.0 * GameManager.game_speed_multiplier
	ticks += int(delta * 1000 * ticks_per_second / 1000)
	
	# Calculate hour from ticks
	var total_minutes = (ticks / hour_length_ticks) * 60 / 10
	display_hour = (6 + (total_minutes / 60)) % 24
	display_minute = total_minutes % 60
	
	# Update day/night overlay
	_update_lighting()
	
	# Check for hour/day/season changes in GameManager
	_check_time_transitions()

func _update_lighting():
	var progress = float(ticks % TICKS_PER_DAY) / TICKS_PER_DAY
	
	var overlay_color: Color
	if progress < 0.25:  # Dawn (6am-12pm)
		overlay_color = Color(1.0, 0.9, 0.7, 0.1)
	elif progress < 0.5:  # Day (12pm-6pm)
		overlay_color = Color(1.0, 1.0, 1.0, 0.0)
	elif progress < 0.75:  # Dusk (6pm-12am)
		overlay_color = Color(0.8, 0.5, 0.3, 0.2)
	else:  # Night (12am-6am)
		overlay_color = Color(0.1, 0.1, 0.3, 0.35)
	
	day_night_overlay.color = overlay_color

func _check_time_transitions():
	# This is handled by GameManager, but we update visual time here
	pass

func _on_hour_changed(hour: int):
	# Flash warning for elder characters near death
	# TODO: Trigger visual effect for aging characters
	pass

func _on_day_changed(day: int):
	print("Day changed to: ", day)
	# Daily events (NPC schedules, crop growth, etc.)
	EventBus.emit_signal("weather_changed", _get_current_weather())

func _on_season_changed(season: int):
	var season_names = ["Spring", "Summer", "Autumn", "Winter"]
	print("Season changed to: ", season_names[season])
	# Seasonal events, music change, etc.
	AudioManager.play_seasonal_music(season)

func _get_current_weather() -> String:
	# Simple weather system - TODO: Expand with weather simulation
	var season = GameManager.season
	var day = GameManager.day
	
	match season:
		0:  # Spring - more rain
			return "clear" if day % 3 != 0 else "rain"
		1:  # Summer - mostly clear
			return "clear" if day % 4 != 0 else "cloudy"
		2:  # Autumn - chance of storms
			return "clear" if day % 2 != 0 else "cloudy"
		3:  # Winter - snow chance
			return "clear" if day % 3 != 0 else "snow"
		_:
			return "clear"

# Get time of day description
func get_time_of_day() -> String:
	var hour = display_hour
	if hour >= 5 and hour < 9:
		return "dawn"
	elif hour >= 9 and hour < 12:
		return "morning"
	elif hour >= 12 and hour < 14:
		return "midday"
	elif hour >= 14 and hour < 18:
		return "afternoon"
	elif hour >= 18 and hour < 20:
		return "evening"
	elif hour >= 20 and hour < 22:
		return "dusk"
	else:
		return "night"

# Check if it's nighttime
func is_night() -> bool:
	return display_hour >= 20 or display_hour < 6