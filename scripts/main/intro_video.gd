extends Control

const GAME_SCENE_PATH := "res://scenes/main/DeskverseMain.tscn"

@onready var video_player: VideoStreamPlayer = $VideoStreamPlayer

var _mute_btn: Button

func _ready() -> void:
	_mute_btn = Button.new()
	_mute_btn.toggle_mode = true
	_mute_btn.button_pressed = true
	_mute_btn.text = "🔊"
	_mute_btn.add_theme_font_size_override("font_size", 32)
	_mute_btn.position = Vector2(30, 30)
	_mute_btn.custom_minimum_size = Vector2(50, 50)
	_mute_btn.toggled.connect(_on_mute_toggled)
	add_child(_mute_btn)

	if ResourceLoader.exists("res://assets/video/intro_game.ogv"):
		video_player.stream = load("res://assets/video/intro_game.ogv")
		video_player.play()
	else:
		# Neu chua co video gi ca thi vao luon game cho khoi loi
		_on_video_finished()
		return

	if !video_player.finished.is_connected(_on_video_finished):
		video_player.finished.connect(_on_video_finished)

func _on_mute_toggled(toggled_on: bool) -> void:
	if toggled_on:
		video_player.volume_db = 0.0
		_mute_btn.text = "🔊"
	else:
		video_player.volume_db = -80.0
		_mute_btn.text = "🔇"

func _input(event: InputEvent) -> void:
	if (event is InputEventKey) and event.keycode == KEY_SPACE and event.pressed:
		_on_video_finished()

func _on_video_finished() -> void:
	if is_instance_valid(video_player):
		video_player.stop()
	get_tree().change_scene_to_file(GAME_SCENE_PATH)
