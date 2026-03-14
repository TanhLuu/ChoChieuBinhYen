class_name HubNpc
extends Node2D

@export var wander_radius: float = 18.0
@export var wander_speed: float = 0.75

var _home: Vector2
var _phase: float = 0.0
var _blocked_areas: Array[Rect2] = []
var _is_seated: bool = false
var _forced_seated: bool = false
var _auto_seat_active: bool = false
var _seat_offset: Vector2 = Vector2(0, 10)
var _seat_points: Array[Vector2] = []
var _auto_seat_cooldown: float = 0.0
var _auto_seat_time: float = 0.0
var _active_seat_point: Vector2 = Vector2.ZERO
var _sprite_base_position: Vector2 = Vector2.ZERO
var _sprite_base_scale: Vector2 = Vector2.ONE
var _anim_frames: Array[Texture2D] = []
var _anim_frame_count: int = 0
var _anim_fps: float = 6.0
var _anim_time: float = 0.0

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	_home = global_position
	_phase = randf() * TAU
	_sprite_base_position = sprite.position
	_sprite_base_scale = sprite.scale
	_auto_seat_cooldown = randf_range(5.0, 11.0)


func _process(delta: float) -> void:
	if _forced_seated:
		global_position = _home
		sprite.position = _sprite_base_position + _seat_offset
		sprite.flip_h = false
		_update_sprite_animation(delta, false)
		return

	if _auto_seat_active:
		if !_is_seated:
			global_position = global_position.move_toward(_active_seat_point, delta * 68.0)
			sprite.position = _sprite_base_position
			var reaching: bool = global_position.distance_to(_active_seat_point) <= 2.0
			sprite.flip_h = (_active_seat_point.x - global_position.x) < 0.0
			_update_sprite_animation(delta, !reaching)
			if reaching:
				_is_seated = true
				sprite.position = _sprite_base_position + _seat_offset
			return

		sprite.position = _sprite_base_position + _seat_offset
		_update_sprite_animation(delta, false)
		_auto_seat_time -= delta
		if _auto_seat_time <= 0.0:
			_auto_seat_active = false
			_is_seated = false
			_home = global_position
			sprite.position = _sprite_base_position
			_auto_seat_cooldown = randf_range(7.0, 15.0)
		return

	_auto_seat_cooldown -= delta
	if !_seat_points.is_empty() and _auto_seat_cooldown <= 0.0 and randf() < delta * 0.22:
		_auto_seat_active = true
		_auto_seat_time = randf_range(3.2, 6.0)
		_active_seat_point = _seat_points[randi() % _seat_points.size()]
		_is_seated = false

	_phase += delta * wander_speed
	var offset := Vector2(cos(_phase) * wander_radius, sin(_phase * 1.3) * wander_radius * 0.5)
	var desired_position: Vector2 = _home + offset
	global_position = _resolve_blocked_position(desired_position)
	sprite.position = _sprite_base_position
	sprite.flip_h = offset.x < 0.0
	_update_sprite_animation(delta, true)


func set_blocked_areas(areas: Array[Rect2]) -> void:
	_blocked_areas = areas.duplicate()


func _resolve_blocked_position(position: Vector2) -> Vector2:
	for area in _blocked_areas:
		if area.has_point(position):
			# Keep current location when next point is blocked to avoid visible teleport snaps.
			return global_position
	return position


func set_seated(enabled: bool, seat_offset: Vector2 = Vector2(0, 10)) -> void:
	_forced_seated = enabled
	_is_seated = enabled
	_seat_offset = seat_offset if enabled else Vector2(0, 14)
	_auto_seat_active = false
	if _is_seated:
		wander_radius = 0.0
		wander_speed = 0.0
		global_position = _home
		sprite.position = _sprite_base_position + _seat_offset
		sprite.flip_h = false
	else:
		sprite.position = _sprite_base_position
		_auto_seat_cooldown = randf_range(4.0, 9.0)


func set_seat_points(points: Array[Vector2]) -> void:
	_seat_points.clear()
	for point in points:
		_seat_points.append(point)


func set_static_texture(texture: Texture2D) -> void:
	_anim_frames.clear()
	_anim_frame_count = 0
	_anim_time = 0.0
	sprite.scale = _sprite_base_scale
	sprite.texture = texture


func set_animation_sheet(sheet_texture: Texture2D, frame_count: int = 4, fps: float = 6.0) -> void:
	if sheet_texture == null:
		return

	var safe_frames: int = maxi(1, frame_count)
	var frame_width: int = int(round(float(sheet_texture.get_width()) / float(safe_frames)))
	if frame_width <= 0:
		set_static_texture(sheet_texture)
		return

	_anim_frames.clear()
	for i in safe_frames:
		var atlas := AtlasTexture.new()
		atlas.atlas = sheet_texture
		atlas.region = Rect2(i * frame_width, 0, frame_width, sheet_texture.get_height())
		_anim_frames.append(atlas)

	_anim_frame_count = _anim_frames.size()
	_anim_fps = maxf(1.0, fps)
	_anim_time = randf() * float(maxi(1, _anim_frame_count))

	if _anim_frame_count > 0:
		sprite.texture = _anim_frames[0]

	# Keep animated NPCs slightly smaller than player for cleaner park composition.
	var npc_visual_scale: float = 1.0 / maxf(_sprite_base_scale.x, 0.01)
	sprite.scale = _sprite_base_scale * npc_visual_scale


func _update_sprite_animation(delta: float, moving: bool) -> void:
	if _anim_frame_count <= 1:
		return

	var speed_mul: float = 1.0 if moving else 0.45
	_anim_time += delta * _anim_fps * speed_mul

	var frame_index: int
	if moving:
		frame_index = int(floor(_anim_time)) % _anim_frame_count
	else:
		frame_index = int(floor(_anim_time)) % mini(2, _anim_frame_count)

	sprite.texture = _anim_frames[frame_index]
