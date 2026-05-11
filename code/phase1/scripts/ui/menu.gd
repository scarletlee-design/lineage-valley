# Menu.gd
# Main menu controller

extends CanvasLayer

@onready var menu_panel: PanelContainer = $MenuPanel
@onready var title_label: Label = $MenuPanel/VBoxContainer/TitleLabel
@onready var version_label: Label = $MenuPanel/VBoxContainer/VersionLabel

var is_visible: bool = false

func _ready():
	menu_panel.visible = false
	print("Menu initialized")

func _input(event: InputEvent):
	if event.is_action_pressed("ui_cancel"):
		if is_visible:
			close_menu()
		else:
			open_menu()

func open_menu():
	is_visible = true
	menu_panel.visible = true
	get_tree().paused = true
	AudioManager.play_ui_open()

func close_menu():
	is_visible = false
	menu_panel.visible = false
	get_tree().paused = false
	AudioManager.play_ui_click()

func _on_new_game_pressed():
	close_menu()
	# TODO: Start new game
	EventBus.emit_signal("game_started")
	print("Starting new game...")

func _on_load_game_pressed():
	close_menu()
	SaveManager.load_game("quick")

func _on_settings_pressed():
	# TODO: Open settings submenu
	pass

func _on_quit_pressed():
	get_tree().quit()

# Title screen variant (for main menu before game starts)
func show_title_screen():
	title_label.text = "LINEAGE VALLEY"
	menu_panel.visible = true
	is_visible = true