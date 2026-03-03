class_name Player
extends CharacterBody2D

signal stamina_changed(current: float, max_value: float)
signal attack_performed
signal smoke_used

@export var move_speed: float = 260.0
@export var dodge_distance: float = 120.0
@export var dodge_cost: float = 25.0
@export var stamina_max: float = 100.0

var stamina: float = 100.0
var facing: Vector2 = Vector2.RIGHT
var _last_move_dir: Vector2 = Vector2.DOWN
var _is_attacking: bool = false
var _attack_time_left: float = 0.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	stamina = stamina_max
	emit_signal("stamina_changed", stamina, stamina_max)
	_update_animation(Vector2.ZERO)


func _physics_process(delta: float) -> void:
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = input_dir * move_speed
	if input_dir != Vector2.ZERO:
		_last_move_dir = input_dir.normalized()
	# Hướng nhìn / tấn công luôn theo chuột
	var to_mouse := (get_global_mouse_position() - global_position)
	if to_mouse.length_squared() > 1.0:
		facing = to_mouse.normalized()

	move_and_slide()

	if Input.is_action_just_pressed("attack"):
		_start_attack()
		attack_performed.emit()

	if Input.is_action_just_pressed("dodge"):
		_try_dodge()

	if Input.is_action_just_pressed("smoke"):
		_use_smoke()

	_regen_stamina(delta)
	_update_attack_state(delta)
	_update_animation(input_dir)


func _try_dodge() -> void:
	if stamina < dodge_cost:
		return

	AudioManager.play_sfx("dodge")
	stamina -= dodge_cost
	var dodge_dir := facing
	if dodge_dir == Vector2.ZERO:
		dodge_dir = _last_move_dir.normalized()

	var remaining := dodge_distance
	var step_size := 14.0
	while remaining > 0.0:
		var step: float = minf(step_size, remaining)
		var motion: Vector2 = dodge_dir * step
		if test_move(global_transform, motion):
			break
		global_position += motion
		remaining -= step

	emit_signal("stamina_changed", stamina, stamina_max)


func _use_smoke() -> void:
	var recover := stamina_max * 0.3
	stamina = min(stamina_max, stamina + recover)
	AudioManager.play_sfx("smoke")
	smoke_used.emit()
	emit_signal("stamina_changed", stamina, stamina_max)


func _regen_stamina(delta: float) -> void:
	var previous := stamina
	stamina = min(stamina_max, stamina + 12.0 * delta)
	if !is_equal_approx(previous, stamina):
		emit_signal("stamina_changed", stamina, stamina_max)


func _start_attack() -> void:
	_is_attacking = true
	_attack_time_left = 0.14
	AudioManager.play_sfx("attack")


func _update_attack_state(delta: float) -> void:
	if !_is_attacking:
		return

	_attack_time_left -= delta
	if _attack_time_left <= 0.0:
		_is_attacking = false


func _update_animation(input_dir: Vector2) -> void:
	var dir := _dir_to_name(_last_move_dir)
	var is_running := input_dir != Vector2.ZERO

	if dir == "left":
		sprite.flip_h = true
		dir = "side"
	elif dir == "right":
		sprite.flip_h = false
		dir = "side"
	else:
		sprite.flip_h = false

	var state := "idle"
	if _is_attacking:
		state = "attack"
	elif is_running:
		state = "run"

	var anim_name := "%s_%s" % [state, dir]
	if sprite.animation != anim_name:
		sprite.play(anim_name)


func _dir_to_name(direction: Vector2) -> String:
	if absf(direction.x) > absf(direction.y):
		if direction.x < 0.0:
			return "left"
		return "right"

	if direction.y < 0.0:
		return "up"

	return "down"
