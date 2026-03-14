class_name CauVangCompanion
extends CharacterBody2D

@export var follow_speed: float = 190.0
@export var keep_distance: float = 75.0
@export var bark_stun_duration: float = 0.45
@export var bite_damage: float = 16.0
@export var bite_range: float = 165.0
@export var support_heal_amount: float = 6.0
@export var support_stamina_amount: float = 10.0
@export var support_stun_radius: float = 130.0

var player: DeskversePlayer
var _bark_cd: float = 0.0
var _bite_cd: float = 0.0
var _support_cd: float = 0.0
var _active_rings: Array[Dictionary] = []

const RING_EXPAND_SPEED: float = 340.0
const RING_MAX_RADIUS: float = 260.0
const RING_WIDTH: float = 24.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func set_player(value: DeskversePlayer) -> void:
	player = value


func _physics_process(delta: float) -> void:
	if player == null:
		return

	var to_player := player.global_position - global_position
	var distance_to_player: float = to_player.length()
	if distance_to_player > keep_distance:
		velocity = to_player.normalized() * follow_speed
	elif distance_to_player < keep_distance * 0.55 and distance_to_player > 1.0:
		velocity = -to_player.normalized() * follow_speed * 0.55
	else:
		velocity = Vector2.ZERO

	move_and_slide()
	sprite.flip_h = velocity.x < 0.0
	
	if velocity.length_squared() > 10.0:
		sprite.play("walk")
	else:
		sprite.play("idle")

	_bark_cd = maxf(0.0, _bark_cd - delta)
	commanded_skill_cd = maxf(0.0, commanded_skill_cd - delta)
	if _bark_cd <= 0.0:
		_try_bark_stun_enemy()
		_bark_cd = 3.0

	_bite_cd = maxf(0.0, _bite_cd - delta)
	if _bite_cd <= 0.0:
		if _try_bite_skill():
			_bite_cd = 2.4

	_support_cd = maxf(0.0, _support_cd - delta)
	if _support_cd <= 0.0:
		if _try_support_howl():
			_support_cd = 8.5

	_process_rings(delta)


func _try_bark_stun_enemy() -> void:
	var nearest: GangEnemy
	var nearest_dist := 140.0
	for node in get_tree().get_nodes_in_group("enemy"):
		if node is GangEnemy:
			var enemy := node as GangEnemy
			var dist := enemy.global_position.distance_to(global_position)
			if dist < nearest_dist:
				nearest = enemy
				nearest_dist = dist

	if nearest != null:
		nearest.apply_stun(bark_stun_duration)
		AudioManager.play_sfx("cv_bark")


func _try_bite_skill() -> bool:
	var nearest: GangEnemy
	var nearest_dist := bite_range
	for node in get_tree().get_nodes_in_group("enemy"):
		if node is GangEnemy:
			var enemy := node as GangEnemy
			var dist := enemy.global_position.distance_to(global_position)
			if dist < nearest_dist:
				nearest = enemy
				nearest_dist = dist

	if nearest == null:
		return false

	var dash_target: Vector2 = nearest.global_position + Vector2(-18 if nearest.global_position.x >= global_position.x else 18, 0)
	global_position = global_position.lerp(dash_target, 0.7)
	nearest.take_damage(bite_damage)
	nearest.apply_stun(0.25)
	AudioManager.play_sfx("cv_bite")
	if sprite != null:
		sprite.modulate = Color(1.2, 1.1, 0.7, 1.0)
		var tween: Tween = create_tween()
		tween.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.22)
	return true


func _try_support_howl() -> bool:
	if player == null:
		return false

	var need_heal: bool = player.hp < player.hp_max * 0.75
	var need_stamina: bool = player.stamina < player.stamina_max * 0.65
	if !need_heal and !need_stamina:
		return false

	if need_heal:
		player.heal(support_heal_amount)
	if need_stamina:
		player.recover_stamina(support_stamina_amount)

	for node in get_tree().get_nodes_in_group("enemy"):
		if node is GangEnemy:
			var enemy := node as GangEnemy
			if enemy.global_position.distance_to(global_position) <= support_stun_radius:
				enemy.apply_stun(0.35)

	if sprite != null:
		sprite.modulate = Color(0.9, 1.2, 0.95, 1.0)
		var tween: Tween = create_tween()
		tween.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.28)
	AudioManager.play_sfx("cv_howl")
	return true
# KỸ NĂNG CHỦ ĐỘNG (phím Z)
# ───────────────────────────────────────────────
var commanded_skill_cd: float = 0.0
const COMMANDED_SKILL_COOLDOWN: float = 3.0

## Kỹ năng chủ động: THUNDER BARK — vòng ánh vàng lan ra gây sát thương khi chương vào địch
func use_commanded_skill() -> bool:
	if commanded_skill_cd > 0.0:
		return false

	# Tạo vòng ánh vàng lan rộng
	_spawn_thunder_ring()
	AudioManager.play_sfx("cv_thunder")

	# Flash vàng sét trên sprite
	if sprite != null:
		sprite.modulate = Color(1.4, 1.3, 0.6, 1.0)
		var t: Tween = create_tween()
		t.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.35)

	# Nhảy về phía player
	if player != null:
		var leap_dir: Vector2 = (player.global_position - global_position).normalized()
		global_position += leap_dir * 30.0

	commanded_skill_cd = COMMANDED_SKILL_COOLDOWN
	return true


## Tạo vòng ánh vàng bắt đầu từ vị trí hiện tại của Cậu Vàng
func _spawn_thunder_ring() -> void:
	# Ring node cha — giữ nguyên vị trí khi cast
	var ring_node := Node2D.new()
	get_parent().add_child(ring_node)
	ring_node.global_position = global_position

	# Lớp nền phát sáng bên trong (disk vàng mờ)
	var glow := Polygon2D.new()
	glow.color = Color(1.0, 0.92, 0.3, 0.18)
	ring_node.add_child(glow)

	# Lớp viền vòng chính (ring sáng)
	var ring_poly := Polygon2D.new()
	ring_poly.color = Color(1.0, 0.88, 0.2, 0.85)
	ring_node.add_child(ring_poly)

	_active_rings.append({
		"node": ring_node,
		"glow": glow,
		"poly": ring_poly,
		"origin": global_position,  # vị trí cast cố định
		"radius": 8.0,
		"hit_enemies": []
	})


## Tạo polygon hình vòng nhẫn (ring) với bán kính ngoài và trong
func _build_ring_polygon(outer: float, inner: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var seg := 48
	for i in seg:
		var a := TAU * float(i) / float(seg)
		pts.append(Vector2(cos(a), sin(a)) * outer)
	for i in range(seg - 1, -1, -1):
		var a := TAU * float(i) / float(seg)
		pts.append(Vector2(cos(a), sin(a)) * inner)
	return pts


## Tạo polygon hình đĩa đặc (disk) cho lớp phát sáng
func _build_disk_polygon(radius: float) -> PackedVector2Array:
	var pts := PackedVector2Array()
	var seg := 48
	for i in seg:
		var a := TAU * float(i) / float(seg)
		pts.append(Vector2(cos(a), sin(a)) * radius)
	return pts


## Xử lý tất cả ring đang hoạt động: mở rộng, kiểm tra va chạm, xóa khi xong
func _process_rings(delta: float) -> void:
	if _active_rings.is_empty():
		return

	var rings_copy := _active_rings.duplicate()
	for ring_data in rings_copy:
		var r_node: Node2D = ring_data["node"]
		if !is_instance_valid(r_node):
			_active_rings.erase(ring_data)
			continue

		var radius: float = ring_data["radius"]
		radius += RING_EXPAND_SPEED * delta
		ring_data["radius"] = radius

		var progress: float = radius / RING_MAX_RADIUS  # 0..1
		var alpha_ring: float = (1.0 - progress) * 0.9
		var alpha_glow: float = (1.0 - progress) * 0.22

		# Cập nhật hình dạng vòng
		var ring_poly: Polygon2D = ring_data["poly"]
		ring_poly.polygon = _build_ring_polygon(radius, maxf(4.0, radius - RING_WIDTH))
		ring_poly.color = Color(1.0, 0.88 + 0.12 * (1.0 - progress), 0.2, alpha_ring)

		# Cập nhật lớp phát sáng bên trong
		var glow_poly: Polygon2D = ring_data["glow"]
		glow_poly.polygon = _build_disk_polygon(maxf(4.0, radius - RING_WIDTH * 0.5))
		glow_poly.color = Color(1.0, 0.95, 0.4, alpha_glow)

		# Kiểm tra va chạm với địch trong vùng ring band
		var origin: Vector2 = ring_data["origin"]
		var hit_list: Array = ring_data["hit_enemies"]
		for enemy_node in get_tree().get_nodes_in_group("enemy"):
			if not is_instance_valid(enemy_node):
				continue
			if not enemy_node is GangEnemy:
				continue
			if hit_list.has(enemy_node):
				continue
			var enemy := enemy_node as GangEnemy
			var dist: float = enemy.global_position.distance_to(origin)
			# Vòng chương vào địch khi dist nằm trong dải ring
			if dist <= radius and dist >= radius - RING_WIDTH - 10.0:
				enemy.take_damage(bite_damage * 1.4)
				enemy.apply_stun(1.2)
				hit_list.append(enemy_node)

		# Xóa ring khi đương kính vượt giới hạn
		if radius >= RING_MAX_RADIUS:
			r_node.queue_free()
			_active_rings.erase(ring_data)
