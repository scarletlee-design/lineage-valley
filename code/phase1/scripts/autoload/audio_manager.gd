# AudioManager.gd
# Handles all game audio - music and sound effects

extends Node

@onready var music_player: AudioStreamPlayer = $MusicPlayer
@onready var sfx_player: AudioStreamPlayer = $SFXPlayer

# Volume controls (0.0 to 1.0)
var music_volume: float = 0.7
var sfx_volume: float = 0.8

# Current music track
var current_music: String = ""

# Music bank
var season_music: Dictionary = {
	"spring": "",
	"summer": "",
	"autumn": "",
	"winter": ""
}

func _ready():
	print("AudioManager loaded")
	music_player.volume_db = linear_to_db(music_volume)
	sfx_player.volume_db = linear_to_db(sfx_volume)

# Play background music
func play_music(track_name: String):
	if current_music == track_name:
		return
	
	current_music = track_name
	# TODO: Load actual audio file when available
	# var stream = load("res://assets/audio/music/" + track_name + ".ogg")
	# music_player.stream = stream
	# music_player.play()
	pass

# Play seasonal music based on current season
func play_seasonal_music(season: int):
	var season_names = ["spring", "summer", "autumn", "winter"]
	var track = season_music.get(season_names[season], "")
	if track != "":
		play_music(track)

# Play sound effect
func play_sfx(sfx_name: String):
	# TODO: Load actual audio file when available
	# var stream = load("res://assets/audio/sfx/" + sfx_name + ".ogg")
	# sfx_player.stream = stream
	# sfx_player.play()
	pass

# Common SFX
func play_ui_click():
	play_sfx("ui_click")

func play_ui_select():
	play_sfx("ui_select")

func play_item_pickup():
	play_sfx("item_pickup")

func play_tool_use():
	play_sfx("tool_use")

func play_death():
	play_sfx("death")

func play_coin():
	play_sfx("coin")

# Volume controls
func set_music_volume(volume: float):
	music_volume = clamp(volume, 0.0, 1.0)
	music_player.volume_db = linear_to_db(music_volume)

func set_sfx_volume(volume: float):
	sfx_volume = clamp(volume, 0.0, 1.0)
	sfx_player.volume_db = linear_to_db(sfx_volume)

# Mute controls
func mute_music():
	music_player.volume_db = linear_to_db(0.0)

func unmute_music():
	music_player.volume_db = linear_to_db(music_volume)

func mute_sfx():
	sfx_player.volume_db = linear_to_db(0.0)

func unmute_sfx():
	sfx_player.volume_db = linear_to_db(sfx_volume)

# Stop music
func stop_music():
	music_player.stop()
	current_music = ""

# Fade out music
func fade_out_music(duration: float = 1.0):
	var tween = create_tween()
	tween.tween_property(music_player, "volume_db", -80.0, duration)
	tween.tween_callback(stop_music)