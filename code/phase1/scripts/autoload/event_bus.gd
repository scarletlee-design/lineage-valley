# EventBus.gd
# Central pub/sub event system for decoupled communication between systems

extends Node

# Time events
signal hour_changed(hour: int)
signal day_changed(day: int)
signal season_changed(season: int)
signal year_changed(year: int)

# Character events
signal character_changed(character_id: String)
signal character_died(character_id: String)
signal character_born(character_id: String)
signal character_married(character_id: String, spouse_id: String)

# Game events
signal game_saved(slot_name: String)
signal game_loaded(slot_name: String)
signal game_over
signal game_paused
signal game_resumed

# UI events
signal menu_opened(menu_name: String)
signal menu_closed(menu_name: String)
signal dialog_started(npc_id: String)
signal dialog_ended

# Family events
signal heir_selected(heir_id: String)
signal inheritance_transferred(from_id: String, to_id: String)
signal family_tree_updated

# World events
signal building_constructed(building_id: String)
signal building_upgraded(building_id: String)
signal crop_harvested(crop_type: String, amount: int)
signal weather_changed(weather: String)

func _ready():
	print("EventBus initialized")