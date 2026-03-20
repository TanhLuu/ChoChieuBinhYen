class_name HubWorld
extends Node2D

const HUB_NPC_SCENE := preload("res://scenes/world/HubNPC.tscn")
const MOTORBIKE_RED_SCENE := preload("res://scenes/world/MotorbikeRedNPC.tscn")
const TREE_BIG_TEX := preload("res://assets/art/hub/tree_big.svg")
const TREE_SMALL_TEX := preload("res://assets/art/hub/tree_small.svg")
const MOTORBIKE_BLUE_SCENE := preload("res://scenes/world/MotorbikeBlueNPC.tscn")
const MARKET_CART_TEX := preload("res://assets/art/hub/market_cart.svg")
const MARKET_KIOSK_TEX := preload("res://assets/art/hub/market_kiosk.svg")
const DOG_PARK_TEX := preload("res://assets/art/hub/dog_park.svg")
const CAT_PARK_TEX := preload("res://assets/art/hub/cat_park.svg")
const BIRD_PARK_TEX := preload("res://assets/art/hub/bird_park.svg")
const DUCK_POND_TEX := preload("res://assets/art/hub/duck_pond.svg")
const WATER_RIPPLE_TEX := preload("res://assets/art/hub/water_ripple.svg")
const PARK_POND_TEX := preload("res://assets/art/hub/park_pond.svg")
const PARK_BENCH_TEX := preload("res://assets/art/hub/park_bench.svg")
const TEA_SHOP_TEX := preload("res://assets/art/hub/tea_shop_custom.svg")
const STALL_MEAT_TEX := preload("res://assets/art/hub/stall_meat_custom.svg")
const STALL_VEGGIE_TEX := preload("res://assets/art/hub/stall_veggie_custom.svg")
const STALL_GROCERY_TEX := preload("res://assets/art/hub/stall_grocery_custom.svg")
const STALL_MEAT_COLLAPSED_TEX := preload("res://assets/art/hub/stall_meat_collapsed.svg")
const STALL_VEGGIE_COLLAPSED_TEX := preload("res://assets/art/hub/stall_veggie_collapsed.svg")
const TEA_SHOP_COLLAPSED_TEX := preload("res://assets/art/hub/tea_shop_collapsed.svg")
const STALL_GROCERY_COLLAPSED_TEX := preload("res://assets/art/hub/stall_grocery_collapsed.svg")
const PORTAL_DOOR_TEX := preload("res://assets/art/hub/portal_door_original.svg")
const NPC_VENDOR_TEX := preload("res://assets/art/hub/npc_vendor.svg")
const NPC_OLDMAN_TEX := preload("res://assets/art/hub/npc_oldman.svg")
const NPC_CUSTOMER_TEX := preload("res://assets/art/hub/npc_customer.svg")
const NPC_FEMALE_VENDOR_TEX := preload("res://assets/art/hub/npc_female_vendor.svg")
const NPC_FEMALE_TEA_TEX := preload("res://assets/art/hub/npc_female_tea.svg")
const NPC_FEMALE_CITIZEN_TEX := preload("res://assets/art/hub/npc_female_citizen.svg")
const NPC_VENDOR_SHEET_TEX := preload("res://assets/art/hub/npc_vendor_sheet.png")
const NPC_OLDMAN_SHEET_TEX := preload("res://assets/art/hub/npc_oldman_sheet.png")
const NPC_CUSTOMER_SHEET_TEX := preload("res://assets/art/hub/npc_customer_sheet.png")
const NPC_FEMALE_CITIZEN_SHEET_TEX := preload("res://assets/art/hub/npc_female_citizen_sheet.png")
const DOG_PARK_SHEET_TEX := preload("res://assets/art/hub/dog_park_sheet.png")
const CAT_PARK_SHEET_TEX := preload("res://assets/art/hub/cat_park_sheet.png")
const BIRD_PARK_SHEET_TEX := preload("res://assets/art/hub/bird_park_sheet.png")
const VI_FONT_CANDIDATES: Array[String] = [
	"res://assets/fonts/BeVietnamPro-SemiBold.ttf",
	"res://assets/fonts/BeVietnamPro-Regular.ttf",
	"res://assets/fonts/NotoSans-Regular.ttf",
	"res://assets/fonts/DejaVuSans.ttf"
]
const VI_BOLD_FONT_CANDIDATES: Array[String] = [
	"res://assets/fonts/BeVietnamPro-Bold.ttf",
	"res://assets/fonts/BeVietnamPro-SemiBold.ttf",
	"res://assets/fonts/NotoSans-Bold.ttf",
	"res://assets/fonts/NotoSans-SemiBold.ttf"
]
const VI_SYSTEM_FONT_FAMILIES: Array[String] = [
	"Be Vietnam Pro",
	"Noto Sans",
	"Segoe UI",
	"Tahoma",
	"Arial"
]
const VI_FONT_PROBE_TEXT := "SẠP THỊT TẠP HÓA TRÀ ĐÁ"
const PARK_TREE_BIG_POINTS: Array[Vector2] = [
	Vector2(540, 1128),
	Vector2(1380, 1126)
]
const PARK_TREE_SMALL_POINTS: Array[Vector2] = [
	Vector2(220, 1162),
	Vector2(920, 1152),
	Vector2(1870, 1160)
]
const PARK_BENCH_POSITIONS: Array[Vector2] = [
	Vector2(290, 1036),
	Vector2(995, 820),
	Vector2(1650, 1036)
]

@export var world_size: Vector2 = Vector2(2200, 1300)
@export var spawn_point: Vector2 = Vector2(520, 1150)
@export var gate_to_darkworld: Vector2 = Vector2(180, 220)

var _collision_root: Node2D
var _decor_root: Node2D
var _npc_root: Node2D
var _vehicle_root: Node2D
var _park_root: Node2D
var _npc_dialog_by_id: Dictionary = {}
var _npc_by_role: Dictionary = {}
var _motorbikes: Array[Dictionary] = []
var _ducks: Array[Dictionary] = []
var _npc_bubbles: Array[Dictionary] = []
var _vehicle_damage_cooldown: float = 0.0
var _park_bench_seats: Array[Vector2] = []
var _npc_panic_active: bool = false
var _npc_panic_states: Array[Dictionary] = []
var _npc_restore_timer: float = -1.0
const ROAD_LANE_TOP_Y: float = 670.0
const ROAD_LANE_BOTTOM_Y: float = 748.0
const NPC_PANIC_RUN_SPEED: float = 185.0
const NPC_PANIC_RESTORE_STAGGER: float = 0.07
const STALL_HP_BASE: float = 280.0
const STALL_HP_TURN_ONE_MULT: float = 1.0
const STALL_HP_TURN_TWO_MULT: float = 1.35
const STALL_WAIT_REGEN_PER_SEC: float = 5.0
var _ambient_monologue_cooldown: float = 3.0
var _npc_chat_cooldown: float = 8.0
var _vi_font: Font
var _vi_bold_font: Font
var _show_gate_prompt: bool = false
var _stall_defense_by_name: Dictionary = {}
var _stall_target_to_name: Dictionary = {}
var _stall_hp_turn_mult: float = STALL_HP_TURN_ONE_MULT
var _pond_rects: Array[Rect2] = [
	Rect2(830, 980, 560, 250)
]
var _stall_rects: Dictionary = {
	"sap_thit": Rect2(180, 300, 230, 180),
	"sap_rau": Rect2(500, 310, 280, 160),
	"quan_tra": Rect2(860, 295, 280, 170),
	"tap_hoa": Rect2(1210, 305, 240, 170)
}
var _extra_stall_data: Array[Dictionary] = [
	{
		"rect": Rect2(1560, 315, 200, 145),
		"texture": STALL_GROCERY_TEX,
		"fit": 0.9,
		"y": -2.0,
		"name": "Quán nước",
		"tint": Color(0.5, 0.6, 0.72, 0.66)
	},
	{
		"rect": Rect2(120, 860, 200, 130),
		"texture": STALL_VEGGIE_TEX,
		"fit": 0.88,
		"y": -2.0,
		"name": "Đồ ăn vặt",
		"tint": Color(0.54, 0.69, 0.46, 0.66)
	},
	{
		"rect": Rect2(420, 865, 210, 130),
		"texture": STALL_MEAT_TEX,
		"fit": 0.9,
		"y": -3.0,
		"name": "Đồ khô",
		"tint": Color(0.67, 0.5, 0.42, 0.66)
	},
	{
		"rect": Rect2(720, 870, 210, 125),
		"texture": TEA_SHOP_TEX,
		"fit": 0.88,
		"y": -3.0,
		"name": "Bánh trà",
		"tint": Color(0.48, 0.58, 0.66, 0.66)
	},
	{
		"rect": Rect2(1010, 865, 200, 130),
		"texture": STALL_GROCERY_TEX,
		"fit": 0.88,
		"y": -2.0,
		"name": "Gia dung",
		"tint": Color(0.6, 0.56, 0.72, 0.66)
	},
	{
		"rect": Rect2(1300, 860, 200, 135),
		"texture": STALL_VEGGIE_TEX,
		"fit": 0.88,
		"y": -2.0,
		"name": "Rau củ",
		"tint": Color(0.52, 0.67, 0.44, 0.66)
	},
	{
		"rect": Rect2(1590, 860, 200, 130),
		"texture": TEA_SHOP_TEX,
		"fit": 0.88,
		"y": -2.0,
		"name": "Bánh nóng",
		"tint": Color(0.48, 0.58, 0.66, 0.66)
	}
]


func _ready() -> void:
	_ensure_vietnamese_font_ready()

	var bg_sprite = Sprite2D.new()
	bg_sprite.texture = preload("res://assets/art/hub/hub_background.svg")
	bg_sprite.centered = false
	bg_sprite.z_index = -10
	add_child(bg_sprite)


	_build_colliders()
	_build_visuals()
	set_process(true)
	queue_redraw()


func get_spawn_point() -> Vector2:
	return spawn_point


func get_gate_point() -> Vector2:
	return gate_to_darkworld + Vector2(0, 20)


func get_near_stall(point: Vector2) -> String:
	for stall_name in _stall_rects.keys():
		if is_stall_destroyed(String(stall_name)):
			continue
		var rect: Rect2 = _stall_rects[stall_name] as Rect2
		if rect.grow(50.0).has_point(point):
			return stall_name
	return ""


func get_near_destroyed_stall(point: Vector2) -> String:
	for stall_name in _stall_rects.keys():
		var stall_key: String = String(stall_name)
		if !is_stall_destroyed(stall_key):
			continue
		var rect: Rect2 = _stall_rects[stall_name] as Rect2
		if rect.grow(52.0).has_point(point):
			return stall_key
	return ""


func is_stall_destroyed(stall_name: String) -> bool:
	var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
	if state_variant is Dictionary:
		var state: Dictionary = state_variant as Dictionary
		return bool(state.get("destroyed", false))
	return false


func has_alive_stalls() -> bool:
	for state_variant in _stall_defense_by_name.values():
		if !(state_variant is Dictionary):
			continue
		var state: Dictionary = state_variant as Dictionary
		if !bool(state.get("destroyed", false)):
			return true
	return false


func get_total_combat_stall_count() -> int:
	return _stall_defense_by_name.size()


func get_intact_stall_count() -> int:
	var alive: int = 0
	for state_variant in _stall_defense_by_name.values():
		if !(state_variant is Dictionary):
			continue
		var state: Dictionary = state_variant as Dictionary
		if !bool(state.get("destroyed", false)):
			alive += 1
	return alive


func reset_stall_defense_state() -> void:
	for stall_name_variant in _stall_defense_by_name.keys():
		var stall_name: String = String(stall_name_variant)
		_reset_stall_state(stall_name)


func heal_all_stalls_full() -> void:
	for stall_name_variant in _stall_defense_by_name.keys():
		var stall_name: String = String(stall_name_variant)
		_reset_stall_state(stall_name)


func repair_stall(stall_name: String) -> bool:
	if stall_name.is_empty():
		return false
	if !_stall_defense_by_name.has(stall_name):
		return false
	if !is_stall_destroyed(stall_name):
		return false
	_reset_stall_state(stall_name)
	return true


func set_stall_turn_profile(turn_index: int) -> void:
	_stall_hp_turn_mult = STALL_HP_TURN_TWO_MULT if turn_index >= 2 else STALL_HP_TURN_ONE_MULT
	for stall_name_variant in _stall_defense_by_name.keys():
		var stall_name: String = String(stall_name_variant)
		if is_stall_destroyed(stall_name):
			continue
		_reset_stall_state(stall_name)


func tick_stall_passive_regen(delta: float) -> void:
	if delta <= 0.0:
		return
	for stall_name_variant in _stall_defense_by_name.keys():
		var stall_name: String = String(stall_name_variant)
		var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
		if !(state_variant is Dictionary):
			continue
		var state: Dictionary = state_variant as Dictionary
		if bool(state.get("destroyed", false)):
			continue
		var hp: float = float(state.get("hp", 0.0))
		var max_hp: float = maxf(1.0, float(state.get("max_hp", STALL_HP_BASE)))
		if hp >= max_hp:
			continue
		hp = minf(max_hp, hp + STALL_WAIT_REGEN_PER_SEC * delta)
		state["hp"] = hp
		_stall_defense_by_name[stall_name] = state
		_update_stall_bar(stall_name)


func get_alive_stall_targets() -> Array[Node2D]:
	var targets: Array[Node2D] = []
	for state_variant in _stall_defense_by_name.values():
		if !(state_variant is Dictionary):
			continue
		var state: Dictionary = state_variant as Dictionary
		if bool(state.get("destroyed", false)):
			continue
		var target: Node2D = state.get("target") as Node2D
		if target != null and is_instance_valid(target):
			targets.append(target)
	return targets


func get_nearest_alive_stall_target(from_position: Vector2) -> Node2D:
	var nearest_target: Node2D
	var nearest_dist_sq: float = INF
	for state_variant in _stall_defense_by_name.values():
		if !(state_variant is Dictionary):
			continue
		var state: Dictionary = state_variant as Dictionary
		if bool(state.get("destroyed", false)):
			continue
		var target: Node2D = state.get("target") as Node2D
		if target == null or !is_instance_valid(target):
			continue
		var dist_sq: float = from_position.distance_squared_to(target.global_position)
		if dist_sq < nearest_dist_sq:
			nearest_dist_sq = dist_sq
			nearest_target = target
	return nearest_target


func damage_stall_target(target: Node2D, amount: float) -> bool:
	if target == null or !is_instance_valid(target):
		return false
	var stall_name: String = String(_stall_target_to_name.get(target.get_instance_id(), ""))
	if stall_name.is_empty():
		return false
	return _damage_stall_by_name(stall_name, amount)


func get_near_npc_dialog_data(point: Vector2) -> Dictionary:
	if _npc_root == null:
		return {}

	var nearest_npc: HubNpc
	var nearest_dist: float = 86.0
	for child in _npc_root.get_children():
		if child is HubNpc:
			var npc := child as HubNpc
			var dist: float = npc.global_position.distance_to(point)
			if dist < nearest_dist:
				nearest_dist = dist
				nearest_npc = npc

	if nearest_npc == null:
		return {}

	var dialog_variant: Variant = _npc_dialog_by_id.get(nearest_npc.get_instance_id(), {})
	if dialog_variant is Dictionary:
		var dialog_data: Dictionary = dialog_variant as Dictionary
		var lines_variant: Variant = dialog_data.get("lines", [])
		if lines_variant is Array and (lines_variant as Array).size() > 0:
			var lines: Array = lines_variant as Array
			var index: int = randi() % lines.size()
			return {
				"name": String(dialog_data.get("name", "Người dân chợ")),
				"role": String(dialog_data.get("role", "citizen")),
				"line": String(lines[index])
			}

	return {}


func get_near_npc_dialog(point: Vector2) -> String:
	var data: Dictionary = get_near_npc_dialog_data(point)
	if data.is_empty():
		return ""
	return String(data.get("line", ""))


func get_near_npc_dialog_data_with_context(point: Vector2, context: Dictionary) -> Dictionary:
	var base_data: Dictionary = get_near_npc_dialog_data(point)
	if base_data.is_empty():
		return {}

	var role: String = String(base_data.get("role", "citizen"))
	var contextual_line: String = _pick_contextual_line(role, context)
	if contextual_line == "":
		return base_data

	base_data["line"] = contextual_line
	return base_data


func _pick_contextual_line(role: String, context: Dictionary) -> String:
	var money: int = int(context.get("money", 0))
	var smoke_tier: int = int(context.get("smoke_tier", 1))
	var armor_level: int = int(context.get("armor_level", 0))
	var backpack_level: int = int(context.get("backpack_level", 1))

	match role:
		"butcher":
			if money >= 120:
				return "Mang nhiều tiền thế kia thì cẩn thận đó, lỡ là bị cướp mất nửa run!"
			if money >= 300:
				return "Vậy là biết cách farm rồi đó, giờ nâng cấp dao phay cho lên đời nhanh."
		"veggie":
			if money < 45:
				return "Còn thiếu ít tiền nữa là mua được gói ớt ngon, đánh sẽ rất đã tay."
			if smoke_tier >= 4:
				return "Khói cấp cao kết hợp ớt bột là đám đông không kịp trở tay."
		"tea":
			if smoke_tier >= 5:
				return "Điếu cày huyền thoại rồi! Hút khỏi chê."
			if money >= 90:
				return "Tiền đang mang nhiều lắm đó, bị dằn ngược là tiếc lắm."
		"shop":
			if backpack_level >= 3:
				return "Ba lô cấp 3 giúp giảm mất tiền khi chết, tâm lý vào map sẽ dễ thở hơn."
			if armor_level >= 3:
				return "Giáp cấp cao rồi, giờ tập trung vào sát thương để kết liễu nhanh."
		"citizen":
			if money >= 140:
				return "Nhìn túi tiền là thấy áp lực rồi đó, lùi đúng lúc mới là cao thủ."
			if money >= 250:
				return "Bạn đã biết cách sống sót rồi, giờ đến lúc chọn boss khó hơn để đột phá."

	return ""


func set_collision_enabled(enabled: bool) -> void:
	if _collision_root == null:
		return
	for body in _collision_root.get_children():
		for shape_node in body.get_children():
			if shape_node is CollisionShape2D:
				(shape_node as CollisionShape2D).disabled = !enabled


func set_gate_prompt_visible(visible: bool) -> void:
	_show_gate_prompt = false


func _build_colliders() -> void:
	if _collision_root == null:
		_collision_root = Node2D.new()
		_collision_root.name = "Collision"
		add_child(_collision_root)

	for child in _collision_root.get_children():
		child.queue_free()

	var wall := 48.0
	_add_wall(Rect2(-wall, -wall, world_size.x + wall * 2.0, wall))
	_add_wall(Rect2(-wall, world_size.y, world_size.x + wall * 2.0, wall))
	_add_wall(Rect2(-wall, 0.0, wall, world_size.y))
	_add_wall(Rect2(world_size.x, 0.0, wall, world_size.y))

	for rect in _stall_rects.values():
		_add_wall(rect as Rect2)

	for pond_rect in _pond_rects:
		_add_wall((pond_rect as Rect2).grow(-4.0))

	for p in PARK_TREE_BIG_POINTS:
		_add_wall(Rect2(p.x - 56.0, p.y - 74.0, 112.0, 92.0))

	for p in PARK_TREE_SMALL_POINTS:
		_add_wall(Rect2(p.x - 44.0, p.y - 62.0, 88.0, 78.0))

	for p in PARK_BENCH_POSITIONS:
		_add_wall(Rect2(p.x + 10.0, p.y + 36.0, 96.0, 22.0))

	# Fence barrier with one plain opening to access the upper park.
	var fence_y: float = 328.0
	var fence_h: float = 52.0
	var gate_x: float = 415.0
	var gate_w: float = 80.0
	_add_wall(Rect2(0.0, fence_y, gate_x, fence_h))
	_add_wall(Rect2(gate_x + gate_w, fence_y, world_size.x - (gate_x + gate_w), fence_h))


func _build_visuals() -> void:
	if _decor_root == null:
		_decor_root = Node2D.new()
		_decor_root.name = "Decor"
		_decor_root.z_index = 5
		add_child(_decor_root)

	if _npc_root == null:
		_npc_root = Node2D.new()
		_npc_root.name = "NPCs"
		_npc_root.z_index = 10
		add_child(_npc_root)

	if _vehicle_root == null:
		_vehicle_root = Node2D.new()
		_vehicle_root.name = "Vehicles"
		_vehicle_root.z_index = 8
		add_child(_vehicle_root)

	if _park_root == null:
		_park_root = Node2D.new()
		_park_root.name = "ParkDecor"
		_park_root.z_index = 2
		add_child(_park_root)

	_clear_children(_decor_root)
	_clear_children(_park_root)
	_clear_children(_vehicle_root)
	_clear_children(_npc_root)
	_motorbikes.clear()
	_ducks.clear()
	_vehicle_damage_cooldown = 0.0
	_npc_dialog_by_id.clear()
	_npc_by_role.clear()
	_clear_npc_bubbles()
	_park_bench_seats.clear()
	_ambient_monologue_cooldown = randf_range(3.0, 5.0)
	_npc_chat_cooldown = randf_range(8.0, 11.0)
	_npc_panic_active = false
	_npc_panic_states.clear()
	_npc_restore_timer = -1.0
	_stall_defense_by_name.clear()
	_stall_target_to_name.clear()

	_add_modern_rustic_ground_props()

	_add_tree_line([Vector2(120, 180), Vector2(230, 120), Vector2(340, 170), Vector2(460, 130), Vector2(560, 190)], true)
	_add_tree_line([Vector2(1700, 140), Vector2(1820, 190), Vector2(1950, 150), Vector2(2080, 210)], true)
	_add_tree_line(PARK_TREE_BIG_POINTS, true)
	_add_tree_line([Vector2(690, 160), Vector2(790, 118), Vector2(910, 170), Vector2(1010, 120)], false)
	_add_tree_line(PARK_TREE_SMALL_POINTS, false)
	_add_tree_line([Vector2(1120, 150), Vector2(1210, 124), Vector2(1310, 160), Vector2(1410, 122), Vector2(1510, 150)], false)
	_add_grass_patch(Vector2(650, 560), Vector2(180, 100))
	_add_grass_patch(Vector2(1020, 520), Vector2(220, 120))
	_add_grass_patch(Vector2(1460, 650), Vector2(180, 110))
	_add_grass_patch(Vector2(470, 850), Vector2(170, 90))
	_add_grass_patch(Vector2(1870, 830), Vector2(200, 110))
	_add_grass_patch(Vector2(820, 260), Vector2(190, 120))
	_add_grass_patch(Vector2(1500, 1110), Vector2(220, 140))
	_add_grass_patch(Vector2(300, 1000), Vector2(160, 110))

	_add_stall_image("sap_thit", STALL_MEAT_TEX, 1.12, 0.0)
	_add_stall_image("sap_rau", STALL_VEGGIE_TEX, 1.12, 0.0)
	_add_stall_image("quan_tra", TEA_SHOP_TEX, 1.0, 0.0)
	_add_stall_image("tap_hoa", STALL_GROCERY_TEX, 1.12, 0.0)
	_add_upper_market_fillers()
	_add_park_zone()
	_spawn_pond_ducks()
	_add_darkworld_gate_visual()
	_spawn_motorbikes()

	var butcher_npc: HubNpc = _spawn_npc("Anh Hàng Thịt", "butcher", NPC_VENDOR_TEX, Vector2(300, 500), 6.0, 0.62, [
		"Sạp thịt hôm nay có dao phay mới, nâng cấp là chặt rất phê!",
		"Đổi mặt dao đi, vào Địa bàn băng đảng dùng combo 3 hit là tê giác.",
		"Con chó vàng nhà bạn nhìn cũng chiến ghê."
	])
	var veggie_npc: HubNpc = _spawn_npc("Chị Sạp Rau", "veggie", NPC_FEMALE_VENDOR_TEX, Vector2(640, 500), 6.0, 0.65, [
		"Ớt hiểm này cay xuyên giáp, dùng đúng lúc là kết map nhanh.",
		"Ớt bột pha vào dao phay, đánh là để lại vết bỏng.",
		"Dân đi chợ chiều mà không có ớt thì thiếu lửa lắm."
	])
	var tea_npc: HubNpc = _spawn_npc("Cô Tuấn Trà Đá", "tea", NPC_FEMALE_TEA_TEX, Vector2(995, 495), 9.0, 0.58, [
		"Uống trà đá rồi mới vào Địa bàn băng đảng, tinh thần phải thật lạnh.",
		"Điếu cày cấp cao khói nổ rộng, địch sẽ loạn nhịp ngay.",
		"Thấy con đường kia không? Lúc nguy cấp thì rút về đúng lúc."
	])
	var shop_npc: HubNpc = _spawn_npc("Cô Tạp Hóa", "shop", NPC_CUSTOMER_TEX, Vector2(1355, 498), 10.0, 0.66, [
		"Tạp hóa có mũ, giáp, ba lô... sống dai là nhờ đó!",
		"Càng mang nhiều tiền càng run tay, nâng cấp ba lô cho an toàn.",
		"Vô Địa bàn băng đảng thì đánh nhanh rút gọn, đừng chậm chạp."
	])

	_spawn_park_npcs()
	_spawn_park_animals()
	_setup_npc_chat_pairs([butcher_npc, veggie_npc, tea_npc, shop_npc])


func _clear_children(node: Node) -> void:
	for child in node.get_children():
		child.queue_free()


func _add_tree_line(points: Array[Vector2], big_tree: bool) -> void:
	for point in points:
		var tree := Sprite2D.new()
		tree.texture = TREE_BIG_TEX if big_tree else TREE_SMALL_TEX
		tree.global_position = point
		if !big_tree:
			var scale_jitter: float = randf_range(0.88, 1.12)
			tree.scale = Vector2.ONE * scale_jitter
		else:
			var big_jitter: float = randf_range(0.92, 1.08)
			tree.scale = Vector2.ONE * big_jitter
		tree.z_index = 1
		_decor_root.add_child(tree)


func _add_modern_rustic_ground_props() -> void:
	pass

func _add_road_sign(position: Vector2, text: String) -> void:
	var board := ColorRect.new()
	board.position = position
	board.size = Vector2(110, 28)
	board.color = Color(0.22, 0.38, 0.5, 0.75)
	board.z_index = 2
	_decor_root.add_child(board)

	var label := Label.new()
	label.position = position + Vector2(12, 5)
	label.text = text
	_apply_vi_label_style(label, 14, Color(0.97, 0.97, 0.95), Color(0.08, 0.1, 0.12, 0.95), 1)
	label.z_index = 3
	_decor_root.add_child(label)


func _add_upper_market_fillers() -> void:
	_add_market_prop_sprite(MARKET_CART_TEX, Vector2(1880, 460), 0.84, 3)
	_add_market_prop_sprite(MARKET_KIOSK_TEX, Vector2(2120, 450), 0.68, 3)
	_add_market_prop_sprite(MARKET_CART_TEX, Vector2(1700, 470), 0.86, 3)
	_add_market_prop_sprite(MARKET_KIOSK_TEX, Vector2(1520, 445), 0.78, 3)


func _add_market_prop_sprite(texture: Texture2D, position: Vector2, scale_factor: float, z_layer: int) -> void:
	var sprite := Sprite2D.new()
	sprite.texture = texture
	sprite.global_position = position
	sprite.scale = Vector2.ONE * scale_factor
	sprite.z_index = z_layer
	_decor_root.add_child(sprite)


func _add_park_zone() -> void:
	var pond_rect: Rect2 = _pond_rects[0]
	var pond := Sprite2D.new()
	pond.texture = PARK_POND_TEX
	pond.centered = false
	pond.global_position = pond_rect.position
	pond.scale = Vector2(pond_rect.size.x / 420.0, pond_rect.size.y / 190.0)
	pond.z_index = 1
	_park_root.add_child(pond)

	for bench_pos in PARK_BENCH_POSITIONS:
		_add_park_bench(bench_pos)

	_add_grass_patch(Vector2(520, 1120), Vector2(230, 120))
	_add_grass_patch(Vector2(980, 1140), Vector2(210, 110))
	_add_grass_patch(Vector2(1380, 1120), Vector2(260, 130))
	_add_grass_patch(Vector2(1860, 1110), Vector2(240, 120))


func _add_park_bench(position: Vector2) -> void:
	var bench := Sprite2D.new()
	bench.texture = PARK_BENCH_TEX
	bench.centered = false
	bench.global_position = position
	bench.scale = Vector2(0.9, 0.9)
	bench.z_index = 2
	_park_root.add_child(bench)

	_park_bench_seats.append(position + Vector2(42, 28))
	_park_bench_seats.append(position + Vector2(82, 28))


func _spawn_park_npcs() -> void:
	_spawn_park_npc(
		"Tuấn Phố",
		"park_customer",
		NPC_CUSTOMER_SHEET_TEX,
		Vector2(430, 1088),
		145.0,
		0.44,
		1.0,
		[
			"Chiều nay mình tập cardio, đi bộ 3 vòng công viên rồi mới về.",
			"Chỗ ở đây mát mẻ, tôi hay ngồi ghế nghe nhạc cho tĩnh tâm.",
			"Cẩn thận xe máy dưới đường nhé, giờ tan chợ thường rất đông."
		],
		true,
		4,
		7.2
	)
	_spawn_park_npc(
		"Linh Chi",
		"park_citizen_a",
		NPC_FEMALE_CITIZEN_SHEET_TEX,
		Vector2(690, 1102),
		128.0,
		0.36,
		1.0,
		[
			"Tôi mang theo sách nhỏ, thấy trời đẹp là ngồi đọc một lúc.",
			"Mấy bữa nay công viên đẹp quá, chụp ảnh nào cũng lên màu xinh.",
			"Băng ghế này là chỗ ruột của tôi mỗi chiều."
		],
		true,
		4,
		6.6
	)
	_spawn_park_npc(
		"Chú Bảy Chợ",
		"park_vendor",
		NPC_VENDOR_SHEET_TEX,
		Vector2(1540, 1088),
		150.0,
		0.46,
		1.0,
		[
			"Ai muốn ăn vặt thì ghé tui, bán xong là tôi đi dạo bộ ngay.",
			"Làm chợ cả ngày nên tôi thích đi nhìn người ta tâm sự ở công viên.",
			"Chiều nay chẳng ai buồn được lâu, gió mát là thấy nhẹ lòng."
		],
		false,
		4,
		7.0
	)
	_spawn_park_npc(
		"Thảo Nhi",
		"park_citizen_b",
		NPC_FEMALE_CITIZEN_SHEET_TEX,
		Vector2(1730, 1098),
		138.0,
		0.38,
		1.0,
		[
			"Tôi thích tâm sự nho nhỏ ở ghế đá, thấy sẽ lòng người.",
			"Mỗi khi mệt, tôi ra đây hít thở sâu rồi đi tiếp.",
			"Nhìn đèn đường phía dưới cũng là một kiểu thú vị."
		],
		true,
		4,
		6.8
	)
	_spawn_park_npc(
		"Ông Sáu",
		"park_oldman",
		NPC_OLDMAN_SHEET_TEX,
		Vector2(1120, 870),
		110.0,
		0.25,
		1.0,
		[
			"Mỗi chiều tôi ra đây đi bộ chậm chậm cho khỏe xương khớp.",
			"Nghe tiếng chợ xa xa là nhớ bao kỷ niệm xưa.",
			"Ngày nào cũng gặp mấy đứa trẻ cười đùa là thấy vui."
		],
		true,
		4,
		5.7
	)


func _spawn_park_animals() -> void:
	_spawn_park_npc("Cún Nâu", "park_dog", DOG_PARK_SHEET_TEX, Vector2(520, 1110), 190.0, 0.62, 1.0, ["Gâu gâu!", "Em thích chạy vòng quanh công viên!"], false, 4, 8.0)
	_spawn_park_npc("Mực Mun", "park_dog", DOG_PARK_SHEET_TEX, Vector2(1620, 1114), 175.0, 0.58, 1.0, ["Gâu!", "Chỗ này nhiều mùi vui lắm!"], false, 4, 8.2)
	_spawn_park_npc("Mèo Xám", "park_cat", CAT_PARK_SHEET_TEX, Vector2(700, 1160), 170.0, 0.52, 1.0, ["Meo meo...", "Tôi đang tìm góc nắng đẹp nhất."], false, 4, 7.5)
	_spawn_park_npc("Mèo Bông", "park_cat", CAT_PARK_SHEET_TEX, Vector2(1860, 1120), 155.0, 0.5, 1.0, ["Rừ rừ...", "Đừng làm ồn, tôi đang thư giãn."], false, 4, 7.7)
	_spawn_park_npc("Sẻ Nhỏ", "park_bird", BIRD_PARK_SHEET_TEX, Vector2(720, 1020), 140.0, 0.72, 1.0, ["Chíp chíp!", "Bay một vòng rồi về đậu cạnh ghế."], false, 4, 9.0)
	_spawn_park_npc("Sẻ Nâu", "park_bird", BIRD_PARK_SHEET_TEX, Vector2(1510, 1010), 135.0, 0.74, 1.0, ["Chíp!", "Gió chiều nay thích hợp để bay luôn."], false, 4, 9.2)


func _spawn_park_npc(
	npc_name: String,
	role: String,
	texture: Texture2D,
	position: Vector2,
	radius: float,
	speed: float,
	visual_scale: float,
	lines: Array[String],
	allow_seating: bool = true,
	frame_count: int = 4,
	anim_fps: float = 6.0
) -> void:
	var npc := HUB_NPC_SCENE.instantiate() as HubNpc
	npc.global_position = position
	npc.wander_radius = radius
	npc.wander_speed = speed
	npc.set_blocked_areas(_pond_rects)
	_npc_root.add_child(npc)

	if texture != null and texture.resource_path.ends_with("_sheet.png"):
		npc.set_animation_sheet(texture, frame_count, anim_fps)
	else:
		npc.set_static_texture(texture)

	var sprite := npc.get_node_or_null("Sprite2D") as Sprite2D
	if sprite != null:
		sprite.scale *= visual_scale

	_npc_dialog_by_id[npc.get_instance_id()] = {
		"name": npc_name,
		"role": role,
		"lines": lines
	}
	_register_npc_role(npc, role)

	if allow_seating:
		npc.set_seat_points(_park_bench_seats)


func _spawn_seated_npc(npc_name: String, role: String, texture: Texture2D, position: Vector2, lines: Array[String]) -> void:
	var seated_npc: HubNpc = _spawn_npc(npc_name, role, texture, position, 0.0, 0.0, lines)
	seated_npc.set_seated(true, Vector2(0, 10))


func _spawn_pond_ducks() -> void:
	var pond_center := _pond_rects[0].get_center()
	_add_duck_swimmer(pond_center + Vector2(-95, -20), 92.0, 34.0, 1.0)
	_add_duck_swimmer(pond_center + Vector2(18, 12), 78.0, 30.0, 1.2)
	_add_bird_swimmer(pond_center + Vector2(104, -8), 64.0, 24.0, 1.35)
	_add_bird_swimmer(pond_center + Vector2(-24, 26), 58.0, 22.0, 1.28)


func _add_duck_swimmer(center: Vector2, radius_x: float, radius_y: float, speed: float) -> void:
	var duck := Sprite2D.new()
	duck.texture = DUCK_POND_TEX
	duck.global_position = center
	duck.scale = Vector2.ONE * 0.52
	duck.z_index = 2
	_park_root.add_child(duck)

	var ripple_a := Sprite2D.new()
	ripple_a.texture = WATER_RIPPLE_TEX
	ripple_a.global_position = center + Vector2(0, 8)
	ripple_a.scale = Vector2.ONE * 0.34
	ripple_a.modulate = Color(1.0, 1.0, 1.0, 0.36)
	ripple_a.z_index = 1
	_park_root.add_child(ripple_a)

	var ripple_b := Sprite2D.new()
	ripple_b.texture = WATER_RIPPLE_TEX
	ripple_b.global_position = center + Vector2(0, 8)
	ripple_b.scale = Vector2.ONE * 0.27
	ripple_b.modulate = Color(1.0, 1.0, 1.0, 0.28)
	ripple_b.z_index = 1
	_park_root.add_child(ripple_b)

	_ducks.append({
		"sprite": duck,
		"ripple_a": ripple_a,
		"ripple_b": ripple_b,
		"center": center,
		"rx": radius_x,
		"ry": radius_y,
		"speed": speed,
		"phase": randf() * TAU
	})


func _add_bird_swimmer(center: Vector2, radius_x: float, radius_y: float, speed: float) -> void:
	var bird := Sprite2D.new()
	bird.texture = BIRD_PARK_TEX
	bird.global_position = center
	bird.scale = Vector2.ONE * 0.52
	bird.z_index = 2
	_park_root.add_child(bird)

	var ripple_a := Sprite2D.new()
	ripple_a.texture = WATER_RIPPLE_TEX
	ripple_a.global_position = center + Vector2(0, 8)
	ripple_a.scale = Vector2.ONE * 0.30
	ripple_a.modulate = Color(1.0, 1.0, 1.0, 0.34)
	ripple_a.z_index = 1
	_park_root.add_child(ripple_a)

	var ripple_b := Sprite2D.new()
	ripple_b.texture = WATER_RIPPLE_TEX
	ripple_b.global_position = center + Vector2(0, 8)
	ripple_b.scale = Vector2.ONE * 0.24
	ripple_b.modulate = Color(1.0, 1.0, 1.0, 0.24)
	ripple_b.z_index = 1
	_park_root.add_child(ripple_b)

	_ducks.append({
		"sprite": bird,
		"ripple_a": ripple_a,
		"ripple_b": ripple_b,
		"center": center,
		"rx": radius_x,
		"ry": radius_y,
		"speed": speed,
		"phase": randf() * TAU
	})


func _spawn_motorbikes() -> void:
	# Two dedicated lanes: top lane goes left -> right, bottom lane goes right -> left.
	_add_motorbike_actor(MOTORBIKE_RED_SCENE.instantiate(), Vector2(180, ROAD_LANE_TOP_Y), 1.0, 156.0, Vector2(106, 48))
	_add_motorbike_actor(MOTORBIKE_BLUE_SCENE.instantiate(), Vector2(980, ROAD_LANE_TOP_Y), 1.0, 142.0, Vector2(106, 48))
	_add_motorbike_actor(MOTORBIKE_BLUE_SCENE.instantiate(), Vector2(1900, ROAD_LANE_BOTTOM_Y), -1.0, 132.0, Vector2(106, 48))
	_add_motorbike_actor(MOTORBIKE_RED_SCENE.instantiate(), Vector2(1160, ROAD_LANE_BOTTOM_Y), -1.0, 148.0, Vector2(106, 48))


func _add_motorbike_sprite(texture: Texture2D, start_pos: Vector2, dir: float, speed: float) -> void:
	var bike := Sprite2D.new()
	bike.texture = texture
	_add_motorbike_actor(bike, start_pos, dir, speed, texture.get_size())


func _add_motorbike_actor(bike: Node2D, start_pos: Vector2, dir: float, speed: float, hitbox_size: Vector2) -> void:
	if bike == null:
		return
	bike.global_position = start_pos
	bike.scale = Vector2(0.72 * dir, 0.72)
	bike.z_index = 2
	_vehicle_root.add_child(bike)
	if bike.has_method("set_drive_motion"):
		bike.call("set_drive_motion", speed * dir)

	_motorbikes.append({
		"node": bike,
		"speed": speed * dir,
		"min_x": -130.0,
		"max_x": world_size.x + 130.0,
		"dir": dir,
		"hitbox_size": hitbox_size
	})


func _process(delta: float) -> void:
	_vehicle_damage_cooldown = maxf(0.0, _vehicle_damage_cooldown - delta)
	_update_npc_panic_state(delta)
	_update_ducks(delta)
	_update_npc_ambient_dialog(delta)
	_update_npc_bubbles(delta)

	if _motorbikes.is_empty():
		return

	for bike_data in _motorbikes:
		var bike: Node2D = bike_data["node"] as Node2D
		if bike == null:
			continue

		bike.global_position.x += float(bike_data["speed"]) * delta
		var min_x: float = float(bike_data["min_x"])
		var max_x: float = float(bike_data["max_x"])
		var dir: float = float(bike_data["dir"])

		if dir > 0.0 and bike.global_position.x > max_x:
			bike.global_position.x = min_x
		elif dir < 0.0 and bike.global_position.x < min_x:
			bike.global_position.x = max_x


func _update_ducks(delta: float) -> void:
	if _ducks.is_empty():
		return

	for duck_data in _ducks:
		var sprite: Sprite2D = duck_data.get("sprite") as Sprite2D
		if sprite == null:
			continue
		var ripple_a: Sprite2D = duck_data.get("ripple_a") as Sprite2D
		var ripple_b: Sprite2D = duck_data.get("ripple_b") as Sprite2D

		var phase: float = float(duck_data.get("phase", 0.0)) + delta * float(duck_data.get("speed", 1.0))
		duck_data["phase"] = phase

		var center: Vector2 = duck_data.get("center") as Vector2
		var rx: float = float(duck_data.get("rx", 30.0))
		var ry: float = float(duck_data.get("ry", 12.0))
		sprite.global_position = center + Vector2(cos(phase) * rx, sin(phase * 1.22) * ry)
		sprite.flip_h = cos(phase) < 0.0

		if ripple_a != null:
			ripple_a.global_position = sprite.global_position + Vector2(0, 10)
			ripple_a.scale = Vector2.ONE * (0.30 + 0.06 * sin(phase * 2.0))
			ripple_a.modulate.a = 0.26 + 0.16 * (0.5 + 0.5 * sin(phase * 1.6))

		if ripple_b != null:
			ripple_b.global_position = sprite.global_position + Vector2(0, 10)
			ripple_b.scale = Vector2.ONE * (0.24 + 0.06 * sin(phase * 2.0 + 1.3))
			ripple_b.modulate.a = 0.18 + 0.14 * (0.5 + 0.5 * sin(phase * 1.8 + 0.9))


func apply_vehicle_damage_to_player(player: DeskversePlayer) -> bool:
	if player == null or _motorbikes.is_empty():
		return false
	if _vehicle_damage_cooldown > 0.0:
		return false

	for bike_data in _motorbikes:
		var bike: Node2D = bike_data.get("node") as Node2D
		if bike == null:
			continue

		var hitbox_size: Vector2 = bike_data.get("hitbox_size", Vector2(110, 52))
		var scaled_hitbox: Vector2 = hitbox_size * bike.scale.abs()
		var bike_hitbox := Rect2(bike.global_position - scaled_hitbox * 0.5, scaled_hitbox)
		var player_hitbox := Rect2(player.global_position - Vector2(16, 16), Vector2(32, 32))
		if bike_hitbox.intersects(player_hitbox):
			player.take_damage(10.0)
			_vehicle_damage_cooldown = 0.45
			return true

	return false


func start_npc_emergency_evacuation(reason: String = "") -> void:
	if _npc_root == null:
		return
	if _npc_panic_active:
		return

	_npc_panic_active = true
	_npc_restore_timer = -1.0
	_clear_npc_bubbles()
	_npc_panic_states.clear()

	for child in _npc_root.get_children():
		if !(child is HubNpc):
			continue
		var npc := child as HubNpc
		if npc == null or !is_instance_valid(npc):
			continue

		var run_target: Vector2 = _pick_emergency_exit_for_npc(npc.global_position)
		var panic_speed: float = NPC_PANIC_RUN_SPEED * randf_range(0.9, 1.06)
		_show_npc_bubble(npc, "Awwwwwwwwwwwww", 1.35, Color(1.0, 0.9, 0.86, 1.0))
		npc.set_process(false)
		npc.set_seated(false)
		_npc_panic_states.append({
			"npc": npc,
			"origin": npc.global_position,
			"exit": run_target,
			"speed": panic_speed,
			"radius": npc.wander_radius,
			"wander_speed": npc.wander_speed,
			"hidden": false
		})


func end_npc_emergency_evacuation(restore_delay: float = 0.5) -> void:
	if _npc_panic_states.is_empty():
		_npc_panic_active = false
		_npc_restore_timer = -1.0
		return
	_npc_panic_active = false
	_npc_restore_timer = maxf(0.05, restore_delay)


func _update_npc_panic_state(delta: float) -> void:
	if _npc_panic_active:
		for i in _npc_panic_states.size():
			var state: Dictionary = _npc_panic_states[i]
			var npc: HubNpc = state.get("npc") as HubNpc
			if npc == null or !is_instance_valid(npc):
				continue
			if bool(state.get("hidden", false)):
				continue

			var exit_pos: Vector2 = state.get("exit", npc.global_position) as Vector2
			var speed: float = float(state.get("speed", NPC_PANIC_RUN_SPEED))
			npc.global_position = npc.global_position.move_toward(exit_pos, speed * delta)

			var sprite := npc.get_node_or_null("Sprite2D") as Sprite2D
			if sprite != null:
				sprite.flip_h = (exit_pos.x - npc.global_position.x) < 0.0

			if npc.global_position.distance_to(exit_pos) <= 8.0:
				npc.visible = false
				state["hidden"] = true
				_npc_panic_states[i] = state

	if _npc_restore_timer >= 0.0:
		_npc_restore_timer = maxf(0.0, _npc_restore_timer - delta)
		if _npc_restore_timer <= 0.0:
			_restore_npcs_after_panic()


func _restore_npcs_after_panic() -> void:
	_clear_npc_bubbles()
	for i in _npc_panic_states.size():
		var state: Dictionary = _npc_panic_states[i]
		var npc: HubNpc = state.get("npc") as HubNpc
		if npc == null or !is_instance_valid(npc):
			continue

		var origin: Vector2 = state.get("origin", npc.global_position) as Vector2
		var exit_pos: Vector2 = state.get("exit", origin) as Vector2
		npc.visible = true
		npc.set_process(false)
		npc.global_position = exit_pos
		npc.wander_radius = float(state.get("radius", npc.wander_radius))
		npc.wander_speed = float(state.get("wander_speed", npc.wander_speed))

		var tw := create_tween()
		tw.set_trans(Tween.TRANS_QUAD)
		tw.set_ease(Tween.EASE_OUT)
		tw.tween_interval(float(i) * NPC_PANIC_RESTORE_STAGGER)
		tw.tween_property(npc, "global_position", origin, randf_range(0.72, 1.2))
		tw.tween_callback(func() -> void:
			if npc == null or !is_instance_valid(npc):
				return
			npc.set_process(true)
			_show_npc_bubble(npc, "Yeeeeeeeeee", 1.6, Color(0.86, 1.0, 0.9, 1.0))
		)

	_npc_restore_timer = -1.0
	_npc_panic_states.clear()


func _pick_emergency_exit_for_npc(origin: Vector2) -> Vector2:
	var exits: Array[Vector2] = [
		Vector2(-120.0, 640.0),
		Vector2(world_size.x + 120.0, 640.0),
		Vector2(360.0, -120.0),
		Vector2(1840.0, -120.0),
		Vector2(300.0, world_size.y + 120.0),
		Vector2(1880.0, world_size.y + 120.0)
	]
	var best_exit: Vector2 = exits[0]
	var best_dist: float = origin.distance_to(best_exit)
	for e in exits:
		var d: float = origin.distance_to(e)
		if d < best_dist:
			best_dist = d
			best_exit = e
	return best_exit


func _add_rustic_detail_clusters() -> void:
	_add_crate_cluster(Vector2(430, 470))
	_add_crate_cluster(Vector2(1020, 1160))
	_add_crate_cluster(Vector2(1540, 470))
	_add_crate_cluster(Vector2(1860, 1120))


func _add_crate_cluster(origin: Vector2) -> void:
	for i in 3:
		var crate := ColorRect.new()
		crate.position = origin + Vector2(float(i) * 26.0, float((i + 1) % 2) * 8.0)
		crate.size = Vector2(22, 18)
		crate.color = Color(0.58, 0.4, 0.24, 0.85)
		crate.z_index = 2
		_decor_root.add_child(crate)

		var line := ColorRect.new()
		line.position = crate.position + Vector2(2, 8)
		line.size = Vector2(18, 2)
		line.color = Color(0.72, 0.52, 0.32, 0.8)
		line.z_index = 3
		_decor_root.add_child(line)


func _add_extra_market_stalls() -> void:
	for data in _extra_stall_data:
		var rect: Rect2 = data["rect"] as Rect2
		var texture: Texture2D = data["texture"] as Texture2D
		var fit_ratio: float = float(data["fit"])
		var y_offset: float = float(data["y"])
		var name: String = String(data["name"])
		_add_static_stall_image(rect, texture, fit_ratio, y_offset, name)


func _add_static_stall_image(rect: Rect2, texture: Texture2D, fit_ratio: float, y_offset: float, title: String) -> void:
	var texture_size: Vector2 = texture.get_size()
	if texture_size.x <= 0.0 or texture_size.y <= 0.0:
		return

	var target_size := Vector2(rect.size.x * fit_ratio, rect.size.y * fit_ratio)
	var scale_factor: float = minf(target_size.x / texture_size.x, target_size.y / texture_size.y)

	var sprite := Sprite2D.new()
	sprite.texture = texture
	sprite.global_position = rect.get_center() + Vector2(0, y_offset)
	sprite.scale = Vector2.ONE * scale_factor
	sprite.z_index = 3
	_decor_root.add_child(sprite)
	_add_stall_nameplate(sprite.global_position + Vector2(0, -48), title, 4)


func _add_grass_patch(center: Vector2, size: Vector2) -> void:
	return


func _add_stall_image(stall_name: String, texture: Texture2D, fit_ratio: float, y_offset: float) -> void:
	var rect: Rect2 = _stall_rects[stall_name] as Rect2
	var texture_size: Vector2 = texture.get_size()
	if texture_size.x <= 0.0 or texture_size.y <= 0.0:
		return

	var target_size := Vector2(rect.size.x * fit_ratio, rect.size.y * fit_ratio)
	if stall_name == "sap_thit":
		target_size.x += 34.0
	if stall_name == "tap_hoa":
		target_size.x += 15.0
		target_size.y += 25.0
	var scale_x: float = target_size.x / texture_size.x
	var scale_y: float = target_size.y / texture_size.y

	var sprite := Sprite2D.new()
	sprite.texture = texture
	sprite.global_position = rect.get_center() + Vector2(0, y_offset)
	sprite.scale = Vector2(scale_x, scale_y)
	sprite.z_index = 3
	_decor_root.add_child(sprite)
	_register_combat_stall(stall_name, rect, sprite)

	match stall_name:
		"sap_thit":
			_add_meat_stall_text(sprite)
		"sap_rau":
			_add_veggie_stall_text(sprite)
		"quan_tra":
			_add_tea_stall_text(sprite)
		"tap_hoa":
			_add_grocery_stall_text(sprite)


func _register_combat_stall(stall_name: String, rect: Rect2, sprite: Sprite2D) -> void:
	if sprite == null or !is_instance_valid(sprite):
		return

	var target := Node2D.new()
	target.name = "%sTarget" % stall_name
	target.global_position = _get_stall_target_position(rect)
	target.z_index = 2
	_decor_root.add_child(target)

	var bar_bg := ColorRect.new()
	bar_bg.size = Vector2(maxf(62.0, rect.size.x * 0.42), 9.0)
	bar_bg.position = _get_stall_bar_position(rect, bar_bg.size)
	bar_bg.color = Color(0.05, 0.06, 0.1, 0.86)
	bar_bg.z_index = 8
	_decor_root.add_child(bar_bg)

	var bar_fill := ColorRect.new()
	bar_fill.position = Vector2(1.0, 1.0)
	bar_fill.size = Vector2(maxf(2.0, bar_bg.size.x - 2.0), maxf(2.0, bar_bg.size.y - 2.0))
	bar_fill.color = Color(0.35, 0.9, 0.44, 0.95)
	bar_bg.add_child(bar_fill)

	var hp_label := Label.new()
	hp_label.size = Vector2(maxf(90.0, rect.size.x * 0.62), 22.0)
	hp_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hp_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hp_label.position = _get_stall_hp_label_position(rect, hp_label.size)
	hp_label.z_index = 9
	_apply_vi_label_style(hp_label, 13, Color(0.96, 0.98, 1.0, 1.0), Color(0.05, 0.06, 0.08, 0.96), 2)
	_decor_root.add_child(hp_label)

	var max_hp: float = (STALL_HP_BASE + rect.size.x * 0.32) * _stall_hp_turn_mult
	var collapsed_texture: Texture2D = _get_stall_collapsed_texture(stall_name)
	_stall_defense_by_name[stall_name] = {
		"rect": rect,
		"max_hp": max_hp,
		"hp": max_hp,
		"destroyed": false,
		"target": target,
		"sprite": sprite,
		"normal_texture": sprite.texture,
		"collapsed_texture": collapsed_texture,
		"bar_bg": bar_bg,
		"bar_fill": bar_fill,
		"hp_label": hp_label
	}
	_stall_target_to_name[target.get_instance_id()] = stall_name


func _get_stall_collapsed_texture(stall_name: String) -> Texture2D:
	match stall_name:
		"sap_thit":
			return STALL_MEAT_COLLAPSED_TEX
		"sap_rau":
			return STALL_VEGGIE_COLLAPSED_TEX
		"quan_tra":
			return TEA_SHOP_COLLAPSED_TEX
		"tap_hoa":
			return STALL_GROCERY_COLLAPSED_TEX
		_:
			return null


func _reset_stall_state(stall_name: String) -> void:
	var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
	if !(state_variant is Dictionary):
		return
	var state: Dictionary = state_variant as Dictionary
	var rect: Rect2 = state.get("rect") as Rect2
	if rect.size == Vector2.ZERO:
		var rect_variant: Variant = _stall_rects.get(stall_name, Rect2())
		if rect_variant is Rect2:
			rect = rect_variant as Rect2
	state["rect"] = rect

	var max_hp: float = (STALL_HP_BASE + rect.size.x * 0.32) * _stall_hp_turn_mult
	state["max_hp"] = max_hp
	state["hp"] = max_hp
	state["destroyed"] = false

	var target: Node2D = state.get("target") as Node2D
	if target == null or !is_instance_valid(target):
		target = Node2D.new()
		target.name = "%sTarget" % stall_name
		target.z_index = 2
		_decor_root.add_child(target)
	state["target"] = target
	target.global_position = _get_stall_target_position(rect)
	_stall_target_to_name[target.get_instance_id()] = stall_name

	var sprite: Sprite2D = state.get("sprite") as Sprite2D
	if sprite != null and is_instance_valid(sprite):
		var normal_texture: Texture2D = state.get("normal_texture") as Texture2D
		if normal_texture != null:
			sprite.texture = normal_texture
		sprite.rotation = 0.0
		sprite.scale.y = absf(sprite.scale.y)
		sprite.modulate = Color(1.0, 1.0, 1.0, 1.0)

	var bar_bg: ColorRect = state.get("bar_bg") as ColorRect
	if bar_bg != null and is_instance_valid(bar_bg):
		bar_bg.position = _get_stall_bar_position(rect, bar_bg.size)

	var hp_label: Label = state.get("hp_label") as Label
	if hp_label != null and is_instance_valid(hp_label):
		hp_label.position = _get_stall_hp_label_position(rect, hp_label.size)

	_update_stall_bar(stall_name)
	_stall_defense_by_name[stall_name] = state


func _get_stall_bar_position(rect: Rect2, bar_size: Vector2) -> Vector2:
	return Vector2(rect.get_center().x - bar_size.x * 0.5, rect.position.y - bar_size.y - 18.0)


func _get_stall_hp_label_position(rect: Rect2, label_size: Vector2) -> Vector2:
	return Vector2(rect.get_center().x - label_size.x * 0.5, rect.position.y - label_size.y - 8.0)


func _get_stall_target_position(rect: Rect2) -> Vector2:
	# Place target in front of the stall collider so enemies can hit from outside.
	return rect.get_center() + Vector2(0.0, rect.size.y * 0.66)


func _damage_stall_by_name(stall_name: String, amount: float) -> bool:
	var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
	if !(state_variant is Dictionary):
		return false
	var state: Dictionary = state_variant as Dictionary
	if bool(state.get("destroyed", false)):
		return false

	var damage: float = maxf(1.0, amount)
	var hp: float = maxf(0.0, float(state.get("hp", 0.0)) - damage)
	state["hp"] = hp
	_stall_defense_by_name[stall_name] = state
	_flash_stall_hit(stall_name)
	_update_stall_bar(stall_name)

	if hp <= 0.0:
		_collapse_stall(stall_name)
		return true
	return false


func _flash_stall_hit(stall_name: String) -> void:
	var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
	if !(state_variant is Dictionary):
		return
	var state: Dictionary = state_variant as Dictionary
	var sprite: Sprite2D = state.get("sprite") as Sprite2D
	if sprite == null or !is_instance_valid(sprite):
		return
	if bool(state.get("destroyed", false)):
		return

	var tween: Tween = create_tween()
	tween.tween_property(sprite, "modulate", Color(1.3, 0.76, 0.76, 1.0), 0.06)
	tween.tween_property(sprite, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.12)


func _update_stall_bar(stall_name: String) -> void:
	var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
	if !(state_variant is Dictionary):
		return
	var state: Dictionary = state_variant as Dictionary
	var bar_bg: ColorRect = state.get("bar_bg") as ColorRect
	var bar_fill: ColorRect = state.get("bar_fill") as ColorRect
	var hp_label: Label = state.get("hp_label") as Label
	if bar_bg == null or bar_fill == null:
		return

	var destroyed: bool = bool(state.get("destroyed", false))
	bar_bg.visible = !destroyed
	if hp_label != null and is_instance_valid(hp_label):
		hp_label.visible = !destroyed
	if destroyed:
		return

	var hp: float = float(state.get("hp", 0.0))
	var max_hp: float = maxf(1.0, float(state.get("max_hp", STALL_HP_BASE)))
	if hp_label != null and is_instance_valid(hp_label):
		hp_label.text = "HP %d/%d" % [int(round(hp)), int(round(max_hp))]
	var ratio: float = clampf(hp / max_hp, 0.0, 1.0)
	var full_w: float = maxf(2.0, bar_bg.size.x - 2.0)
	bar_fill.size.x = maxf(2.0, full_w * ratio)
	if ratio > 0.6:
		bar_fill.color = Color(0.35, 0.9, 0.44, 0.95)
	elif ratio > 0.3:
		bar_fill.color = Color(0.93, 0.76, 0.28, 0.95)
	else:
		bar_fill.color = Color(0.92, 0.28, 0.24, 0.96)


func _collapse_stall(stall_name: String) -> void:
	var state_variant: Variant = _stall_defense_by_name.get(stall_name, {})
	if !(state_variant is Dictionary):
		return
	var state: Dictionary = state_variant as Dictionary
	if bool(state.get("destroyed", false)):
		return

	state["destroyed"] = true
	state["hp"] = 0.0
	var target: Node2D = state.get("target") as Node2D
	if target != null and is_instance_valid(target):
		_stall_target_to_name.erase(target.get_instance_id())
		target.queue_free()
	state["target"] = null

	var sprite: Sprite2D = state.get("sprite") as Sprite2D
	if sprite != null and is_instance_valid(sprite):
		var collapsed_texture: Texture2D = state.get("collapsed_texture") as Texture2D
		if collapsed_texture != null:
			sprite.texture = collapsed_texture
		var collapse_tween: Tween = create_tween()
		collapse_tween.set_trans(Tween.TRANS_BOUNCE)
		collapse_tween.set_ease(Tween.EASE_OUT)
		collapse_tween.tween_property(sprite, "position:y", sprite.position.y + 12.0, 0.15)
		collapse_tween.parallel().tween_property(sprite, "rotation", deg_to_rad(randf_range(-3.0, 3.0)), 0.15)
		collapse_tween.parallel().tween_property(sprite, "modulate", Color(0.85, 0.85, 0.85, 0.9), 0.2)

	_stall_defense_by_name[stall_name] = state
	_update_stall_bar(stall_name)


func _add_meat_stall_text(sprite: Sprite2D) -> void:
	if sprite == null or sprite.texture == null:
		return

	var tex_size: Vector2 = sprite.texture.get_size()
	if tex_size.x <= 0.0 or tex_size.y <= 0.0:
		return

	# Signboard center from SVG (viewBox 800x600): roughly x=400, y=80.
	var sign_center_uv := Vector2(0.5, 80.0 / 600.0)
	var local_offset := Vector2(
		(sign_center_uv.x - 0.5) * tex_size.x * sprite.scale.x,
		(sign_center_uv.y - 0.5) * tex_size.y * sprite.scale.y
	)
	var scale_ref: float = maxf(minf(sprite.scale.x, sprite.scale.y), 0.62)

	var label := Label.new()
	label.text = "SẠP THỊT"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.size = Vector2(220, 52) * scale_ref
	label.position = sprite.global_position + local_offset - label.size * 0.5 + Vector2(0, 1.0 * scale_ref)
	_apply_meat_sign_style(label, maxi(18, int(round(26.0 * scale_ref))))
	label.rotation_degrees = 0.0
	label.z_index = sprite.z_index + 1
	_decor_root.add_child(label)


func _add_veggie_stall_text(sprite: Sprite2D) -> void:
	if sprite == null or sprite.texture == null:
		return

	var tex_size: Vector2 = sprite.texture.get_size()
	if tex_size.x <= 0.0 or tex_size.y <= 0.0:
		return

	# Signboard center from SVG (viewBox 800x600): x=400, y=150.
	var sign_center_uv := Vector2(0.5, 150.0 / 600.0)
	var local_offset := Vector2(
		(sign_center_uv.x - 0.5) * tex_size.x * sprite.scale.x,
		(sign_center_uv.y - 0.5) * tex_size.y * sprite.scale.y
	)
	var scale_ref: float = maxf(minf(sprite.scale.x, sprite.scale.y), 0.62)

	var label := Label.new()
	label.text = "SẠP RAU"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.size = Vector2(210, 52) * scale_ref
	label.position = sprite.global_position + local_offset - label.size * 0.5 + Vector2(0, 3.0 * scale_ref)
	_apply_vi_label_style(label, maxi(17, int(round(24.0 * scale_ref))), Color(0.24, 0.16, 0.1, 1.0), Color(0.97, 0.9, 0.7, 0.98), 2)
	label.z_index = sprite.z_index + 1
	_decor_root.add_child(label)


func _add_tea_stall_text(sprite: Sprite2D) -> void:
	if sprite == null or sprite.texture == null:
		return

	var tex_size: Vector2 = sprite.texture.get_size()
	if tex_size.x <= 0.0 or tex_size.y <= 0.0:
		return

	# Signboard center from SVG (viewBox 800x600): x=400, y=65.
	var sign_center_uv := Vector2(0.5, 65.0 / 600.0)
	var local_offset := Vector2(
		(sign_center_uv.x - 0.5) * tex_size.x * sprite.scale.x,
		(sign_center_uv.y - 0.5) * tex_size.y * sprite.scale.y
	)
	var scale_ref: float = maxf(minf(sprite.scale.x, sprite.scale.y), 0.62)

	var label := Label.new()
	label.text = "TRÀ ĐÁ"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.size = Vector2(250, 52) * scale_ref
	label.position = sprite.global_position + local_offset - label.size * 0.5 + Vector2(0, 2.0 * scale_ref)
	_apply_vi_label_style(label, maxi(16, int(round(24.0 * scale_ref))), Color(0.23, 0.14, 0.08, 1.0), Color(0.95, 0.86, 0.7, 0.98), 2)
	label.z_index = sprite.z_index + 1
	_decor_root.add_child(label)


func _add_grocery_stall_text(sprite: Sprite2D) -> void:
	if sprite == null or sprite.texture == null:
		return

	var tex_size: Vector2 = sprite.texture.get_size()
	if tex_size.x <= 0.0 or tex_size.y <= 0.0:
		return

	# Signboard center from SVG (viewBox 800x600): x=390, y=65.
	var sign_center_uv := Vector2(390.0 / 800.0, 65.0 / 600.0)
	var local_offset := Vector2(
		(sign_center_uv.x - 0.5) * tex_size.x * sprite.scale.x,
		(sign_center_uv.y - 0.5) * tex_size.y * sprite.scale.y
	)
	var scale_ref: float = maxf(minf(sprite.scale.x, sprite.scale.y), 0.62)

	var label := Label.new()
	label.text = "TẠP HÓA"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.size = Vector2(280, 62) * scale_ref
	label.position = sprite.global_position + local_offset - label.size * 0.5 + Vector2(0, 2.0 * scale_ref)
	_apply_vi_label_style(label, maxi(20, int(round(28.0 * scale_ref))), Color(0.12, 0.18, 0.26, 1.0), Color(0.98, 0.98, 0.98, 0.98), 3)
	label.z_index = sprite.z_index + 6
	_decor_root.add_child(label)


func _add_stall_nameplate(center: Vector2, title: String, z_layer: int) -> void:
	var label := Label.new()
	label.position = center + Vector2(-58, -10)
	label.size = Vector2(116, 20)
	label.text = title
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_apply_vi_label_style(label, 13, Color(0.97, 0.96, 0.9), Color(0.08, 0.08, 0.08, 0.95), 2)
	label.z_index = z_layer + 1
	_decor_root.add_child(label)


func _spawn_npc(npc_name: String, role: String, texture: Texture2D, position: Vector2, radius: float, speed: float, lines: Array[String]) -> HubNpc:
	var npc := HUB_NPC_SCENE.instantiate() as HubNpc
	npc.global_position = position
	npc.wander_radius = radius
	npc.wander_speed = speed
	_npc_root.add_child(npc)
	_npc_dialog_by_id[npc.get_instance_id()] = {
		"name": npc_name,
		"role": role,
		"lines": lines
	}

	var sprite := npc.get_node("Sprite2D") as Sprite2D
	if npc.has_method("set_static_texture"):
		npc.call("set_static_texture", texture)
	else:
		sprite.texture = texture
	_register_npc_role(npc, role)
	return npc


func _register_npc_role(npc: HubNpc, role: String) -> void:
	var role_list_variant: Variant = _npc_by_role.get(role, [])
	var role_list: Array = role_list_variant as Array
	role_list.append(npc)
	_npc_by_role[role] = role_list


func _setup_npc_chat_pairs(_key_npcs: Array[HubNpc]) -> void:
	_ambient_monologue_cooldown = randf_range(3.0, 5.0)
	_npc_chat_cooldown = randf_range(8.0, 11.0)


func _update_npc_ambient_dialog(delta: float) -> void:
	_ambient_monologue_cooldown -= delta
	_npc_chat_cooldown -= delta

	if _ambient_monologue_cooldown <= 0.0:
		_emit_random_monologue()
		_ambient_monologue_cooldown = randf_range(4.2, 8.5)

	if _npc_chat_cooldown <= 0.0:
		_emit_random_npc_chat()
		_npc_chat_cooldown = randf_range(9.5, 14.5)


func _emit_random_monologue() -> void:
	var npcs: Array[HubNpc] = _collect_hub_npcs()
	if npcs.is_empty():
		return

	var npc: HubNpc = npcs[randi() % npcs.size()]
	var dialog_variant: Variant = _npc_dialog_by_id.get(npc.get_instance_id(), {})
	var role: String = "citizen"
	if dialog_variant is Dictionary:
		role = String((dialog_variant as Dictionary).get("role", "citizen"))

	var line: String = _pick_fun_monologue(role)
	if line == "":
		return
	_show_npc_bubble(npc, line, 2.9, Color(0.98, 0.99, 1.0, 1.0))


func _pick_fun_monologue(role: String) -> String:
	match role:
		"butcher":
			return [
				"Dao này mà gặp tôi là không có đường lùi nha!",
				"Bánh mì thịt hay đánh quái, tôi đều cần dao thật bén."
			][randi() % 2]
		"veggie":
			return [
				"Ớt này mà cay quá thì đừng uống trà đá lia lịa nhé.",
				"Có ai gọi combo ớt bột + ớt hiểm không nè?"
			][randi() % 2]
		"tea":
			return [
				"Trà đá 10 điểm, tâm trạng lên 100 điểm!",
				"Nhâm nhi chè đá ngồi hóng gió, tối nay đúng là đẹp trời."
			][randi() % 2]
		"shop":
			return [
				"Giáp mũ ba lô đầy đủ, vào map là tự tin ngay.",
				"Mua đúng đồ, đánh đã, về lại mua tiếp!"
			][randi() % 2]
		"park_customer":
			return [
				"Đi bộ vòng này xong tui sẽ ngồi ghế uống nước.",
				"Chỗ này thông thoáng, tập trung để thở dễ hơn nhiều."
			][randi() % 2]
		"park_citizen_a":
			return [
				"Giờ này ngồi ghế đọc sách là hợp lý nhất.",
				"Nhạc nhẹ nhẹ và gió mát, quá đúng bài."
			][randi() % 2]
		"park_vendor":
			return [
				"Bán hết mẹt xôi là tui được đi dạo rồi!",
				"Chợ đông nên công viên mới là chỗ xã hội của tui."
			][randi() % 2]
		"park_citizen_b":
			return [
				"Tôi hay ngồi đây nghe mọi người kể chuyện.",
				"Nay gió mát và đẹp quá, đúng là chiều để thư giãn."
			][randi() % 2]
		"park_oldman":
			return [
				"Đi chậm mà đều là khỏe lâu dài đó con.",
				"Nghe tiếng chim là thấy lòng nhẹ tênh."
			][randi() % 2]
		"park_dog":
			return [
				"Gâu gâu!",
				"Gâu gâu gâu!"
			][randi() % 2]
		"park_cat":
			return [
				"Meo~",
				"Rừ rừ..."
			][randi() % 2]
		"park_bird":
			return [
				"Chíp chíp!",
				"Chíu chíu!"
			][randi() % 2]
		_:
			return [
				"Hôm nay chợ đông vui ghê à.",
				"Chiều mát trời đẹp quá, đúng là ngày để chill.",
				"Đi chợ xong rồi lại ngồi ghế tâm sự tiếp."
			][randi() % 3]


func _emit_random_npc_chat() -> void:
	var chats: Array[Dictionary] = [
		{
			"a": "butcher",
			"b": "veggie",
			"line_a": "Cho tôi ít ớt để ướp thịt đi!",
			"line_b": "Có ngay, nhớ trả thêm một cốc trà đá nha!"
		},
		{
			"a": "tea",
			"b": "shop",
			"line_a": "Này bên tạp hóa còn ba lô xinh không?",
			"line_b": "Còn nhiều, mua xong qua đây tôi mời trà!"
		},
		{
			"a": "park_customer",
			"b": "park_vendor",
			"line_a": "Chú Bảy ơi, hôm nay bán món gì ngon vậy?",
			"line_b": "Có mẹt xôi nóng và bánh rán, chọn món nào cũng hợp!"
		},
		{
			"a": "park_citizen_a",
			"b": "park_citizen_b",
			"line_a": "Này, chút nữa mình ra ghế bên kia chụp tấm hình nhé.",
			"line_b": "Ok, mình ngồi tâm sự xong rồi đi cũng được."
		},
		{
			"a": "park_oldman",
			"b": "park_customer",
			"line_a": "Con đi bộ đều vậy là tốt đó, nhớ giữ sức khỏe nha.",
			"line_b": "Dạ ông, con sẽ nhớ lời dạy!"
		},
		{
			"a": "citizen",
			"b": "citizen",
			"line_a": "Chiều nay gió đẹp quá ta.",
			"line_b": "Ừ, ngồi ghế tám chuyện cho đỡ mệt!"
		}
	]

	var chat: Dictionary = chats[randi() % chats.size()]
	var npc_a: HubNpc = _pick_npc_by_role(String(chat.get("a", "citizen")))
	var npc_b: HubNpc = _pick_npc_by_role(String(chat.get("b", "citizen")))
	if npc_a == null or npc_b == null:
		return
	if npc_a == npc_b:
		var all_npcs: Array[HubNpc] = _collect_hub_npcs()
		if all_npcs.size() < 2:
			return
		npc_b = all_npcs[(all_npcs.find(npc_a) + 1) % all_npcs.size()]

	_show_npc_bubble(npc_a, String(chat.get("line_a", "Này!")), 3.1, Color(1.0, 0.94, 0.86, 1.0))
	_show_npc_bubble(npc_b, String(chat.get("line_b", "Ơi!")), 3.1, Color(0.9, 0.98, 1.0, 1.0))


func _pick_npc_by_role(role: String) -> HubNpc:
	var role_list_variant: Variant = _npc_by_role.get(role, [])
	if !(role_list_variant is Array):
		return null
	var role_list: Array = role_list_variant as Array
	if role_list.is_empty():
		return null
	var picked: Variant = role_list[randi() % role_list.size()]
	if picked is HubNpc:
		return picked as HubNpc
	return null


func _collect_hub_npcs() -> Array[HubNpc]:
	var result: Array[HubNpc] = []
	if _npc_root == null:
		return result
	for child in _npc_root.get_children():
		if child is HubNpc:
			result.append(child as HubNpc)
	return result


func _show_npc_bubble(npc: HubNpc, text: String, duration: float, font_color: Color) -> void:
	if npc == null or _npc_root == null:
		return
	var bubble_label := Label.new()
	bubble_label.text = text
	bubble_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_apply_vi_label_style(bubble_label, 15, Color(0.04, 0.04, 0.04, 1.0), Color(0.0, 0.0, 0.0, 0.0), 0)

	var bubble_panel := PanelContainer.new()
	bubble_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	bubble_panel.z_index = 40
	var bubble_style := StyleBoxFlat.new()
	bubble_style.bg_color = Color(1.0, 1.0, 1.0, 0.96)
	bubble_style.border_color = Color(0.07, 0.07, 0.07, 0.95)
	bubble_style.border_width_left = 2
	bubble_style.border_width_top = 2
	bubble_style.border_width_right = 2
	bubble_style.border_width_bottom = 2
	bubble_style.corner_radius_top_left = 8
	bubble_style.corner_radius_top_right = 8
	bubble_style.corner_radius_bottom_right = 8
	bubble_style.corner_radius_bottom_left = 8
	bubble_style.content_margin_left = 10
	bubble_style.content_margin_top = 6
	bubble_style.content_margin_right = 10
	bubble_style.content_margin_bottom = 6
	bubble_panel.add_theme_stylebox_override("panel", bubble_style)
	bubble_panel.add_child(bubble_label)
	bubble_label.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	bubble_label.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	bubble_panel.custom_minimum_size = bubble_label.get_combined_minimum_size() + Vector2(20, 10)
	_npc_root.add_child(bubble_panel)

	_npc_bubbles.append({
		"node": bubble_panel,
		"npc": npc,
		"ttl": duration,
		"offset": Vector2(0, -56)
	})


func _update_npc_bubbles(delta: float) -> void:
	if _npc_bubbles.is_empty():
		return

	for i in range(_npc_bubbles.size() - 1, -1, -1):
		var bubble_data: Dictionary = _npc_bubbles[i]
		var bubble_node: Control = bubble_data.get("node") as Control
		var npc: HubNpc = bubble_data.get("npc") as HubNpc
		if bubble_node == null or npc == null or !is_instance_valid(bubble_node) or !is_instance_valid(npc):
			if bubble_node != null and is_instance_valid(bubble_node):
				bubble_node.queue_free()
			_npc_bubbles.remove_at(i)
			continue

		var ttl: float = float(bubble_data.get("ttl", 0.0)) - delta
		bubble_data["ttl"] = ttl
		_npc_bubbles[i] = bubble_data

		bubble_node.global_position = npc.global_position + (bubble_data.get("offset") as Vector2) - Vector2(bubble_node.size.x * 0.5, bubble_node.size.y)
		if ttl <= 0.0:
			bubble_node.queue_free()
			_npc_bubbles.remove_at(i)
			continue

		bubble_node.modulate.a = 1.0 if ttl > 0.55 else clampf(ttl / 0.55, 0.0, 1.0)


func _clear_npc_bubbles() -> void:
	for bubble_data in _npc_bubbles:
		var bubble_node: Control = bubble_data.get("node") as Control
		if bubble_node != null and is_instance_valid(bubble_node):
			bubble_node.queue_free()
	_npc_bubbles.clear()


func _ensure_vietnamese_font_ready() -> void:
	if _vi_font != null:
		return

	for path in VI_FONT_CANDIDATES:
		if !ResourceLoader.exists(path):
			continue
		var loaded: Resource = load(path)
		if loaded is Font:
			_vi_font = loaded as Font
			break

	if _vi_font == null:
		var system_font := SystemFont.new()
		system_font.font_names = PackedStringArray(VI_SYSTEM_FONT_FAMILIES)
		system_font.font_weight = 650
		_vi_font = system_font

	if _vi_font == null:
		_vi_font = ThemeDB.fallback_font

	if _vi_font == null:
		push_warning("Khong tim thay font de hien thi tieng Viet. Hay them font vao assets/fonts/.")
		return

	if !_font_supports_text(_vi_font, VI_FONT_PROBE_TEXT):
		push_warning("Font hien tai co the thieu ky tu tieng Viet. Nen them NotoSans/BeVietnamPro vao assets/fonts/.")


func _ensure_vietnamese_bold_font_ready() -> void:
	if _vi_bold_font != null:
		return

	for path in VI_BOLD_FONT_CANDIDATES:
		if !ResourceLoader.exists(path):
			continue
		var loaded: Resource = load(path)
		if loaded is Font:
			_vi_bold_font = loaded as Font
			break

	if _vi_bold_font == null:
		var system_bold := SystemFont.new()
		system_bold.font_names = PackedStringArray(VI_SYSTEM_FONT_FAMILIES)
		system_bold.font_weight = 800
		_vi_bold_font = system_bold

	if _vi_bold_font == null:
		_ensure_vietnamese_font_ready()
		_vi_bold_font = _vi_font

	if _vi_bold_font != null and !_font_supports_text(_vi_bold_font, VI_FONT_PROBE_TEXT):
		push_warning("Font dam hien tai co the thieu ky tu tieng Viet. Nen them BeVietnamPro-Bold hoac NotoSans-Bold vao assets/fonts/.")


func _font_supports_text(font: Font, text: String) -> bool:
	for i in text.length():
		var codepoint: int = text.unicode_at(i)
		if codepoint == 32:
			continue
		if !font.has_char(codepoint):
			return false
	return true


func _apply_vi_label_style(label: Label, font_size: int, font_color: Color, outline_color: Color, outline_size: int) -> void:
	_ensure_vietnamese_font_ready()
	var settings := LabelSettings.new()
	settings.font = _vi_font
	settings.font_size = font_size
	settings.font_color = font_color
	settings.outline_color = outline_color
	settings.outline_size = outline_size
	label.label_settings = settings
	label.autowrap_mode = TextServer.AUTOWRAP_OFF


func _apply_meat_sign_style(label: Label, font_size: int) -> void:
	_ensure_vietnamese_bold_font_ready()
	var settings := LabelSettings.new()
	settings.font = _vi_bold_font
	settings.font_size = font_size
	settings.font_color = Color(1.0, 0.95, 0.86, 1.0)
	settings.outline_color = Color(0.22, 0.1, 0.07, 0.98)
	settings.outline_size = 3
	settings.shadow_color = Color(0.0, 0.0, 0.0, 0.32)
	settings.shadow_size = 2
	settings.shadow_offset = Vector2(1.0, 1.0)
	label.label_settings = settings
	label.autowrap_mode = TextServer.AUTOWRAP_OFF


func _add_darkworld_gate_visual() -> void:
	var door := Sprite2D.new()
	door.texture = PORTAL_DOOR_TEX
	door.global_position = gate_to_darkworld + Vector2(0, -8)
	door.scale = Vector2(0.48, 0.48)
	door.z_index = 3
	_decor_root.add_child(door)


func _add_wall(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	body.position = rect.position + rect.size * 0.5
	_collision_root.add_child(body)

	var shape := RectangleShape2D.new()
	shape.size = rect.size
	var collision := CollisionShape2D.new()
	collision.shape = shape
	body.add_child(collision)




func _draw() -> void:
	return
