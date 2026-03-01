class_name SpearProjectile
extends Area2D

signal hit_enemy(enemy: GangEnemy, damage: float)

@export var speed: float = 620.0
@export var max_distance: float = 780.0
@export var damage: float = 22.0

var direction: Vector2 = Vector2.RIGHT
var _traveled: float = 0.0


func _ready() -> void:
	monitoring = true
	if !body_entered.is_connected(_on_body_entered):
		body_entered.connect(_on_body_entered)


func _physics_process(delta: float) -> void:
	var motion: Vector2 = direction.normalized() * speed * delta
	global_position += motion
	_traveled += motion.length()
	rotation = direction.angle()

	if _traveled >= max_distance:
		queue_free()
		return


func _on_body_entered(body: Node) -> void:
	if body is GangEnemy:
		(body as GangEnemy).take_damage(damage)
		queue_free()
