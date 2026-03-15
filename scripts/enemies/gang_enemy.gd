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
var _name_tag: Label
var _vfx_particles: CPUParticles2D
var profile_texture: Texture2D

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	hp = hp_max
	add_to_group("enemy")
	_ensure_name_tag()
	_ensure_skill_particles()
	_apply_profile_visuals()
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


func configure_profile(profile: Dictionary) -> void:
	enemy_name = String(profile.get("name", enemy_name))
	role_id = String(profile.get("role_id", role_id))
	skill_id = String(profile.get("skill", skill_id))
	profile_texture = null
	_idle_texture = null
	_walk_textures.clear()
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
	skill_color = profile.get("color", skill_color)
	if is_boss:
		if !is_in_group("boss_enemy"):
			add_to_group("boss_enemy")
	else:
		if is_in_group("boss_enemy"):
			remove_from_group("boss_enemy")
	if is_inside_tree():
		_apply_profile_visuals()
		_update_sprite_frame(0.0)
		if !(self is BossEnemy):
			if _last_moving:
				_start_walk_animation()
			else:
				_start_idle_animation()


func take_damage(amount: float) -> void:
	var incoming: float = amount
	if _guard_timer > 0.0:
		incoming *= 0.5
	hp = maxf(0.0, hp - incoming)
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
	var bs := Vector2.ONE * 0.98
	sprite.scale = bs
	sprite.position = Vector2(0.0, 0.0)
	sprite.rotation = 0.0
	_walk_tween = create_tween()
	_walk_tween.set_loops()
	match _get_motion_style():
		"blade":
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.82, bs.y * 1.22), 0.10)
			_walk_tween.parallel().tween_property(sprite, "position:y", -9.0, 0.10)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.12, 0.10)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.10, bs.y * 0.92), 0.09)
			_walk_tween.parallel().tween_property(sprite, "position:y", 2.0, 0.09)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.10, 0.09)
			_walk_tween.tween_property(sprite, "scale", bs, 0.08)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.08)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.08)
		"gunner":
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.92, bs.y * 1.10), 0.14)
			_walk_tween.parallel().tween_property(sprite, "position:y", -5.0, 0.14)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.05, 0.14)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.06, bs.y * 0.95), 0.12)
			_walk_tween.parallel().tween_property(sprite, "position:y", 2.0, 0.12)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.05, 0.12)
			_walk_tween.tween_property(sprite, "scale", bs, 0.08)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.08)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.08)
		"chemist":
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.90, bs.y * 1.14), 0.16)
			_walk_tween.parallel().tween_property(sprite, "position:y", -6.0, 0.16)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.08, 0.16)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.08, bs.y * 0.90), 0.13)
			_walk_tween.parallel().tween_property(sprite, "position:y", 3.0, 0.13)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.07, 0.13)
			_walk_tween.tween_property(sprite, "scale", bs, 0.10)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.10)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.10)
		"heavy":
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.86, bs.y * 1.18), 0.13)
			_walk_tween.parallel().tween_property(sprite, "position:y", -7.0, 0.13)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.04, 0.13)
			_walk_tween.tween_property(sprite, "scale", bs, 0.09)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.09)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.09)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.12, bs.y * 0.86), 0.11)
			_walk_tween.parallel().tween_property(sprite, "position:y", 4.0, 0.11)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.05, 0.11)
			_walk_tween.tween_property(sprite, "scale", bs, 0.09)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.09)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.09)
		_:
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.90, bs.y * 1.14), 0.12)
			_walk_tween.parallel().tween_property(sprite, "position:y", -6.0, 0.12)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.06, 0.12)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.08, bs.y * 0.92), 0.10)
			_walk_tween.parallel().tween_property(sprite, "position:y", 3.0, 0.10)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.05, 0.10)
			_walk_tween.tween_property(sprite, "scale", bs, 0.08)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.08)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.08)


func _stop_walk_animation() -> void:
	if _walk_tween != null:
		_walk_tween.kill()
		_walk_tween = null
	if sprite == null:
		return
	var rt := create_tween()
	rt.tween_property(sprite, "scale", Vector2.ONE * 0.98, 0.08)
	rt.parallel().tween_property(sprite, "position:y", 0.0, 0.08)
	rt.parallel().tween_property(sprite, "rotation", 0.0, 0.08)
	rt.finished.connect(func() -> void:
		if is_instance_valid(self) and !_last_moving and !(self is BossEnemy):
			_start_idle_animation()
	)


func _start_idle_animation() -> void:
	if sprite == null or (self is BossEnemy):
		return
	if _ambient_tween != null:
		_ambient_tween.kill()
		_ambient_tween = null
	var bs := Vector2.ONE * 0.98
	sprite.scale = bs
	sprite.position = Vector2.ZERO
	sprite.rotation = 0.0
	_ambient_tween = create_tween()
	_ambient_tween.set_loops()
	match _get_motion_style():
		"blade":
			_ambient_tween.tween_property(sprite, "rotation", 0.08, 0.42).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "position:y", -3.0, 0.42).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.02, bs.y * 0.99), 0.42).set_trans(Tween.TRANS_SINE)
			_ambient_tween.tween_property(sprite, "rotation", -0.07, 0.52).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "position:y", -1.0, 0.52).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", bs, 0.52).set_trans(Tween.TRANS_SINE)
		"gunner":
			_ambient_tween.tween_property(sprite, "position:y", -2.0, 0.58).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "rotation", 0.04, 0.58).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.01, bs.y * 1.02), 0.58).set_trans(Tween.TRANS_SINE)
			_ambient_tween.tween_property(sprite, "position:y", 0.0, 0.64).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "rotation", -0.03, 0.64).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", bs, 0.64).set_trans(Tween.TRANS_SINE)
		"chemist":
			_ambient_tween.tween_property(sprite, "position:y", -2.0, 0.44).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "rotation", 0.06, 0.44).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 0.99, bs.y * 1.03), 0.44).set_trans(Tween.TRANS_SINE)
			_ambient_tween.tween_property(sprite, "position:y", 1.0, 0.54).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "rotation", -0.06, 0.54).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", bs, 0.54).set_trans(Tween.TRANS_SINE)
		"heavy":
			_ambient_tween.tween_property(sprite, "position:y", -1.0, 0.75).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.02, bs.y * 0.98), 0.75).set_trans(Tween.TRANS_SINE)
			_ambient_tween.tween_property(sprite, "position:y", 0.0, 0.80).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", bs, 0.80).set_trans(Tween.TRANS_SINE)
		_:
			_ambient_tween.tween_property(sprite, "position:y", -2.0, 0.60).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "rotation", 0.03, 0.60).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.01, bs.y * 1.02), 0.60).set_trans(Tween.TRANS_SINE)
			_ambient_tween.tween_property(sprite, "position:y", 0.0, 0.66).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "rotation", -0.03, 0.66).set_trans(Tween.TRANS_SINE)
			_ambient_tween.parallel().tween_property(sprite, "scale", bs, 0.66).set_trans(Tween.TRANS_SINE)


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


func _update_sprite_frame(delta: float) -> void:
	if sprite == null:
		return
	if _idle_texture == null and profile_texture != null:
		_idle_texture = profile_texture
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
	var slash := Polygon2D.new()
	var pts := PackedVector2Array()
	var base_angle: float = to_target.angle()
	var arc_half: float = deg_to_rad(55.0 if !is_boss else 72.0)
	var r_in: float  = 12.0 if !is_boss else 22.0
	var r_out: float = 28.0 if !is_boss else 52.0
	var steps: int = 12
	for i in steps:
		var a := base_angle - arc_half + float(i) * (arc_half * 2.0 / float(steps - 1))
		pts.append(Vector2(cos(a), sin(a)) * r_in)
	for i in range(steps - 1, -1, -1):
		var a := base_angle - arc_half + float(i) * (arc_half * 2.0 / float(steps - 1))
		pts.append(Vector2(cos(a), sin(a)) * r_out)
	slash.polygon = pts
	slash.color = skill_color.lightened(0.45) if is_boss else Color(1.0, 0.88, 0.50, 0.90)
	slash.z_index = 5
	add_child(slash)
	var fx := create_tween()
	fx.parallel().tween_property(slash, "scale", Vector2(1.30, 1.30), 0.07)
	fx.parallel().tween_property(slash, "modulate:a", 0.0, 0.14)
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
