# HUD.gd
# Heads-up display showing game stats

extends CanvasLayer

@onready var time_label: Label = $MainPanel/TimeContainer/TimeLabel
@onready var date_label: Label = $MainPanel/TimeContainer/DateLabel
@onready var gold_label: Label = $MainPanel/StatsContainer/GoldLabel
@onready var season_label: Label = $MainPanel/SeasonContainer/SeasonLabel

var last_hour: int = -1

func _ready():
	print("HUD initialized")
	_update_display()

func _process(delta):
	_update_display()

func _update_display():
	# Only update if time changed
	if GameManager.hour != last_hour:
		last_hour = GameManager.hour
		time_label.text = GameManager.get_time_string()
		date_label.text = GameManager.get_date_string()
		season_label.text = GameManager.get_season_name()

func update_gold(amount: int):
	gold_label.text = str(amount) + " G"

# Button handlers
func _on_menu_button_pressed():
	EventBus.emit_signal("menu_opened", "main")
	get_tree().paused = true

func _on_save_button_pressed():
	SaveManager.save_game("quick")
	AudioManager.play_ui_click()

func _on_settings_button_pressed():
	EventBus.emit_signal("menu_opened", "settings")