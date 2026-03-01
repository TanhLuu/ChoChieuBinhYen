class_name MutantDuck
extends Node2D

@export var move_speed: float = 140.0
@export var explode_distance: float = 48.0

var target: Player

@onready var sprite: Sprite2D = $Sprite2D


func set_target(value: Player) -> void:
	target = value


func _physics_process(delta: float) -> void:
	if target == null:
		return

	var to_target := target.global_position - global_position
	if to_target.length() <= explode_distance:
		queue_free()
		return

	global_position += to_target.normalized() * move_speed * delta
	sprite.flip_h = to_target.x < 0.0
	sprite.position.y = -6.0 + sin(Time.get_ticks_msec() / 100.0) * 0.9
