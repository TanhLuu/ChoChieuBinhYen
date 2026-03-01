extends Node2D

@export var room_seed: int = 20260301
@export var room_count: int = 6
@export var room_spacing: float = 420.0

var generated_positions: Array[Vector2] = []


func _ready() -> void:
	generate_linear_mvp_layout()


func generate_linear_mvp_layout() -> void:
	generated_positions.clear()
	var rng := RandomNumberGenerator.new()
	rng.seed = room_seed

	for i in room_count:
		var offset_y := rng.randf_range(-90.0, 90.0)
		generated_positions.append(Vector2(i * room_spacing, offset_y))
