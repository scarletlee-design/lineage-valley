# SaveManager.gd
# Handles all save/load operations
# Uses JSON format for saves

extends Node

const SAVE_DIR: String = "user://saves/"
const AUTO_SAVE_INTERVAL: float = 300.0  # 5 minutes real-time
const MAX_SAVE_SLOTS: int = 10

var auto_save_timer: float = 0.0
var current_save_path: String = ""

func _ready():
	# Ensure save directory exists
	DirAccess.make_dir_recursive(SAVE_DIR)
	print("SaveManager loaded - save directory: ", SAVE_DIR)

# Main save function
func save_game(slot_name: String = "quick") -> bool:
	var save_path = SAVE_DIR + slot_name + ".json"
	current_save_path = save_path
	
	var save_data = _collect_save_data()
	var json_string = JSON.stringify(save_data, "\t")
	
	var file = FileAccess.open(save_path, FileAccess.WRITE)
	if file == null:
		push_error("SaveManager: Failed to open save file: " + save_path)
		return false
	
	file.store_string(json_string)
	file.close()
	
	print("SaveManager: Game saved to ", save_path)
	EventBus.emit_signal("game_saved", slot_name)
	return true

# Main load function
func load_game(slot_name: String = "quick") -> bool:
	var load_path = SAVE_DIR + slot_name + ".json"
	
	if not FileAccess.file_exists(load_path):
		push_error("SaveManager: Save file not found: " + load_path)
		return false
	
	var file = FileAccess.open(load_path, FileAccess.READ)
	if file == null:
		push_error("SaveManager: Failed to open save file: " + load_path)
		return false
	
	var json_string = file.get_as_text()
	file.close()
	
	var json = JSON.new()
	var parse_result = json.parse(json_string)
	if parse_result != OK:
		push_error("SaveManager: JSON parse error")
		return false
	
	var save_data = json.data
	_apply_save_data(save_data)
	
	print("SaveManager: Game loaded from ", load_path)
	EventBus.emit_signal("game_loaded", slot_name)
	return true

# Check if save exists
func save_exists(slot_name: String = "quick") -> bool:
	return FileAccess.file_exists(SAVE_DIR + slot_name + ".json")

# Get list of save slots
func get_save_slots() -> Array:
	var slots = []
	for i in range(MAX_SAVE_SLOTS):
		var slot_name = "slot_" + str(i)
		if save_exists(slot_name):
			var data = _get_save_header(slot_name)
			slots.append(data)
	return slots

# Get save file header info without loading full file
func _get_save_header(slot_name: String) -> Dictionary:
	var path = SAVE_DIR + slot_name + ".json"
	var file = FileAccess.open(path, FileAccess.READ)
	if file == null:
		return {}
	
	var json = JSON.new()
	json.parse(file.get_as_text())
	file.close()
	
	var data = json.data
	if data.has("header"):
		return data["header"]
	return {}

# Collect all game data for saving
func _collect_save_data() -> Dictionary:
	var save_data = {
		"header": {
			"version": "1.0",
			"save_name": "Lineage Valley Save",
			"created_at": Time.get_datetime_string_from_system(),
			"last_played_at": Time.get_datetime_string_from_system(),
			"play_time_seconds": 0
		},
		"time": {
			"year": GameManager.year,
			"season": GameManager.season,
			"day": GameManager.day,
			"hour": GameManager.hour,
			"minute": GameManager.minute
		},
		"settings": {
			"game_speed": GameManager.game_speed_multiplier
		},
		"characters": {},
		"family": {},
		"world": {},
		"economy": {}
	}
	
	# Add character data if character manager exists
	if has_node("/root/CharacterManager"):
		save_data["characters"] = get_node("/root/CharacterManager").get_all_character_data()
	
	# Add family data if family manager exists
	if has_node("/root/FamilyManager"):
		save_data["family"] = get_node("/root/FamilyManager").get_family_data()
	
	return save_data

# Apply loaded data to game state
func _apply_save_data(data: Dictionary):
	if data.has("time"):
		var t = data["time"]
		GameManager.year = t.get("year", 1)
		GameManager.season = t.get("season", 0)
		GameManager.day = t.get("day", 1)
		GameManager.hour = t.get("hour", 6)
		GameManager.minute = t.get("minute", 0)
	
	if data.has("settings"):
		var s = data["settings"]
		GameManager.set_game_speed(s.get("game_speed", 1.0))
	
	# Load character data
	if data.has("characters") and has_node("/root/CharacterManager"):
		get_node("/root/CharacterManager").load_all_character_data(data["characters"])
	
	# Load family data
	if data.has("family") and has_node("/root/FamilyManager"):
		get_node("/root/FamilyManager").load_family_data(data["family"])

# Auto-save logic (call from _process)
func _process(delta):
	auto_save_timer += delta
	if auto_save_timer >= AUTO_SAVE_INTERVAL:
		auto_save_timer = 0.0
		if current_save_path != "":
			save_game("auto")

# Delete a save slot
func delete_save(slot_name: String) -> bool:
	var path = SAVE_DIR + slot_name + ".json"
	if FileAccess.file_exists(path):
		DirAccess.remove_absolute(path)
		print("SaveManager: Deleted ", path)
		return true
	return false

# Copy save slot
func copy_save(from_slot: String, to_slot: String) -> bool:
	if not save_exists(from_slot):
		return false
	if save_exists(to_slot):
		DirAccess.remove_absolute(SAVE_DIR + to_slot + ".json")
	
	var from_path = SAVE_DIR + from_slot + ".json"
	var to_path = SAVE_DIR + to_slot + ".json"
	
	var from_file = FileAccess.open(from_path, FileAccess.READ)
	if from_file == null:
		return false
	
	var content = from_file.get_as_text()
	from_file.close()
	
	var to_file = FileAccess.open(to_path, FileAccess.WRITE)
	if to_file == null:
		return false
	
	to_file.store_string(content)
	to_file.close()
	return true