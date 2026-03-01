class_name HubNpc
extends Node2D

@export var wander_radius: float = 18.0
@export var wander_speed: float = 0.75

var _home: Vector2
var _phase: float = 0.0
var _blocked_areas: Array[Rect2] = []
var _is_seated: bool = false
var _seat_offset: Vector2 = Vector2(0, 10)
var _sprite_base_position: Vector2 = Vector2.ZERO

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	_home = global_position
	_phase = randf() * TAU
	_sprite_base_position = sprite.position


func _process(delta: float) -> void:
	if _is_seated:
		global_position = _home
		sprite.position = _sprite_base_position + _seat_offset
		sprite.flip_h = false
		return

	_phase += delta * wander_speed
	var offset := Vector2(cos(_phase) * wander_radius, sin(_phase * 1.3) * wander_radius * 0.5)
	var desired_position: Vector2 = _home + offset
	global_position = _resolve_blocked_position(desired_position)
	sprite.position = _sprite_base_position
	sprite.flip_h = offset.x < 0.0


func set_blocked_areas(areas: Array[Rect2]) -> void:
	_blocked_areas = areas.duplicate()


func _resolve_blocked_position(position: Vector2) -> Vector2:
	for area in _blocked_areas:
		if area.has_point(position):
			var center: Vector2 = area.get_center()
			var dir: Vector2 = position - center
			if dir == Vector2.ZERO:
				dir = Vector2.RIGHT
			return center + Vector2(
				dir.normalized().x * (area.size.x * 0.5 + 10.0),
				dir.normalized().y * (area.size.y * 0.5 + 10.0)
			)
	return position


func set_seated(enabled: bool, seat_offset: Vector2 = Vector2(0, 10)) -> void:
	_is_seated = enabled
	_seat_offset = seat_offset
	if _is_seated:
		wander_radius = 0.0
		wander_speed = 0.0
		global_position = _home
		sprite.position = _sprite_base_position + _seat_offset
		sprite.flip_h = false
	else:
		sprite.position = _sprite_base_position
