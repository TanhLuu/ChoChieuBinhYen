class_name CauVang
extends Node2D

@export var follow_distance: float = 72.0
@export var follow_speed: float = 200.0

var player: Player
var loyalty_system: LoyaltySystem

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func set_player(value: Player) -> void:
	player = value


func set_loyalty_system(system: LoyaltySystem) -> void:
	loyalty_system = system


func _physics_process(delta: float) -> void:
	if player == null:
		return

	var to_player := player.global_position - global_position
	if to_player.length() > follow_distance:
		global_position += to_player.normalized() * follow_speed * delta
		sprite.flip_h = to_player.x < 0.0
		sprite.play("walk")
	else:
		sprite.play("idle")

	if loyalty_system == null:
		return

	if loyalty_system.get_loyalty_state() == "high" and randi() % 240 == 0:
		loyalty_system.apply_event("companion_helped")

	sprite.position.y = -8.0 + sin(Time.get_ticks_msec() / 110.0) * 1.0
