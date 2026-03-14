class_name MotorbikeNpc
extends Node2D

@export var wheel_visual_radius: float = 10.5
@export var hitbox_size: Vector2 = Vector2(106.0, 48.0)

@onready var rear_wheel: Sprite2D = get_node_or_null("RearWheel")
@onready var front_wheel: Sprite2D = get_node_or_null("FrontWheel")
@onready var body: Sprite2D = get_node_or_null("Body")

var _drive_speed_px: float = 0.0
var _body_base_position: Vector2 = Vector2.ZERO
var _bob_phase: float = 0.0
var _smoke: CPUParticles2D

func _ready() -> void:
	_smoke = CPUParticles2D.new()
	_smoke.position = Vector2(-75, 12)
	_smoke.amount = 20
	_smoke.lifetime = 0.6
	_smoke.emission_shape = CPUParticles2D.EMISSION_SHAPE_SPHERE
	_smoke.emission_sphere_radius = 2.0
	_smoke.direction = Vector2(-1, -0.2)
	_smoke.spread = 15.0
	_smoke.gravity = Vector2(0, -30.0)
	_smoke.initial_velocity_min = 20.0
	_smoke.initial_velocity_max = 45.0
	_smoke.scale_amount_min = 4.0
	_smoke.scale_amount_max = 12.0
	_smoke.color = Color(0.8, 0.8, 0.8, 0.5)
	add_child(_smoke)
	
	if body:
		_body_base_position = body.position
	_bob_phase = randf() * TAU

func _process(delta: float) -> void:
	var angular_step := (_drive_speed_px / maxf(wheel_visual_radius, 1.0)) * delta
	if rear_wheel:
		rear_wheel.rotation += angular_step
	if front_wheel:
		front_wheel.rotation += angular_step
	
	_bob_phase += delta * (1.2 + absf(_drive_speed_px) * 0.005)
	if body:
		body.position = _body_base_position + Vector2(0.0, sin(_bob_phase) * 1.5)
	
	if _smoke:
		_smoke.emitting = absf(_drive_speed_px) > 10.0

func set_drive_motion(speed_px: float) -> void:
	_drive_speed_px = speed_px

func get_hitbox_size() -> Vector2:
	return hitbox_size
