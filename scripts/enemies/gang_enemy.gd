class_name GangEnemy
extends CharacterBody2D

const ENEMY_TEX_VENDOR := preload("res://assets/art/hub/npc_vendor.svg")
const ENEMY_TEX_OLDMAN := preload("res://assets/art/hub/npc_oldman.svg")
const ENEMY_TEX_CUSTOMER := preload("res://assets/art/hub/npc_customer.svg")
const ENEMY_TEX_FEMALE_VENDOR := preload("res://assets/art/hub/npc_female_vendor.svg")
const ENEMY_TEX_FEMALE_TEA := preload("res://assets/art/hub/npc_female_tea.svg")
const ENEMY_TEX_FEMALE_CITIZEN := preload("res://assets/art/hub/npc_female_citizen.svg")

signal defeated(money_drop: int)

@export var hp_max: float = 73.0
@export var move_speed: float = 145.0
@export var contact_damage: float = 4.7
@export var money_drop: int = 18

var hp: float = 73.0
var target: DeskversePlayer
var _stun_until: float = 0.0
var _attack_cd: float = 0.0
var enemy_name: String = "Địch"
var role_id: String = "street_brawler"
var skill_id: String = "heavy_hit"
var is_boss: bool = false
var skill_color: Color = Color(0.95, 0.35, 0.3)
var _skill_cd: float = 0.0
var _frenzy_timer: float = 0.0
var _guard_timer: float = 0.0
var boss_damage_min: float = 4.0
var boss_damage_max: float = 8.0
var boss_keep_distance: float = 96.0
var boss_chase_distance: float = 220.0
var _skill_flash_tween: Tween
var _walk_tween: Tween
var _ambient_tween: Tween
var _last_moving: bool = false
var _walk_frame: int = 0
var _walk_timer: float = 0.0
var _idle_texture: Texture2D
var _walk_textures: Array[Texture2D] = []
var _attack_texture: Texture2D
var _attack_vfx_tint: Color = Color(1.0, 0.88, 0.50, 0.90)
var _attack_vfx_arc_deg: float = 55.0
var _attack_vfx_scale: float = 1.0
var _attack_pose_time: float = 0.18
var _attack_pose_until: float = 0.0
var _name_tag: Label
var _vfx_particles: CPUParticles2D
var _health_bar_bg: ColorRect
var _health_bar_fill: ColorRect
var _show_health_bar: bool = false
var _stall_target: Node2D
var _stall_world_ref: Node
var _stall_damage_mult: float = 1.0
var _stall_attack_range: float = 52.0
var profile_texture: Texture2D
var _attack_pose_tween: Tween

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	hp = hp_max
	add_to_group("enemy")
	_ensure_name_tag()
	_ensure_skill_particles()
	_ensure_health_bar()
	_apply_profile_visuals()
	_update_health_bar()
	if !(self is BossEnemy):
		_start_idle_animation()


func _physics_process(delta: float) -> void:
	if target == null:
		_update_sprite_frame(delta)
		return

	if Time.get_unix_time_from_system() < _stun_until:
		velocity = Vector2.ZERO
		move_and_slide()
		_update_sprite_frame(delta)
		return

	if _process_objective_mode(delta):
		return

	_frenzy_timer = maxf(0.0, _frenzy_timer - delta)
	_guard_timer = maxf(0.0, _guard_timer - delta)
	_skill_cd = maxf(0.0, _skill_cd - delta)

	var to_target := target.global_position - global_position
	var speed_mult: float = 1.35 if _frenzy_timer > 0.0 else 1.0
	var distance_to_target: float = to_target.length()
	if is_boss:
		# Charge phase: cứ mỗi 1.8 giây boss sẽ lao vào tấn công
		var charge_phase: bool = int(Time.get_ticks_msec() / 1800) % 3 == 0
		if charge_phase and distance_to_target > 55.0:
			# Lao thẳng vào người chơi với tốc độ cao
			velocity = to_target.normalized() * move_speed * speed_mult * 1.8
		elif distance_to_target < boss_keep_distance and distance_to_target > 1.0:
			# Lùi nhẹ nếu quá sát
			velocity = -to_target.normalized() * move_speed * 0.45
		elif distance_to_target > boss_chase_distance:
			# Đuổi theo ngay nếu player chạy xa
			velocity = to_target.normalized() * move_speed * speed_mult
		else:
			# Vừa xoay bên vừa tiến vào - không đứng yên
			var side_direction := Vector2(-to_target.y, to_target.x).normalized()
			var side_sign: float = 1.0 if int(Time.get_ticks_msec() / 320) % 2 == 0 else -1.0
			velocity = side_direction * move_speed * 0.65 * side_sign + to_target.normalized() * move_speed * 0.5
	else:
		# Lính thường: tiến đến tầm đánh
		if distance_to_target > 42.0:
			velocity = to_target.normalized() * move_speed * speed_mult
		else:
			velocity = Vector2.ZERO

	# Lực đẩy nhau giữa các địch để không xếp chồng
	var separation_force := Vector2.ZERO
	for other_node in get_tree().get_nodes_in_group("enemy"):
		if other_node == self:
			continue
		if not other_node is GangEnemy:
			continue
		var other := other_node as GangEnemy
		var diff: Vector2 = global_position - other.global_position
		var dist: float = diff.length()
		if dist > 0.1 and dist < 38.0:
			separation_force += diff.normalized() * (38.0 - dist) * 2.2
	velocity += separation_force

	move_and_slide()
	sprite.flip_h = velocity.x < 0.0
	_update_walk_animation()
	_update_sprite_frame(delta)

	_attack_cd = maxf(0.0, _attack_cd - delta)
	var attack_range: float = 48.0 if is_boss else 36.0
	var attack_cooldown: float = 0.45 if is_boss else 0.9
	if distance_to_target < attack_range and _attack_cd <= 0.0:
		_do_contact_attack()
		_attack_cd = attack_cooldown

	if _skill_cd <= 0.0:
		_try_cast_skill(to_target)


func set_target(value: DeskversePlayer) -> void:
	target = value


func set_stall_objective(objective_target: Node2D, world_ref: Node, damage_mult: float = 1.0, attack_range: float = 52.0) -> void:
	_stall_target = objective_target
	_stall_world_ref = world_ref
	_stall_damage_mult = clampf(damage_mult, 0.35, 4.0)
	_stall_attack_range = clampf(attack_range, 28.0, 160.0)


func clear_stall_objective() -> void:
	_stall_target = null
	_stall_world_ref = null


func configure_profile(profile: Dictionary) -> void:
	enemy_name = String(profile.get("name", enemy_name))
	role_id = String(profile.get("role_id", role_id))
	skill_id = String(profile.get("skill", skill_id))
	profile_texture = null
	_idle_texture = null
	_walk_textures.clear()
	_attack_texture = null
	_attack_vfx_tint = Color(1.0, 0.88, 0.50, 0.90)
	_attack_vfx_arc_deg = 55.0
	_attack_vfx_scale = 1.0
	_attack_pose_time = 0.18
	_attack_pose_until = 0.0
	_walk_frame = 0
	_walk_timer = 0.0
	var texture_path: String = String(profile.get("texture_path", ""))
	if !texture_path.is_empty() and ResourceLoader.exists(texture_path):
		var loaded_resource: Resource = load(texture_path)
		if loaded_resource is Texture2D:
			profile_texture = loaded_resource as Texture2D
		_load_motion_textures(texture_path)
	is_boss = bool(profile.get("is_boss", false))
	boss_damage_min = float(profile.get("boss_damage_min", boss_damage_min))
	boss_damage_max = maxf(boss_damage_min, float(profile.get("boss_damage_max", boss_damage_max)))
	boss_keep_distance = float(profile.get("boss_keep_distance", boss_keep_distance))
	boss_chase_distance = maxf(boss_keep_distance + 20.0, float(profile.get("boss_chase_distance", boss_chase_distance)))
	_attack_vfx_tint = profile.get("attack_vfx_tint", _attack_vfx_tint)
	_attack_vfx_arc_deg = clampf(float(profile.get("attack_vfx_arc_deg", _attack_vfx_arc_deg)), 28.0, 110.0)
	_attack_vfx_scale = clampf(float(profile.get("attack_vfx_scale", _attack_vfx_scale)), 0.75, 1.7)
	_attack_pose_time = clampf(float(profile.get("attack_pose_time", _attack_pose_time)), 0.10, 0.34)
	_show_health_bar = bool(profile.get("show_hp_bar", false))
	skill_color = profile.get("color", skill_color)
	if is_boss:
		if !is_in_group("boss_enemy"):
			add_to_group("boss_enemy")
	else:
		if is_in_group("boss_enemy"):
			remove_from_group("boss_enemy")
	if is_inside_tree():
		_apply_profile_visuals()
		_update_health_bar()
		_update_sprite_frame(0.0)
		if !(self is BossEnemy):
			if _last_moving:
				_start_walk_animation()
			else:
				_start_idle_animation()


func take_damage(amount: float) -> void:
	if hp <= 0.0:
		return
	var incoming: float = amount
	if _guard_timer > 0.0:
		incoming *= 0.5
	hp = maxf(0.0, hp - incoming)
	_update_health_bar()
	if hp <= 0.0:
		if is_boss:
			AudioManager.play_sfx("boss_death")
		else:
			AudioManager.play_sfx("enemy_death")
		defeated.emit(money_drop)
		queue_free()


func apply_stun(seconds: float) -> void:
	_stun_until = maxf(_stun_until, Time.get_unix_time_from_system() + seconds)


func _do_contact_attack() -> void:
	if target == null:
		return
	_play_attack_pose()
	if is_boss:
		AudioManager.play_sfx("boss_hit")
	else:
		AudioManager.play_sfx("enemy_hit")
	var damage: float
	if is_boss:
		damage = randf_range(boss_damage_min, boss_damage_max)
		if skill_id == "poison":
			damage *= 1.1
	else:
		damage = randf_range(contact_damage * 0.75, contact_damage)
		if skill_id == "poison":
			damage *= 1.1
	_apply_damage_to_player(damage)
	_play_attack_vfx()


func _play_attack_pose() -> void:
	if sprite == null:
		return
	if _attack_texture == null:
		return
	if _attack_pose_tween != null:
		_attack_pose_tween.kill()
	_attack_pose_until = Time.get_unix_time_from_system() + _attack_pose_time
	var swing_sign: float = -1.0 if sprite.flip_h else 1.0
	var base_scale: Vector2 = Vector2.ONE * (0.98 if !is_boss else 1.32)
	sprite.texture = _attack_texture
	_attack_pose_tween = create_tween()
	_attack_pose_tween.tween_property(sprite, "rotation", 0.16 * swing_sign, _attack_pose_time * 0.38)
	_attack_pose_tween.parallel().tween_property(sprite, "scale", Vector2(base_scale.x * 1.04, base_scale.y * 0.98), _attack_pose_time * 0.38)
	_attack_pose_tween.tween_property(sprite, "rotation", -0.07 * swing_sign, _attack_pose_time * 0.26)
	_attack_pose_tween.parallel().tween_property(sprite, "scale", Vector2(base_scale.x * 0.99, base_scale.y * 1.02), _attack_pose_time * 0.26)
	_attack_pose_tween.tween_property(sprite, "rotation", 0.0, _attack_pose_time * 0.36)
	_attack_pose_tween.parallel().tween_property(sprite, "scale", base_scale, _attack_pose_time * 0.36)
	_attack_pose_tween.tween_interval(_attack_pose_time)
	_attack_pose_tween.tween_callback(func() -> void:
		if sprite == null:
			return
		_attack_pose_until = 0.0
		if velocity.length_squared() > 300.0 and !_walk_textures.is_empty():
			sprite.texture = _walk_textures[_walk_frame % _walk_textures.size()]
		elif _idle_texture != null:
			sprite.texture = _idle_texture
	)


func _try_cast_skill(to_target: Vector2) -> void:
	if target == null:
		return
	var dist: float = to_target.length()
	match skill_id:
		"dash":
			if dist >= 90.0 and dist <= 260.0:
				global_position += to_target.normalized() * 80.0
				if global_position.distance_to(target.global_position) < 42.0:
					_apply_damage_to_player(contact_damage * 1.35)
				_skill_cd = 2.2
				_play_skill_flash(1.12)
		"guard":
			_guard_timer = 2.6
			_skill_cd = 3.8
			_play_skill_flash(1.08)
		"heavy_hit":
			if dist < 64.0:
				_apply_damage_to_player(contact_damage * 1.7)
				_skill_cd = 2.4
				_play_skill_flash(1.16)
		"burst":
			if dist < 320.0:
				_apply_damage_to_player(contact_damage * 0.8)
				_apply_damage_to_player(contact_damage * 0.8)
				_skill_cd = 2.8
				_play_skill_flash(1.06)
		"blink":
			if dist >= 120.0 and dist <= 340.0:
				global_position = target.global_position + Vector2(randf_range(-42.0, 42.0), randf_range(-42.0, 42.0))
				_skill_cd = 3.1
				_play_skill_flash(1.1)
		"stomp":
			if dist < 120.0:
				_apply_damage_to_player(contact_damage * 1.05, true)
				_skill_cd = 3.0
				_play_skill_flash(1.14)
		"poison":
			if dist < 220.0:
				_apply_damage_to_player(contact_damage * 0.5)
				_apply_damage_to_player(contact_damage * 0.5)
				_apply_damage_to_player(contact_damage * 0.5)
				_skill_cd = 3.4
				_play_skill_flash(1.08)
		"frenzy":
			_frenzy_timer = 3.8
			_skill_cd = 4.6
			_play_skill_flash(1.2)
		"overlord":
			if dist < 210.0:
				_apply_damage_to_player(contact_damage * 1.25, true)
			_frenzy_timer = 2.8
			_guard_timer = 2.8
			_skill_cd = 4.8
			_play_skill_flash(1.28)
		"warlord":
			if dist < 180.0:
				_apply_damage_to_player(contact_damage * 2.0)
			_skill_cd = 4.2
			_play_skill_flash(1.22)
		"shadow":
			if dist <= 360.0:
				global_position = target.global_position + Vector2(randf_range(-26.0, 26.0), randf_range(-26.0, 26.0))
				_apply_damage_to_player(contact_damage * 1.1, true)
				_skill_cd = 4.0
				_play_skill_flash(1.24)
		_:
			_skill_cd = 3.0


func _apply_damage_to_player(amount: float, true_damage: bool = false) -> void:
	if target == null:
		return
	var final_damage: float = amount
	if is_boss:
		final_damage = clampf(final_damage, boss_damage_min, boss_damage_max)
	if true_damage:
		target.take_true_damage(final_damage)
	else:
		target.take_damage(final_damage)


func _process_objective_mode(delta: float) -> bool:
	var objective: Node2D = _resolve_objective_target()
	if objective == null:
		return false

	var to_target: Vector2 = objective.global_position - global_position
	var dist: float = to_target.length()
	if dist > _stall_attack_range:
		velocity = to_target.normalized() * move_speed * (1.06 if !is_boss else 0.92)
	else:
		velocity = Vector2.ZERO

	# Keep enemy spacing while they focus stalls.
	var separation_force := Vector2.ZERO
	for other_node in get_tree().get_nodes_in_group("enemy"):
		if other_node == self or !(other_node is GangEnemy):
			continue
		var other := other_node as GangEnemy
		var diff: Vector2 = global_position - other.global_position
		var spacing: float = diff.length()
		if spacing > 0.1 and spacing < 34.0:
			separation_force += diff.normalized() * (34.0 - spacing) * 1.9
	velocity += separation_force

	move_and_slide()
	sprite.flip_h = velocity.x < 0.0
	_update_walk_animation()
	_update_sprite_frame(delta)

	_attack_cd = maxf(0.0, _attack_cd - delta)
	if dist <= _stall_attack_range and _attack_cd <= 0.0:
		_do_objective_attack()
		_attack_cd = 0.52 if !is_boss else 0.42
	return true


func _resolve_objective_target() -> Node2D:
	if _stall_target != null and is_instance_valid(_stall_target):
		return _stall_target
	if _stall_world_ref == null or !is_instance_valid(_stall_world_ref):
		return null
	if !_stall_world_ref.has_method("get_nearest_alive_stall_target"):
		return null
	var resolved: Variant = _stall_world_ref.call("get_nearest_alive_stall_target", global_position)
	if resolved is Node2D:
		_stall_target = resolved as Node2D
		return _stall_target
	return null


func _do_objective_attack() -> void:
	var objective: Node2D = _resolve_objective_target()
	if objective == null:
		return
	if _stall_world_ref == null or !is_instance_valid(_stall_world_ref):
		return
	if !_stall_world_ref.has_method("damage_stall_target"):
		return

	_play_attack_pose()
	_play_attack_vfx()
	var base_damage: float = contact_damage * (1.2 if is_boss else 0.95)
	var damage_value: float = maxf(1.0, base_damage * _stall_damage_mult)
	_stall_world_ref.call("damage_stall_target", objective, damage_value)


func _update_walk_animation() -> void:
	var moving: bool = velocity.length_squared() > 300.0
	if moving == _last_moving:
		return
	_last_moving = moving
	if moving:
		_start_walk_animation()
	else:
		_stop_walk_animation()


func _start_walk_animation() -> void:
	if sprite == null:
		return
	if _ambient_tween != null:
		_ambient_tween.kill()
		_ambient_tween = null
	if _walk_tween != null:
		_walk_tween.kill()
		_walk_tween = null
	sprite.scale = Vector2.ONE * 0.98
	sprite.position = Vector2.ZERO
	sprite.rotation = 0.0


func _stop_walk_animation() -> void:
	if _walk_tween != null:
		_walk_tween.kill()
		_walk_tween = null
	if sprite == null:
		return
	sprite.scale = Vector2.ONE * 0.98
	sprite.position = Vector2.ZERO
	sprite.rotation = 0.0


func _start_idle_animation() -> void:
	if sprite == null or (self is BossEnemy):
		return
	if _ambient_tween != null:
		_ambient_tween.kill()
		_ambient_tween = null
	if _walk_tween != null:
		_walk_tween.kill()
		_walk_tween = null
	sprite.scale = Vector2.ONE * 0.98
	sprite.position = Vector2.ZERO
	sprite.rotation = 0.0


func _apply_profile_visuals() -> void:
	if sprite != null:
		var tex: Texture2D = _resolve_role_texture()
		if tex != null:
			sprite.texture = tex
		sprite.modulate = Color.WHITE if profile_texture != null else skill_color
		sprite.scale = Vector2.ONE * (0.98 if !is_boss else 1.32)
	if _name_tag != null:
		_name_tag.text = enemy_name if !is_boss else "👑 %s" % enemy_name
		_name_tag.add_theme_color_override("font_color", skill_color.lightened(0.2))
	if _vfx_particles != null:
		_vfx_particles.color = skill_color.lightened(0.15)
		_vfx_particles.amount = 10 if !is_boss else 16
	_update_health_bar_style()


func _update_sprite_frame(delta: float) -> void:
	if sprite == null:
		return
	if _idle_texture == null and profile_texture != null:
		_idle_texture = profile_texture
	if _attack_texture != null and Time.get_unix_time_from_system() < _attack_pose_until:
		sprite.texture = _attack_texture
		return
	if _walk_textures.is_empty():
		if _idle_texture != null:
			sprite.texture = _idle_texture
		return
	var moving: bool = velocity.length_squared() > 300.0
	if moving:
		_walk_timer -= delta
		if _walk_timer <= 0.0:
			_walk_frame = (_walk_frame + 1) % _walk_textures.size()
			_walk_timer = 0.13
		sprite.texture = _walk_textures[_walk_frame]
	else:
		_walk_frame = 0
		_walk_timer = 0.0
		if _idle_texture != null:
			sprite.texture = _idle_texture


func _load_motion_textures(texture_path: String) -> void:
	if texture_path.is_empty():
		return
	var dot_idx: int = texture_path.rfind(".")
	if dot_idx == -1:
		return
	var stem: String = texture_path.substr(0, dot_idx)
	var ext: String = texture_path.substr(dot_idx)
	var base_stem: String = stem
	if stem.ends_with("_idle"):
		base_stem = stem.left(stem.length() - 5)
	var walk_paths := [
		"%s_walk1%s" % [base_stem, ext],
		"%s_walk2%s" % [base_stem, ext]
	]
	for walk_path in walk_paths:
		if !ResourceLoader.exists(walk_path):
			continue
		var walk_res: Resource = load(walk_path)
		if walk_res is Texture2D:
			_walk_textures.append(walk_res as Texture2D)
	var attack_path: String = "%s_attack%s" % [base_stem, ext]
	if ResourceLoader.exists(attack_path):
		var attack_res: Resource = load(attack_path)
		if attack_res is Texture2D:
			_attack_texture = attack_res as Texture2D


func _get_motion_style() -> String:
	if role_id.find("assassin") != -1 or role_id.find("shadow") != -1 or role_id.find("blade") != -1 or role_id.find("katana") != -1 or role_id.find("ronin") != -1:
		return "blade"
	if role_id.find("gunner") != -1 or role_id.find("sniper") != -1 or role_id.find("shooter") != -1:
		return "gunner"
	if role_id.find("chemist") != -1 or role_id.find("venom") != -1 or role_id.find("toxic") != -1:
		return "chemist"
	if role_id.find("brute") != -1 or role_id.find("enforcer") != -1 or role_id.find("brawler") != -1 or role_id.find("stomp") != -1:
		return "heavy"
	return "street"


func _play_attack_vfx() -> void:
	if target == null or !is_inside_tree():
		return
	var to_target := (target.global_position - global_position).normalized()
	var dir: Vector2 = to_target if to_target.length_squared() > 0.001 else Vector2.RIGHT
	var normal: Vector2 = Vector2(-dir.y, dir.x)
	var slash := Line2D.new()
	var length: float = (36.0 if !is_boss else 56.0) * _attack_vfx_scale
	var half_width: float = (8.0 if !is_boss else 11.0) * _attack_vfx_scale
	var p0: Vector2 = dir * 10.0 - normal * half_width
	var p1: Vector2 = dir * (length * 0.58)
	var p2: Vector2 = dir * length + normal * half_width
	slash.points = PackedVector2Array([p0, p1, p2])
	slash.width = 6.0 if !is_boss else 8.0
	slash.default_color = _attack_vfx_tint if !is_boss else skill_color.lightened(0.4)
	slash.begin_cap_mode = Line2D.LINE_CAP_ROUND
	slash.end_cap_mode = Line2D.LINE_CAP_ROUND
	slash.joint_mode = Line2D.LINE_JOINT_ROUND
	slash.z_index = 5
	add_child(slash)
	var fx := create_tween()
	fx.parallel().tween_property(slash, "width", 2.0, 0.08)
	fx.parallel().tween_property(slash, "modulate:a", 0.0, 0.12)
	fx.tween_callback(slash.queue_free)


func _play_skill_flash(scale_mul: float) -> void:
	if sprite == null:
		return
	if is_boss:
		AudioManager.play_sfx("boss_skill")
	if _vfx_particles != null:
		_vfx_particles.emitting = false
		_vfx_particles.emitting = true
	if _skill_flash_tween != null:
		_skill_flash_tween.kill()
	var base_scale: Vector2 = Vector2.ONE * (0.98 if !is_boss else 1.32)
	sprite.scale = base_scale
	_skill_flash_tween = create_tween()
	_skill_flash_tween.tween_property(sprite, "scale", base_scale * scale_mul, 0.08)
	_skill_flash_tween.tween_property(sprite, "scale", base_scale, 0.12)


func _ensure_name_tag() -> void:
	if _name_tag != null:
		return
	_name_tag = Label.new()
	_name_tag.position = Vector2(-52, -42)
	_name_tag.size = Vector2(104, 20)
	_name_tag.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_name_tag.add_theme_font_size_override("font_size", 11)
	_name_tag.modulate = Color(0.95, 0.95, 1.0, 0.95)
	add_child(_name_tag)


func _ensure_skill_particles() -> void:
	if _vfx_particles != null:
		return
	_vfx_particles = CPUParticles2D.new()
	_vfx_particles.position = Vector2(0.0, -6.0)
	_vfx_particles.one_shot = true
	_vfx_particles.emitting = false
	_vfx_particles.amount = 10
	_vfx_particles.lifetime = 0.28
	_vfx_particles.initial_velocity_min = 20.0
	_vfx_particles.initial_velocity_max = 52.0
	_vfx_particles.gravity = Vector2(0.0, 60.0)
	_vfx_particles.scale_amount_min = 1.0
	_vfx_particles.scale_amount_max = 1.6
	_vfx_particles.spread = 180.0
	add_child(_vfx_particles)


func _ensure_health_bar() -> void:
	if _health_bar_bg != null and _health_bar_fill != null:
		return
	_health_bar_bg = ColorRect.new()
	_health_bar_bg.size = Vector2(70.0, 7.0)
	_health_bar_bg.position = Vector2(-35.0, -58.0)
	_health_bar_bg.color = Color(0.06, 0.08, 0.12, 0.82)
	_health_bar_bg.z_index = 7
	add_child(_health_bar_bg)

	_health_bar_fill = ColorRect.new()
	_health_bar_fill.position = Vector2(1.0, 1.0)
	_health_bar_fill.size = Vector2(68.0, 5.0)
	_health_bar_fill.color = Color(0.35, 0.9, 0.45, 0.95)
	_health_bar_bg.add_child(_health_bar_fill)


func _update_health_bar_style() -> void:
	if _health_bar_bg == null or _health_bar_fill == null:
		return
	var width: float = 84.0 if is_boss else 70.0
	var height: float = 8.0 if is_boss else 7.0
	var y_offset: float = -74.0 if is_boss else -58.0
	_health_bar_bg.size = Vector2(width, height)
	_health_bar_bg.position = Vector2(-width * 0.5, y_offset)
	var inner_w: float = maxf(2.0, width - 2.0)
	var inner_h: float = maxf(2.0, height - 2.0)
	_health_bar_fill.position = Vector2(1.0, 1.0)
	_health_bar_fill.size = Vector2(inner_w, inner_h)
	if is_boss:
		_health_bar_fill.color = Color(0.95, 0.28, 0.24, 0.96)
	else:
		_health_bar_fill.color = Color(0.35, 0.9, 0.45, 0.95)


func _update_health_bar() -> void:
	if _health_bar_bg == null or _health_bar_fill == null:
		return
	if !_show_health_bar:
		_health_bar_bg.visible = false
		return
	_health_bar_bg.visible = hp > 0.0
	var ratio: float = clampf(hp / maxf(1.0, hp_max), 0.0, 1.0)
	var full_w: float = maxf(2.0, _health_bar_bg.size.x - 2.0)
	_health_bar_fill.size.x = maxf(2.0, full_w * ratio)


func _resolve_role_texture() -> Texture2D:
	if profile_texture != null:
		return profile_texture
	if role_id.find("boss_") != -1:
		return ENEMY_TEX_VENDOR
	if role_id.find("assassin") != -1 or role_id.find("shadow") != -1 or role_id.find("silent") != -1:
		return ENEMY_TEX_FEMALE_VENDOR
	if role_id.find("gunner") != -1 or role_id.find("sniper") != -1 or role_id.find("shooter") != -1:
		return ENEMY_TEX_CUSTOMER
	if role_id.find("guard") != -1 or role_id.find("captain") != -1:
		return ENEMY_TEX_VENDOR
	if role_id.find("chemist") != -1 or role_id.find("venom") != -1 or role_id.find("toxic") != -1:
		return ENEMY_TEX_FEMALE_TEA
	if role_id.find("blade") != -1 or role_id.find("katana") != -1 or role_id.find("ronin") != -1:
		return ENEMY_TEX_OLDMAN
	if role_id.find("brute") != -1 or role_id.find("enforcer") != -1 or role_id.find("brawler") != -1:
		return ENEMY_TEX_OLDMAN
	if role_id.find("vendor") != -1 or role_id.find("market") != -1:
		return ENEMY_TEX_FEMALE_CITIZEN
	return ENEMY_TEX_CUSTOMER
