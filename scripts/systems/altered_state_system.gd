class_name AlteredStateSystem
extends Node

signal altered_state_started
signal altered_state_ended

@export var altered_duration: float = 5.0
@export var max_stack_before_penalty: int = 3

var _active: bool = false
var _timer: Timer
var _smoke_counter: int = 0


func _ready() -> void:
	_timer = Timer.new()
	_timer.one_shot = true
	_timer.timeout.connect(_on_altered_timeout)
	add_child(_timer)


func trigger_basic_smoke(_player: Player) -> void:
	_smoke_counter += 1
	_active = true
	altered_state_started.emit()
	_timer.start(altered_duration)

	if _smoke_counter >= max_stack_before_penalty:
		_apply_overuse_penalty()


func _on_altered_timeout() -> void:
	_active = false
	altered_state_ended.emit()


func _apply_overuse_penalty() -> void:
	_smoke_counter = 0
	print("[AlteredState] Overuse penalty triggered: inverted control / blur / hallucination placeholders")
