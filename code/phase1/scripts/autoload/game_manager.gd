# GameManager.gd
# Central game state singleton
# Handles: current character, game time, game speed, pause state

extends Node

# Game time tracking
var year: int = 1
var season: int = 0  # 0=spring, 1=summer, 2=autumn, 3=winter
var day: int = 1
var hour: int = 6    # Start at dawn
var minute: int = 0

# Game speed (1.0 = real-time, 2.0 = 2x, etc.)
var game_speed_multiplier: float = 1.0

# Current player character ID
var current_character_id: String = ""

# Game state
var is_paused: bool = false
var is_game_over: bool = false

# Season names for display
const SEASON_NAMES: Array = ["Spring", "Summer", "Autumn", "Winter"]

func _ready():
	print("GameManager loaded")
	print("Starting Year ", year, " - ", SEASON_NAMES[season], " Day ", day)

# Get current season name
func get_season_name() -> String:
	return SEASON_NAMES[season]

# Advance time by delta
func advance_time(delta: float):
	if is_paused:
		return
	
	var ticks_per_second = 10.0 * game_speed_multiplier  # 10 ticks per real second at 1x
	var new_ticks = int(delta * 1000 * ticks_per_second / 1000)
	
	for i in range(new_ticks):
		_tick_time()

# Internal tick (simpler for clarity)
func _tick_time():
	minute += 1
	if minute >= 60:
		minute = 0
		hour += 1
		EventBus.emit_signal("hour_changed", hour)
		if hour >= 24:
			hour = 0
			_advance_day()

func _advance_day():
	day += 1
	EventBus.emit_signal("day_changed", day)
	if day > 28:  # 28 days per season
		day = 1
		_advance_season()

func _advance_season():
	season = (season + 1) % 4
	EventBus.emit_signal("season_changed", season)
	if season == 0:
		year += 1
		EventBus.emit_signal("year_changed", year)

# Pause/resume game
func pause():
	is_paused = true

func resume():
	is_paused = false

func toggle_pause():
	is_paused = !is_paused

# Set game speed
func set_game_speed(speed: float):
	game_speed_multiplier = clamp(speed, 0.0, 10.0)

# Get formatted time string
func get_time_string() -> String:
	var hour_str = str(hour).pad_zeros(2)
	var min_str = str(minute).pad_zeros(2)
	return hour_str + ":" + min_str

# Get formatted date string
func get_date_string() -> String:
	return SEASON_NAMES[season] + " Day " + str(day) + ", Year " + str(year)

# Set current character
func set_current_character(char_id: String):
	current_character_id = char_id
	EventBus.emit_signal("character_changed", char_id)

# Check if game should end (lineage extinct)
func check_game_over():
	if is_game_over:
		return true
	return false

func trigger_game_over():
	is_game_over = true
	pause()
	EventBus.emit_signal("game_over")