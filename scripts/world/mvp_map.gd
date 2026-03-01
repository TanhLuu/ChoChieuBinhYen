class_name MVPMap
extends Node2D

@export var world_size: Vector2 = Vector2(3600, 1800)
@export var map_seed: int = 20260301

var _player_spawn: Vector2 = Vector2(280, 900)
var _enemy_spawns: Array[Vector2] = []
var _biome_rects: Array[Rect2] = []
var _biome_names: Array[String] = []
var _props: Array[Dictionary] = []
var _road_points: PackedVector2Array = PackedVector2Array()
var _blockers: Array[Rect2] = []
var _collision_root: Node2D


func _ready() -> void:
	_generate_layout()
	_build_collision_geometry()
	queue_redraw()


func get_player_spawn() -> Vector2:
	return _player_spawn


func get_enemy_spawns() -> Array[Vector2]:
	return _enemy_spawns.duplicate()


func clamp_to_bounds(point: Vector2) -> Vector2:
	var margin := 70.0
	return Vector2(
		clampf(point.x, margin, world_size.x - margin),
		clampf(point.y, margin, world_size.y - margin)
	)


func _generate_layout() -> void:
	_biome_rects.clear()
	_biome_names.clear()
	_enemy_spawns.clear()
	_props.clear()
	_road_points.clear()
	_blockers.clear()

	var names := [
		"Quan tra da meo mo",
		"Canh dong vit dot bien",
		"Khu cho hon loan",
		"Nha van hoa lang",
		"Mieu tho (Final zone)"
	]
	var biome_width := world_size.x / float(names.size())
	for i in names.size():
		var rect := Rect2(i * biome_width, 0, biome_width, world_size.y)
		_biome_rects.append(rect)
		_biome_names.append(names[i])
		_road_points.append(Vector2(rect.position.x + rect.size.x * 0.5, world_size.y * 0.5 + sin(float(i) * 0.9) * 110.0))

	_player_spawn = Vector2(220, world_size.y * 0.5)

	var rng := RandomNumberGenerator.new()
	rng.seed = map_seed

	for i in range(1, names.size()):
		var r := _biome_rects[i]
		for _j in 2:
			_enemy_spawns.append(Vector2(
				r.position.x + rng.randf_range(90.0, r.size.x - 90.0),
				r.position.y + rng.randf_range(160.0, r.size.y - 160.0)
			))

	for rect in _biome_rects:
		for _k in 9:
			var t := rng.randi_range(0, 2)
			_props.append({
				"pos": Vector2(
					rect.position.x + rng.randf_range(80.0, rect.size.x - 80.0),
					rect.position.y + rng.randf_range(120.0, rect.size.y - 120.0)
				),
				"size": rng.randi_range(10, 22),
				"type": t,
				"blocker": t != 0 and rng.randf() < 0.45
			})


func _build_collision_geometry() -> void:
	if _collision_root == null:
		_collision_root = Node2D.new()
		_collision_root.name = "Collision"
		add_child(_collision_root)

	for child in _collision_root.get_children():
		child.queue_free()

	_blockers.clear()
	var wall := 48.0
	_add_blocker(Rect2(-wall, -wall, world_size.x + wall * 2.0, wall))
	_add_blocker(Rect2(-wall, world_size.y, world_size.x + wall * 2.0, wall))
	_add_blocker(Rect2(-wall, 0.0, wall, world_size.y))
	_add_blocker(Rect2(world_size.x, 0.0, wall, world_size.y))

	for prop in _props:
		if !bool(prop.get("blocker", false)):
			continue

		var pos: Vector2 = prop["pos"]
		if pos.distance_to(_player_spawn) < 130.0:
			continue
		if _is_near_main_road(pos, 88.0):
			continue

		var size: float = float(prop["size"])
		var t: int = int(prop["type"])
		var extents := Vector2(size * 1.1, size * 0.9)
		if t == 2:
			extents = Vector2(size * 1.25, size * 1.25)

		_add_blocker(Rect2(pos - extents, extents * 2.0))


func _add_blocker(rect: Rect2) -> void:
	_blockers.append(rect)

	var body := StaticBody2D.new()
	body.position = rect.position + rect.size * 0.5
	_collision_root.add_child(body)

	var collision := CollisionShape2D.new()
	var shape := RectangleShape2D.new()
	shape.size = rect.size
	collision.shape = shape
	body.add_child(collision)


func _is_near_main_road(point: Vector2, threshold: float) -> bool:
	if _road_points.size() < 2:
		return false

	for i in _road_points.size() - 1:
		var nearest := Geometry2D.get_closest_point_to_segment(point, _road_points[i], _road_points[i + 1])
		if point.distance_to(nearest) <= threshold:
			return true

	return false


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, world_size), Color(0.12, 0.12, 0.13), true)
	_draw_biomes()
	_draw_roads()
	_draw_props()
	_draw_spawns()


func _draw_biomes() -> void:
	var colors := [
		Color(0.22, 0.26, 0.24),
		Color(0.17, 0.24, 0.18),
		Color(0.28, 0.22, 0.17),
		Color(0.2, 0.2, 0.24),
		Color(0.24, 0.18, 0.23)
	]

	for i in _biome_rects.size():
		var rect := _biome_rects[i]
		draw_rect(rect, colors[i % colors.size()], true)
		draw_rect(rect, Color(0.08, 0.08, 0.09), false, 3.0)
		draw_string(
			ThemeDB.fallback_font,
			rect.position + Vector2(24, 44),
			_biome_names[i],
			HORIZONTAL_ALIGNMENT_LEFT,
			rect.size.x - 40.0,
			20,
			Color(0.92, 0.92, 0.92)
		)


func _draw_roads() -> void:
	for i in _road_points.size() - 1:
		draw_line(_road_points[i], _road_points[i + 1], Color(0.58, 0.52, 0.43), 30.0)
		draw_line(_road_points[i], _road_points[i + 1], Color(0.68, 0.62, 0.52), 16.0)


func _draw_props() -> void:
	for prop in _props:
		var p: Vector2 = prop["pos"]
		var size: float = float(prop["size"])
		var t: int = int(prop["type"])
		var blocker: bool = bool(prop.get("blocker", false))
		match t:
			0:
				draw_circle(p, size, Color(0.24, 0.45, 0.24))
			1:
				var crate_rect := Rect2(p - Vector2(size, size * 0.7), Vector2(size * 1.7, size * 1.4))
				draw_rect(crate_rect, Color(0.45, 0.34, 0.19), true)
				if blocker:
					draw_rect(crate_rect.grow(2.0), Color(0.78, 0.22, 0.18), false, 2.0)
			_:
				var fence_rect := Rect2(p - Vector2(size, size), Vector2(size * 2.0, size * 2.0))
				draw_rect(fence_rect, Color(0.35, 0.37, 0.4), false, 2.0)
				if blocker:
					draw_rect(fence_rect.grow(2.0), Color(0.78, 0.22, 0.18), false, 2.0)


func _draw_spawns() -> void:
	draw_circle(_player_spawn, 16.0, Color(0.25, 0.72, 1.0))
	draw_string(ThemeDB.fallback_font, _player_spawn + Vector2(18, -8), "Player Spawn", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.8, 0.95, 1.0))

	for e in _enemy_spawns:
		draw_circle(e, 11.0, Color(0.92, 0.33, 0.26))
