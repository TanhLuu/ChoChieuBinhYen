class_name DeskversePlayer
extends CharacterBody2D

signal health_changed(current: float, max_value: float)
signal stamina_changed(current: float, max_value: float)
signal spear_thrown(origin: Vector2, direction: Vector2)
signal attack_performed
signal smoke_used(position: Vector2)
signal player_died

@export var move_speed: float = 250.0
@export var hp_max: float = 100.0
@export var stamina_max: float = 100.0
@export var cleaver_damage: float = 6.0
@export var spear_damage: float = 8.0
@export var dodge_cost: float = 22.0

const SPEAR_THROW_STAMINA_COST: float = 5.0

const _TEX_IDLE:  Texture2D = preload("res://assets/art/player_anh.svg")
const _TEX_WALK1: Texture2D = preload("res://assets/art/player_anh_walk1.svg")
const _TEX_WALK2: Texture2D = preload("res://assets/art/player_anh_walk2.svg")
const _TEX_ATTACK: Texture2D = preload("res://assets/art/player_anh_attack.svg")
const _WALK_INTERVAL: float = 0.13  # seconds per walk frame (~7-8 FPS)
const _BASE_SPRITE_Y: float = -6.0
const _BASE_SPRITE_SCALE: Vector2 = Vector2(1.15, 1.15)

var hp: float = 100.0
var stamina: float = 100.0
var facing: Vector2 = Vector2.RIGHT
var _combo_step: int = 0
var _combo_reset_at: float = 0.0
var _attack_cooldown: float = 0.0
var _throw_cooldown: float = 0.0
var _damage_bonus: float = 0.0
var _crit_bonus: float = 0.0
var _incoming_damage_reduction: float = 0.0
var _hit_feedback_tween: Tween
var _slash_seed: int = 0
var _walk_frame: int = 0
var _walk_timer: float = 0.0

const PASSIVE_STAMINA_REGEN_PER_SEC: float = 100.0 / 300.0

@onready var sprite: Sprite2D = $Sprite2D


func _ready() -> void:
	hp = hp_max
	stamina = stamina_max
	health_changed.emit(hp, hp_max)
	stamina_changed.emit(stamina, stamina_max)


func _physics_process(delta: float) -> void:
	_handle_move_input(delta)
	_handle_actions()
	_process_timers(delta)
	_regen_stamina(delta)
	_update_visual()


func _handle_move_input(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * move_speed
	# Hướng nhìn luôn theo chuột, không theo phím di chuyển
	var to_mouse := (get_global_mouse_position() - global_position)
	if to_mouse.length_squared() > 1.0:
		facing = to_mouse.normalized()
	if velocity.length_squared() > 1.0:
		_walk_timer -= delta
		if _walk_timer <= 0.0:
			_walk_frame = 1 - _walk_frame
			_walk_timer = _WALK_INTERVAL
	else:
		_walk_frame = 0
		_walk_timer = 0.0
	move_and_slide()


func _handle_actions() -> void:
	if Input.is_action_just_pressed("attack") and _attack_cooldown <= 0.0:
		_do_cleaver_attack()

	if Input.is_action_just_pressed("throw_spear") and _throw_cooldown <= 0.0:
		throw_spear()

	if Input.is_action_just_pressed("dodge"):
		try_dodge()

	if Input.is_action_just_pressed("smoke"):
		const SMOKE_STAMINA_COST: float = 5.0
		if stamina < SMOKE_STAMINA_COST:
			return  # không đủ thể lực hút thuốc
		stamina -= SMOKE_STAMINA_COST
		stamina_changed.emit(stamina, stamina_max)
		AudioManager.play_sfx("smoke")
		smoke_used.emit(global_position)


func _process_timers(delta: float) -> void:
	_attack_cooldown = maxf(0.0, _attack_cooldown - delta)
	_throw_cooldown = maxf(0.0, _throw_cooldown - delta)

	if _combo_step > 0 and Time.get_unix_time_from_system() >= _combo_reset_at:
		_combo_step = 0


func _do_cleaver_attack() -> void:
	_attack_cooldown = 0.18
	_combo_step = min(3, _combo_step + 1)
	_combo_reset_at = Time.get_unix_time_from_system() + 0.8
	attack_performed.emit()
	AudioManager.play_sfx("attack")
	_play_cleaver_slash_effect()

	var attack_dir: Vector2 = facing.normalized()
	if attack_dir == Vector2.ZERO:
		attack_dir = Vector2.RIGHT
	var attack_center: Vector2 = global_position + attack_dir * 58.0
	var attack_radius: float = 74.0

	var enemies := get_tree().get_nodes_in_group("enemy")
	for node in enemies:
		if node is GangEnemy:
			var enemy := node as GangEnemy
			if enemy.global_position.distance_to(attack_center) > attack_radius:
				continue
			var to_enemy_dir: Vector2 = (enemy.global_position - global_position).normalized()
			if attack_dir.dot(to_enemy_dir) < 0.0:
				continue
			enemy.take_damage(cleaver_damage + _damage_bonus)


func throw_spear() -> void:
	if stamina < SPEAR_THROW_STAMINA_COST:
		return
	stamina -= SPEAR_THROW_STAMINA_COST
	stamina_changed.emit(stamina, stamina_max)
	_throw_cooldown = 0.55
	AudioManager.play_sfx("spear")
	spear_thrown.emit(global_position + facing * 20.0, facing)


func try_dodge() -> void:
	if stamina < dodge_cost:
		return

	AudioManager.play_sfx("dodge")
	stamina -= dodge_cost
	var dodge_dir := facing
	if dodge_dir == Vector2.ZERO:
		dodge_dir = Vector2.RIGHT

	# Tạm tắt collision của quái/boss/NPC để nhân vật xuyên qua khi dodge
	var phase_nodes: Array[Node] = []
	for grp in ["enemy", "npc"]:
		for node in get_tree().get_nodes_in_group(grp):
			if node is CollisionObject2D:
				(node as CollisionObject2D).set_collision_layer_value(1, false)
				phase_nodes.append(node)

	var remaining: float = 95.0
	while remaining > 0.0:
		var step: float = minf(14.0, remaining)
		var motion: Vector2 = dodge_dir * step
		if test_move(global_transform, motion):
			break
		global_position += motion
		remaining -= step

	# Khôi phục collision
	for node in phase_nodes:
		if is_instance_valid(node):
			(node as CollisionObject2D).set_collision_layer_value(1, true)

	stamina_changed.emit(stamina, stamina_max)


func take_damage(amount: float) -> void:
	var applied := amount * (1.0 - _incoming_damage_reduction)
	hp = maxf(0.0, hp - applied)
	_play_damage_feedback()
	health_changed.emit(hp, hp_max)
	if hp <= 0.0:
		player_died.emit()


func take_true_damage(amount: float) -> void:
	if amount <= 0.0:
		return
	hp = maxf(0.0, hp - amount)
	_play_damage_feedback()
	health_changed.emit(hp, hp_max)
	if hp <= 0.0:
		player_died.emit()


func heal_full() -> void:
	hp = hp_max
	stamina = stamina_max
	health_changed.emit(hp, hp_max)
	stamina_changed.emit(stamina, stamina_max)


func heal(amount: float) -> void:
	if amount <= 0.0:
		return
	var previous_hp: float = hp
	hp = minf(hp_max, hp + amount)
	if !is_equal_approx(previous_hp, hp):
		health_changed.emit(hp, hp_max)


func recover_stamina(amount: float) -> void:
	if amount <= 0.0:
		return
	var previous_stamina: float = stamina
	stamina = minf(stamina_max, stamina + amount)
	if !is_equal_approx(previous_stamina, stamina):
		stamina_changed.emit(stamina, stamina_max)


func _regen_stamina(delta: float) -> void:
	var prev := stamina
	stamina = minf(stamina_max, stamina + PASSIVE_STAMINA_REGEN_PER_SEC * delta)
	if !is_equal_approx(prev, stamina):
		stamina_changed.emit(stamina, stamina_max)


func _update_visual() -> void:
	var moving: bool = velocity.length_squared() > 1.0
	var time_s: float = float(Time.get_ticks_msec()) * 0.001
	var bob_y: float = _BASE_SPRITE_Y
	var scale_xy: Vector2 = _BASE_SPRITE_SCALE
	var extra_rotation: float = 0.0

	sprite.rotation = facing.angle() * 0.05
	sprite.flip_h = facing.x < 0.0
	
	if _attack_cooldown > 0.0:
		sprite.texture = _TEX_ATTACK
		var attack_phase: float = 1.0 - clampf(_attack_cooldown / 0.18, 0.0, 1.0)
		bob_y = _BASE_SPRITE_Y - 4.0 - sin(attack_phase * PI) * 2.0
		scale_xy = Vector2(1.22, 1.08)
		extra_rotation = 0.08 * signf(facing.x if absf(facing.x) > 0.01 else 1.0)
	elif moving:
		sprite.texture = _TEX_WALK1 if _walk_frame == 0 else _TEX_WALK2
		bob_y = _BASE_SPRITE_Y + (-2.0 if _walk_frame == 0 else 1.5)
		scale_xy = Vector2(1.08, 1.22) if _walk_frame == 0 else Vector2(1.20, 1.08)
		extra_rotation = sin(time_s * 12.0) * 0.03
	else:
		sprite.texture = _TEX_IDLE
		var breathe: float = sin(time_s * 3.4)
		bob_y = _BASE_SPRITE_Y + breathe * 1.4
		scale_xy = Vector2(1.13 - breathe * 0.01, 1.15 + breathe * 0.025)
		extra_rotation = sin(time_s * 1.7) * 0.02

	sprite.position = Vector2(0.0, bob_y)
	sprite.scale = scale_xy
	sprite.rotation += extra_rotation


func set_upgrade_modifiers(damage_bonus: float, crit_bonus: float, damage_reduction: float) -> void:
	_damage_bonus = maxf(0.0, damage_bonus)
	_crit_bonus = clampf(crit_bonus, 0.0, 0.9)
	_incoming_damage_reduction = clampf(damage_reduction, 0.0, 0.85)


func _play_damage_feedback() -> void:
	if sprite == null:
		return
	if _hit_feedback_tween != null:
		_hit_feedback_tween.kill()
	sprite.modulate = Color(1.0, 0.45, 0.45, 1.0)
	_hit_feedback_tween = create_tween()
	_hit_feedback_tween.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.2)


func _play_cleaver_slash_effect() -> void:
	var attack_dir: Vector2 = facing.normalized()
	if attack_dir == Vector2.ZERO:
		attack_dir = Vector2.RIGHT

	# Vệt trắng chém mỏng dạng vòng cung
	var slash := Polygon2D.new()
	slash.name = "SlashFx_%d" % _slash_seed
	_slash_seed += 1

	var arc_half_deg := 60.0
	var r_inner := 48.0
	var r_outer := 72.0
	var steps := 16
	var base_angle := attack_dir.angle()
	var arc_points := PackedVector2Array()

	for i in range(steps + 1):
		var t := float(i) / float(steps)
		var a := base_angle + deg_to_rad(-arc_half_deg + t * arc_half_deg * 2.0)
		arc_points.append(Vector2(cos(a), sin(a)) * r_outer)
	for i in range(steps + 1):
		var t := float(i) / float(steps)
		var a := base_angle + deg_to_rad(arc_half_deg - t * arc_half_deg * 2.0)
		arc_points.append(Vector2(cos(a), sin(a)) * r_inner)

	slash.polygon = arc_points
	slash.color = Color(1.0, 1.0, 1.0, 0.9)
	add_child(slash)

	var fx_tween := create_tween()
	fx_tween.parallel().tween_property(slash, "rotation", deg_to_rad(12.0), 0.10)
	fx_tween.parallel().tween_property(slash, "scale", Vector2(1.12, 1.12), 0.10)
	fx_tween.parallel().tween_property(slash, "modulate:a", 0.0, 0.12)
	fx_tween.tween_callback(slash.queue_free)

var _speech_bubble: Label = null

func say(message: String, duration: float = 3.0) -> void:
	if _speech_bubble == null:
		_speech_bubble = Label.new()
		var style = StyleBoxFlat.new()
		style.bg_color = Color.WHITE
		style.border_width_left = 2
		style.border_width_right = 2
		style.border_width_top = 2
		style.border_width_bottom = 2
		style.border_color = Color.BLACK
		style.corner_radius_top_left = 6
		style.corner_radius_top_right = 6
		style.corner_radius_bottom_left = 6
		style.corner_radius_bottom_right = 6
		style.content_margin_left = 12
		style.content_margin_right = 12
		style.content_margin_top = 8
		style.content_margin_bottom = 8
		_speech_bubble.add_theme_stylebox_override("normal", style)
		_speech_bubble.add_theme_color_override("font_color", Color.BLACK)
		_speech_bubble.z_index = 4000
		_speech_bubble.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		add_child(_speech_bubble)

	_speech_bubble.text = message
	_speech_bubble.position = Vector2(-_speech_bubble.size.x / 2, -100)
	_speech_bubble.modulate.a = 1.0
	_speech_bubble.show()

	var tween = create_tween()
	tween.tween_interval(duration)
	tween.tween_property(_speech_bubble, "modulate:a", 0.0, 0.5)
	tween.tween_callback(_speech_bubble.hide)
