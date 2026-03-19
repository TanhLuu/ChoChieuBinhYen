class_name BossEnemy
extends GangEnemy

const BOSS_TEX_OVERLORD := preload("res://assets/art/hub/npc_vendor.svg")
const BOSS_TEX_WARLORD := preload("res://assets/art/hub/npc_oldman.svg")
const BOSS_TEX_SHADOW := preload("res://assets/art/hub/npc_female_vendor.svg")

var _idle_tween: Tween
var _is_ranged: bool = false
var _anim_style: String = ""
var _player_style: bool = false
var _player_melee_only: bool = false
var _player_combo_step: int = 0
var _player_combo_reset_at: float = 0.0
var _player_dash_cd: float = 0.0
var _player_throw_cd: float = 0.0
var _player_throw_color: Color = Color(0.93, 0.93, 0.96, 0.95)
var _player_prefer_min_dist: float = 72.0
var _player_prefer_max_dist: float = 140.0
var _player_throw_min_dist: float = 150.0
var _player_throw_max_dist: float = 340.0
var _player_throw_interval: float = 2.2
var _player_throw_count: int = 1
var _player_throw_spread_deg: float = 0.0
var _player_dash_chance: float = 0.03
var _player_dash_interval: float = 1.5
var _player_dash_distance: float = 72.0
var _player_dash_min_dist: float = 96.0
var _player_dash_max_dist: float = 240.0


func _get_boss_base_modulate() -> Color:
	return Color.WHITE if profile_texture != null else Color(1.2, 0.92, 1.35, 1.0)


func _ready() -> void:
	super._ready()
	_apply_boss_visual_profile()
	_start_idle_boss_animation()


func configure_profile(profile: Dictionary) -> void:
	super.configure_profile(profile)
	_is_ranged = bool(profile.get("is_ranged", false))
	_anim_style = String(profile.get("anim_style", ""))
	_player_style = bool(profile.get("player_style", role_id == "boss_overlord"))
	_player_melee_only = bool(profile.get("player_melee_only", false))
	_player_combo_step = 0
	_player_combo_reset_at = 0.0
	_player_dash_cd = 0.0
	_player_throw_cd = 0.0
	_player_throw_color = profile.get("player_throw_color", Color(0.93, 0.93, 0.96, 0.95))
	_player_prefer_min_dist = float(profile.get("player_prefer_min_dist", 72.0))
	_player_prefer_max_dist = float(profile.get("player_prefer_max_dist", 140.0))
	_player_throw_min_dist = float(profile.get("player_throw_min_dist", 150.0))
	_player_throw_max_dist = float(profile.get("player_throw_max_dist", 340.0))
	_player_throw_interval = float(profile.get("player_throw_interval", 2.2))
	_player_throw_count = int(profile.get("player_throw_count", 1))
	_player_throw_spread_deg = float(profile.get("player_throw_spread_deg", 0.0))
	_player_dash_chance = float(profile.get("player_dash_chance", 0.03))
	_player_dash_interval = float(profile.get("player_dash_interval", 1.5))
	_player_dash_distance = float(profile.get("player_dash_distance", 72.0))
	_player_dash_min_dist = float(profile.get("player_dash_min_dist", 96.0))
	_player_dash_max_dist = float(profile.get("player_dash_max_dist", 240.0))
	if _player_prefer_max_dist < _player_prefer_min_dist:
		var swap_pref: float = _player_prefer_min_dist
		_player_prefer_min_dist = _player_prefer_max_dist
		_player_prefer_max_dist = swap_pref
	if _player_throw_max_dist < _player_throw_min_dist:
		var swap_throw: float = _player_throw_min_dist
		_player_throw_min_dist = _player_throw_max_dist
		_player_throw_max_dist = swap_throw
	_player_throw_interval = maxf(0.35, _player_throw_interval)
	_player_throw_count = clampi(_player_throw_count, 1, 5)
	_player_throw_spread_deg = clampf(_player_throw_spread_deg, 0.0, 40.0)
	_player_dash_chance = clampf(_player_dash_chance, 0.0, 0.5)
	_player_dash_interval = maxf(0.25, _player_dash_interval)
	_player_dash_distance = clampf(_player_dash_distance, 24.0, 180.0)
	if _player_dash_max_dist < _player_dash_min_dist:
		var swap_dash: float = _player_dash_min_dist
		_player_dash_min_dist = _player_dash_max_dist
		_player_dash_max_dist = swap_dash
	if is_inside_tree():
		_apply_boss_visual_profile()
		_start_idle_boss_animation()


func _physics_process(delta: float) -> void:
	if _process_objective_mode(delta):
		return
	if _player_style:
		_physics_player_style(delta)
		return
	if _is_ranged:
		_physics_ranged(delta)
	else:
		super._physics_process(delta)


func _physics_player_style(delta: float) -> void:
	if target == null:
		_update_sprite_frame(delta)
		return

	if Time.get_unix_time_from_system() < _stun_until:
		velocity = Vector2.ZERO
		move_and_slide()
		_update_sprite_frame(delta)
		return

	_attack_cd = maxf(0.0, _attack_cd - delta)
	_skill_cd = maxf(0.0, _skill_cd - delta)
	_player_dash_cd = maxf(0.0, _player_dash_cd - delta)
	_player_throw_cd = maxf(0.0, _player_throw_cd - delta)

	if _player_combo_step > 0 and Time.get_unix_time_from_system() >= _player_combo_reset_at:
		_player_combo_step = 0

	var to_target: Vector2 = target.global_position - global_position
	var dist: float = to_target.length()
	var dir: Vector2 = to_target.normalized() if dist > 0.001 else Vector2.RIGHT
	if _is_ranged and !_player_melee_only:
		if dist < _player_prefer_min_dist:
			velocity = -dir * move_speed * 0.98
		elif dist > _player_prefer_max_dist:
			velocity = dir * move_speed * 0.92
		else:
			var ranged_side: Vector2 = Vector2(-dir.y, dir.x).normalized()
			var ranged_sign: float = 1.0 if int(Time.get_ticks_msec() / 360) % 2 == 0 else -1.0
			velocity = ranged_side * move_speed * 0.58 * ranged_sign
	elif dist > 72.0:
		velocity = dir * move_speed * 1.16
	elif dist > 44.0:
		velocity = dir * move_speed * 0.52
	else:
		var side: Vector2 = Vector2(-dir.y, dir.x).normalized()
		var side_sign: float = 1.0 if int(Time.get_ticks_msec() / 360) % 2 == 0 else -1.0
		velocity = side * move_speed * 0.42 * side_sign

	var sep := Vector2.ZERO
	for n in get_tree().get_nodes_in_group("enemy"):
		if n == self or not n is GangEnemy:
			continue
		var diff: Vector2 = global_position - (n as GangEnemy).global_position
		var d: float = diff.length()
		if d > 0.1 and d < 38.0:
			sep += diff.normalized() * (38.0 - d) * 2.2
	velocity += sep

	move_and_slide()
	sprite.flip_h = velocity.x < 0.0
	_update_walk_animation()
	_update_sprite_frame(delta)

	if dist >= _player_dash_min_dist and dist <= _player_dash_max_dist and _player_dash_cd <= 0.0 and _attack_cd <= 0.0:
		if randf() < _player_dash_chance:
			global_position += dir * _player_dash_distance
			_player_dash_cd = _player_dash_interval
			_play_player_dash_vfx(dir)

	if dist < 68.0 and _attack_cd <= 0.0:
		_do_player_combo_attack()
		_attack_cd = 0.16 + float(_player_combo_step) * 0.03
	elif !_player_melee_only and dist >= _player_throw_min_dist and dist <= _player_throw_max_dist and _player_throw_cd <= 0.0:
		_do_player_spear_throw(dir, dist)
		_player_throw_cd = _player_throw_interval


func _physics_ranged(delta: float) -> void:
	if target == null:
		return
	if Time.get_unix_time_from_system() < _stun_until:
		velocity = Vector2.ZERO
		move_and_slide()
		return
	_frenzy_timer = maxf(0.0, _frenzy_timer - delta)
	_guard_timer  = maxf(0.0, _guard_timer  - delta)
	_skill_cd     = maxf(0.0, _skill_cd     - delta)
	var to_target: Vector2 = target.global_position - global_position
	var dist: float = to_target.length()
	var pref_min: float = 195.0
	var pref_max: float = 320.0
	if dist < pref_min:
		velocity = -to_target.normalized() * move_speed * 0.90
	elif dist > pref_max:
		velocity = to_target.normalized() * move_speed * 0.68
	else:
		var side: Vector2 = Vector2(-to_target.y, to_target.x).normalized()
		var sign_: float = 1.0 if int(Time.get_ticks_msec() / 480) % 2 == 0 else -1.0
		velocity = side * move_speed * 0.56 * sign_
	var sep := Vector2.ZERO
	for n in get_tree().get_nodes_in_group("enemy"):
		if n == self or not n is GangEnemy:
			continue
		var diff: Vector2 = global_position - (n as GangEnemy).global_position
		var d: float = diff.length()
		if d > 0.1 and d < 38.0:
			sep += diff.normalized() * (38.0 - d) * 2.2
	velocity += sep
	move_and_slide()
	sprite.flip_h = velocity.x < 0.0
	_update_walk_animation()
	_update_sprite_frame(delta)
	_attack_cd = maxf(0.0, _attack_cd - delta)
	if dist < 350.0 and _attack_cd <= 0.0:
		_do_ranged_attack()
		_attack_cd = 1.40
	if _skill_cd <= 0.0:
		_try_cast_skill(to_target)


func _apply_boss_visual_profile() -> void:
	if sprite == null:
		return

	match role_id:
		"boss_overlord":
			if profile_texture == null:
				sprite.texture = BOSS_TEX_OVERLORD
		"boss_warlord":
			if profile_texture == null:
				sprite.texture = BOSS_TEX_WARLORD
		"boss_shadow":
			if profile_texture == null:
				sprite.texture = BOSS_TEX_SHADOW
		_:
			if profile_texture == null:
				sprite.texture = BOSS_TEX_OVERLORD

	sprite.scale = Vector2.ONE * (1.22 if _player_style else 1.16)
	sprite.modulate = _get_boss_base_modulate()
	_configure_boss_aura()


func _start_idle_boss_animation() -> void:
	if sprite == null:
		return
	if _idle_tween != null:
		_idle_tween.kill()
	var bs := Vector2.ONE * (1.22 if _player_style else 1.16)
	sprite.scale = bs
	sprite.rotation = 0.0
	sprite.position = Vector2.ZERO
	sprite.modulate = _get_boss_base_modulate()
	_idle_tween = create_tween()
	_idle_tween.set_loops()
	if _player_style:
		_idle_tween.tween_property(sprite, "position:y", -3.0, 0.34).set_trans(Tween.TRANS_SINE)
		_idle_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.02, bs.y * 0.99), 0.34)
		_idle_tween.tween_property(sprite, "position:y", 0.0, 0.34).set_trans(Tween.TRANS_SINE)
		_idle_tween.parallel().tween_property(sprite, "scale", bs, 0.34)
		return
	match _anim_style:
		"lean":
			# Cúi người chờ đánh — cận chiến hung hăng
			_idle_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.84, bs.y * 1.10), 0.38).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "rotation", 0.15, 0.38)
			_idle_tween.parallel().tween_property(sprite, "position:y", 5.0, 0.38)
			_idle_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.07, bs.y * 0.93), 0.28).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "rotation", -0.06, 0.28)
			_idle_tween.parallel().tween_property(sprite, "position:y", -2.0, 0.28)
			_idle_tween.tween_property(sprite, "scale", bs, 0.20)
			_idle_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.20)
			_idle_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.20)
		"spin":
			# Tay kiếm đong đưa chậm — võ sư chờ thời
			_idle_tween.tween_property(sprite, "rotation", 0.44, 0.72).set_trans(Tween.TRANS_SINE)
			_idle_tween.tween_property(sprite, "rotation", -0.44, 1.30).set_trans(Tween.TRANS_SINE)
			_idle_tween.tween_property(sprite, "rotation", 0.0, 0.72).set_trans(Tween.TRANS_SINE)
		"pulse":
			# Nhịp sáng huyền bí — trùm phép thuật
			_idle_tween.tween_property(sprite, "modulate", Color(1.5, 1.2, 1.65, 1.0), 0.32).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "scale", bs * 1.09, 0.32)
			_idle_tween.tween_property(sprite, "modulate", Color(1.0, 0.85, 1.12, 0.86), 0.55).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "scale", bs * 0.96, 0.55)
			_idle_tween.tween_interval(0.20)
		"float":
			# Lơ lửng ma mị — sát thủ tàng hình xa
			_idle_tween.tween_property(sprite, "position:y", -14.0, 1.10).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "modulate:a", 0.78, 1.10)
			_idle_tween.tween_property(sprite, "position:y", 0.0, 1.10).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "modulate:a", 1.0, 1.10)
		"glitch":
			# Nhấp nháy vỡ pixel — sát thủ cyber
			_idle_tween.tween_property(sprite, "position", Vector2(randf_range(-5.0, 5.0), randf_range(-3.0, 3.0)), 0.05)
			_idle_tween.parallel().tween_property(sprite, "modulate:a", 0.50, 0.05)
			_idle_tween.tween_property(sprite, "position", Vector2.ZERO, 0.04)
			_idle_tween.parallel().tween_property(sprite, "modulate:a", 1.0, 0.04)
			_idle_tween.tween_interval(0.40)
			_idle_tween.tween_property(sprite, "position:x", randf_range(-8.0, 8.0), 0.04)
			_idle_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.12, bs.y * 0.90), 0.04)
			_idle_tween.tween_property(sprite, "position:x", 0.0, 0.05)
			_idle_tween.parallel().tween_property(sprite, "scale", bs, 0.05)
			_idle_tween.tween_interval(0.26)
		"charge":
			# Tích lực rồi xả — trùm bom tấn cận chiến
			_idle_tween.tween_property(sprite, "scale", bs * 1.20, 0.85).set_trans(Tween.TRANS_SINE)
			_idle_tween.tween_property(sprite, "scale", bs * 0.87, 0.14).set_trans(Tween.TRANS_CUBIC)
			_idle_tween.tween_property(sprite, "scale", bs * 1.04, 0.18).set_trans(Tween.TRANS_BOUNCE)
			_idle_tween.tween_property(sprite, "scale", bs, 0.16)
			_idle_tween.tween_interval(0.28)
		"sway":
			# Lắc lư ung dung — ông trùm casino / oyabun
			_idle_tween.tween_property(sprite, "rotation", 0.18, 0.70).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "position:x", 8.0, 0.70)
			_idle_tween.tween_property(sprite, "rotation", -0.18, 1.30).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "position:x", -8.0, 1.30)
			_idle_tween.tween_property(sprite, "rotation", 0.0, 0.70).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "position:x", 0.0, 0.70)
		"orbit":
			# Tuần tra bên này bên kia — thuyền trưởng kinh nghiệm
			_idle_tween.tween_property(sprite, "position:x", 10.0, 0.85).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "rotation", 0.08, 0.85)
			_idle_tween.tween_property(sprite, "position:x", -10.0, 1.60).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "rotation", -0.08, 1.60)
			_idle_tween.tween_property(sprite, "position:x", 0.0, 0.85).set_trans(Tween.TRANS_SINE)
			_idle_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.85)
		_:
			# Fallback generic
			_idle_tween.tween_property(sprite, "scale", bs * 1.1, 0.55)
			_idle_tween.parallel().tween_property(sprite, "rotation", 0.06, 0.55)
			_idle_tween.tween_property(sprite, "scale", bs * 0.96, 0.55)
			_idle_tween.parallel().tween_property(sprite, "rotation", -0.06, 0.55)


func _configure_boss_aura() -> void:
	if _vfx_particles == null:
		return
	_vfx_particles.scale_amount_min = 0.55
	_vfx_particles.scale_amount_max = 1.95
	_vfx_particles.modulate = skill_color
	match _anim_style:
		"lean", "charge", "orbit":
			# Cận chiến mạnh — hào quang phun tia nhanh hướng ra ngoài
			_vfx_particles.amount = 52
			_vfx_particles.lifetime = 0.65
			_vfx_particles.speed_scale = 1.70
			_vfx_particles.initial_velocity_min = 32.0
			_vfx_particles.initial_velocity_max = 78.0
			_vfx_particles.spread = 165.0
		"spin", "sway":
			# Kỹ năng cao — hào quang vừa phải, cân bằng
			_vfx_particles.amount = 44
			_vfx_particles.lifetime = 0.85
			_vfx_particles.speed_scale = 1.20
			_vfx_particles.initial_velocity_min = 20.0
			_vfx_particles.initial_velocity_max = 52.0
			_vfx_particles.spread = 210.0
		"pulse", "float":
			# Huyền bí — hào quang lan toa chậm 360° mờ ảo
			_vfx_particles.amount = 64
			_vfx_particles.lifetime = 1.40
			_vfx_particles.speed_scale = 0.78
			_vfx_particles.initial_velocity_min = 7.0
			_vfx_particles.initial_velocity_max = 25.0
			_vfx_particles.spread = 360.0
		"glitch":
			# Cyber — tia ngắn nhấp nháy nhanh
			_vfx_particles.amount = 36
			_vfx_particles.lifetime = 0.40
			_vfx_particles.speed_scale = 2.20
			_vfx_particles.initial_velocity_min = 42.0
			_vfx_particles.initial_velocity_max = 92.0
			_vfx_particles.spread = 125.0
		_:
			_vfx_particles.amount = 48
			_vfx_particles.lifetime = 0.80
			_vfx_particles.speed_scale = 1.25
			_vfx_particles.initial_velocity_min = 20.0
			_vfx_particles.initial_velocity_max = 52.0
			_vfx_particles.spread = 230.0


func _start_walk_animation() -> void:
	if sprite == null:
		return
	if _idle_tween != null:
		_idle_tween.kill()
	if _walk_tween != null:
		_walk_tween.kill()
	var bs := Vector2.ONE * (1.22 if _player_style else 1.16)
	sprite.scale = bs
	sprite.position = Vector2.ZERO
	sprite.rotation = 0.0
	sprite.modulate.a = 1.0
	_walk_tween = create_tween()
	_walk_tween.set_loops()
	if _player_style:
		_walk_tween.tween_property(sprite, "position:y", -7.0, 0.12).set_trans(Tween.TRANS_SINE)
		_walk_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 0.95, bs.y * 1.06), 0.12)
		_walk_tween.tween_property(sprite, "position:y", 1.5, 0.12).set_trans(Tween.TRANS_SINE)
		_walk_tween.parallel().tween_property(sprite, "scale", Vector2(bs.x * 1.05, bs.y * 0.94), 0.12)
		return
	match _anim_style:
		"lean", "charge":
			# Trùm cận chiến — thình thịch nặng nề như xe tải
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.80, bs.y * 1.26), 0.16)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.14, 0.16)
			_walk_tween.parallel().tween_property(sprite, "position:y", -12.0, 0.16)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.18, bs.y * 0.84), 0.14)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.10, 0.14)
			_walk_tween.parallel().tween_property(sprite, "position:y", 5.0, 0.14)
			_walk_tween.tween_property(sprite, "scale", bs, 0.10)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.0, 0.10)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.10)
		"float", "glitch", "pulse":
			# Trùm đánh xa / ma mị — trượt không chạm đất
			_walk_tween.tween_property(sprite, "modulate:a", 0.52, 0.18)
			_walk_tween.parallel().tween_property(sprite, "scale", bs * 1.09, 0.18)
			_walk_tween.parallel().tween_property(sprite, "rotation", 0.06, 0.18)
			_walk_tween.tween_property(sprite, "modulate:a", 1.00, 0.16)
			_walk_tween.parallel().tween_property(sprite, "scale", bs * 0.94, 0.16)
			_walk_tween.parallel().tween_property(sprite, "rotation", -0.06, 0.16)
		_:
			# Boss kỹ thuật (spin/sway/orbit) — bước đi uy nghi
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 0.88, bs.y * 1.16), 0.18)
			_walk_tween.parallel().tween_property(sprite, "position:y", -9.0, 0.18)
			_walk_tween.tween_property(sprite, "scale", Vector2(bs.x * 1.14, bs.y * 0.88), 0.16)
			_walk_tween.parallel().tween_property(sprite, "position:y", 4.0, 0.16)
			_walk_tween.tween_property(sprite, "scale", bs, 0.10)
			_walk_tween.parallel().tween_property(sprite, "position:y", 0.0, 0.10)


func _stop_walk_animation() -> void:
	if _walk_tween != null:
		_walk_tween.kill()
		_walk_tween = null
	if sprite != null:
		sprite.scale = Vector2.ONE * (1.22 if _player_style else 1.16)
		sprite.position = Vector2.ZERO
		sprite.rotation = 0.0
		sprite.modulate = _get_boss_base_modulate()
	_start_idle_boss_animation()


func _do_ranged_attack() -> void:
	if target == null:
		return
	AudioManager.play_sfx("boss_skill")
	_play_ranged_shot_vfx()
	var dist: float = global_position.distance_to(target.global_position)
	if dist < 350.0:
		var dmg: float = randf_range(boss_damage_min * 0.65, boss_damage_max * 0.80)
		target.take_damage(dmg)


func _play_ranged_shot_vfx() -> void:
	if target == null or !is_inside_tree() or get_parent() == null:
		return
	var bolt := Polygon2D.new()
	var pts := PackedVector2Array()
	for i in 5:
		var a: float = float(i) * TAU / 5.0
		pts.append(Vector2(cos(a), sin(a)) * 9.0)
	bolt.polygon = pts
	bolt.color = skill_color.lightened(0.50)
	bolt.z_index = 8
	var dir: Vector2 = (target.global_position - global_position).normalized()
	bolt.rotation = dir.angle()
	get_parent().add_child(bolt)
	bolt.global_position = global_position + dir * 34.0
	var ft: float = 0.24
	var tw := create_tween()
	tw.parallel().tween_property(bolt, "global_position", target.global_position, ft)
	tw.parallel().tween_property(bolt, "scale", Vector2(1.8, 1.8), ft)
	tw.parallel().tween_property(bolt, "modulate:a", 0.0, ft)
	tw.tween_callback(bolt.queue_free)


func _do_contact_attack() -> void:
	if _player_style:
		_do_player_combo_attack()
		return
	super._do_contact_attack()
	_play_boss_shockwave()


func _do_player_combo_attack() -> void:
	if target == null:
		return
	_player_combo_step = (_player_combo_step % 3) + 1
	_player_combo_reset_at = Time.get_unix_time_from_system() + 0.82
	_play_attack_pose()
	AudioManager.play_sfx("attack")
	var combo_mul: float = 1.0 + float(_player_combo_step - 1) * 0.22
	var damage: float = randf_range(boss_damage_min, boss_damage_max) * combo_mul
	_apply_damage_to_player(damage)
	_play_attack_vfx()


func _do_player_spear_throw(dir: Vector2, dist: float) -> void:
	if target == null:
		return
	_play_attack_pose()
	AudioManager.play_sfx("spear")
	var flight_time: float = clampf(dist / 980.0, 0.12, 0.28)
	var volley_count: int = clampi(_player_throw_count, 1, 5)
	var spread_half: float = _player_throw_spread_deg * 0.5
	for i in volley_count:
		var t: float = 0.0 if volley_count == 1 else float(i) / float(volley_count - 1)
		var angle_deg: float = lerpf(-spread_half, spread_half, t)
		var throw_dir: Vector2 = dir.rotated(deg_to_rad(angle_deg)).normalized()
		_play_player_throw_vfx(throw_dir, flight_time, clampf(dist, 120.0, 360.0))

		if dist <= 420.0:
			var damage_scale: float = 0.78 if volley_count > 1 else 1.0
			var throw_damage: float = randf_range(boss_damage_min * 0.68, boss_damage_max * 0.92) * damage_scale
			var hit_timer := get_tree().create_timer(flight_time)
			hit_timer.timeout.connect(func() -> void:
				if target == null:
					return
				if global_position.distance_to(target.global_position) <= 450.0:
					_apply_damage_to_player(throw_damage)
			)


func _play_player_dash_vfx(dir: Vector2) -> void:
	if !is_inside_tree():
		return
	var streak := Line2D.new()
	streak.width = 11.0
	streak.default_color = skill_color.lightened(0.35)
	streak.begin_cap_mode = Line2D.LINE_CAP_ROUND
	streak.end_cap_mode = Line2D.LINE_CAP_ROUND
	streak.points = PackedVector2Array([Vector2.ZERO - dir * 20.0, Vector2.ZERO + dir * 28.0])
	streak.z_index = 6
	add_child(streak)
	var tw := create_tween()
	tw.parallel().tween_property(streak, "width", 2.0, 0.10)
	tw.parallel().tween_property(streak, "modulate:a", 0.0, 0.12)
	tw.tween_callback(streak.queue_free)


func _play_player_throw_vfx(dir: Vector2, flight_time: float = 0.16, travel_dist: float = 220.0) -> void:
	if !is_inside_tree():
		return
	var muzzle_offset: Vector2 = dir * 16.0
	var end_offset: Vector2 = dir * travel_dist

	var spear_line := Line2D.new()
	spear_line.width = 6.0
	spear_line.default_color = _player_throw_color
	spear_line.begin_cap_mode = Line2D.LINE_CAP_ROUND
	spear_line.end_cap_mode = Line2D.LINE_CAP_ROUND
	spear_line.points = PackedVector2Array([muzzle_offset, muzzle_offset + dir * 64.0])
	spear_line.z_index = 7
	add_child(spear_line)

	var bullet := Polygon2D.new()
	bullet.polygon = PackedVector2Array([
		Vector2(0, -4),
		Vector2(11, 0),
		Vector2(0, 4)
	])
	bullet.color = _player_throw_color.lightened(0.10)
	bullet.rotation = dir.angle()
	bullet.position = muzzle_offset
	bullet.z_index = 8
	add_child(bullet)

	var tw := create_tween()
	tw.parallel().tween_property(spear_line, "modulate:a", 0.0, flight_time)
	tw.parallel().tween_property(spear_line, "width", 2.0, flight_time)
	tw.parallel().tween_property(bullet, "position", end_offset, flight_time)
	tw.parallel().tween_property(bullet, "modulate:a", 0.0, flight_time)
	tw.tween_callback(spear_line.queue_free)
	tw.tween_callback(bullet.queue_free)


func _play_boss_shockwave() -> void:
	if !is_inside_tree():
		return
	# Vòng xung kích nở rộng khi boss ra đòn
	var ring := Polygon2D.new()
	var pts := PackedVector2Array()
	var steps := 24
	for i in steps:
		var a := float(i) * TAU / float(steps)
		pts.append(Vector2(cos(a), sin(a)) * 30.0)
	ring.polygon = pts
	ring.color = Color(0, 0, 0, 0)
	ring.z_index = 7
	add_child(ring)

	var outline := Polygon2D.new()
	var opts := PackedVector2Array()
	for i in steps:
		var a := float(i) * TAU / float(steps)
		opts.append(Vector2(cos(a), sin(a)) * 36.0)
	outline.polygon = opts
	outline.color = skill_color.lightened(0.5)
	outline.z_index = 7
	add_child(outline)

	var fx := create_tween()
	fx.parallel().tween_property(outline, "scale", Vector2(2.8, 2.8), 0.30)
	fx.parallel().tween_property(outline, "modulate:a", 0.0, 0.30)
	fx.tween_callback(outline.queue_free)
	fx.tween_callback(ring.queue_free)
