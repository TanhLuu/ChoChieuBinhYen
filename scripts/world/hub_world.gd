class_name HubWorld
extends Node2D

const HUB_NPC_SCENE := preload("res://scenes/world/HubNPC.tscn")
const TREE_BIG_TEX := preload("res://assets/art/hub/tree_big.svg")
const TREE_SMALL_TEX := preload("res://assets/art/hub/tree_small.svg")
const MOTORBIKE_RED_TEX := preload("res://assets/art/hub/motorbike_red.svg")
const MOTORBIKE_BLUE_TEX := preload("res://assets/art/hub/motorbike_blue.svg")
const MARKET_CART_TEX := preload("res://assets/art/hub/market_cart.svg")
const MARKET_KIOSK_TEX := preload("res://assets/art/hub/market_kiosk.svg")
const DOG_PARK_TEX := preload("res://assets/art/hub/dog_park.svg")
const CAT_PARK_TEX := preload("res://assets/art/hub/cat_park.svg")
const BIRD_PARK_TEX := preload("res://assets/art/hub/bird_park.svg")
const DUCK_POND_TEX := preload("res://assets/art/hub/duck_pond.svg")
const WATER_RIPPLE_TEX := preload("res://assets/art/hub/water_ripple.svg")
const TEA_SHOP_TEX := preload("res://assets/art/hub/tea_shop_custom.svg")
const STALL_MEAT_TEX := preload("res://assets/art/hub/stall_meat_custom.svg")
const STALL_VEGGIE_TEX := preload("res://assets/art/hub/stall_veggie_custom.svg")
const STALL_GROCERY_TEX := preload("res://assets/art/hub/stall_grocery_custom.svg")
const PORTAL_DOOR_TEX := preload("res://assets/art/hub/portal_door_original.svg")
const NPC_VENDOR_TEX := preload("res://assets/art/hub/npc_vendor.svg")
const NPC_OLDMAN_TEX := preload("res://assets/art/hub/npc_oldman.svg")
const NPC_CUSTOMER_TEX := preload("res://assets/art/hub/npc_customer.svg")
const NPC_FEMALE_VENDOR_TEX := preload("res://assets/art/hub/npc_female_vendor.svg")
const NPC_FEMALE_TEA_TEX := preload("res://assets/art/hub/npc_female_tea.svg")
const NPC_FEMALE_CITIZEN_TEX := preload("res://assets/art/hub/npc_female_citizen.svg")

@export var world_size: Vector2 = Vector2(2200, 1300)
@export var spawn_point: Vector2 = Vector2(520, 1080)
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
var _ambient_monologue_cooldown: float = 3.0
var _npc_chat_cooldown: float = 8.0
var _show_gate_prompt: bool = false
var _pond_rects: Array[Rect2] = [
	Rect2(1540, 965, 290, 140),
	Rect2(1180, 1015, 220, 110)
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
		"name": "Quan nuoc",
		"tint": Color(0.5, 0.6, 0.72, 0.66)
	},
	{
		"rect": Rect2(120, 860, 200, 130),
		"texture": STALL_VEGGIE_TEX,
		"fit": 0.88,
		"y": -2.0,
		"name": "Do an vat",
		"tint": Color(0.54, 0.69, 0.46, 0.66)
	},
	{
		"rect": Rect2(420, 865, 210, 130),
		"texture": STALL_MEAT_TEX,
		"fit": 0.9,
		"y": -3.0,
		"name": "Do kho",
		"tint": Color(0.67, 0.5, 0.42, 0.66)
	},
	{
		"rect": Rect2(720, 870, 210, 125),
		"texture": TEA_SHOP_TEX,
		"fit": 0.88,
		"y": -3.0,
		"name": "Banh tra",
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
		"name": "Rau cu",
		"tint": Color(0.52, 0.67, 0.44, 0.66)
	},
	{
		"rect": Rect2(1590, 860, 200, 130),
		"texture": TEA_SHOP_TEX,
		"fit": 0.88,
		"y": -2.0,
		"name": "Banh nong",
		"tint": Color(0.48, 0.58, 0.66, 0.66)
	}
]


func _ready() -> void:
	_build_colliders()
	_build_visuals()
	set_process(true)
	queue_redraw()


func get_spawn_point() -> Vector2:
	return spawn_point


func get_gate_point() -> Vector2:
	return gate_to_darkworld


func get_near_stall(point: Vector2) -> String:
	for stall_name in _stall_rects.keys():
		var rect: Rect2 = _stall_rects[stall_name] as Rect2
		if rect.grow(50.0).has_point(point):
			return stall_name
	return ""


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
				return "Mang nhieu tien the kia thi can than do, lo la bi cuop mat nua run!"
			if money >= 300:
				return "Vay la biet cach farm roi do, gio nang cap dao phay cho len doi nhanh."
		"veggie":
			if money < 45:
				return "Con thieu it tien nua la mua duoc goi ot ngon, danh se rat da tay."
			if smoke_tier >= 4:
				return "Khoi cap cao ket hop ot bot la dam dong khong kip tro tay."
		"tea":
			if smoke_tier >= 5:
				return "Dieu cay huyền thoai roi! Vao Di gioi nhot dot ra la doi hinh no vo tran."
			if money >= 90:
				return "Tien dang mang nhieu lam do, bi dan nguoc la tiec lam."
		"shop":
			if backpack_level >= 3:
				return "Balo cap 3 giup giam mat tien khi chet, tam ly vao map se de tho hon."
			if armor_level >= 3:
				return "Giap cap cao roi, gio tap trung vao sat thuong de ket lieu nhanh."
		"citizen":
			if money >= 140:
				return "Nhin tui tien la thay ap luc roi do, lui dung luc moi la cao thu."
			if money >= 250:
				return "Ban da biet cach song sot roi, gio den luc chon boss kho hon de dot pha."

	return ""


func set_collision_enabled(enabled: bool) -> void:
	if _collision_root == null:
		return
	for body in _collision_root.get_children():
		for shape_node in body.get_children():
			if shape_node is CollisionShape2D:
				(shape_node as CollisionShape2D).disabled = !enabled


func set_gate_prompt_visible(visible: bool) -> void:
	if _show_gate_prompt == visible:
		return
	_show_gate_prompt = visible
	queue_redraw()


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
	_ambient_monologue_cooldown = randf_range(3.0, 5.0)
	_npc_chat_cooldown = randf_range(8.0, 11.0)

	_add_modern_rustic_ground_props()

	_add_tree_line([Vector2(120, 180), Vector2(230, 120), Vector2(340, 170), Vector2(460, 130), Vector2(560, 190)], true)
	_add_tree_line([Vector2(1700, 140), Vector2(1820, 190), Vector2(1950, 150), Vector2(2080, 210)], true)
	_add_tree_line([Vector2(200, 1130), Vector2(330, 1180), Vector2(450, 1120), Vector2(580, 1160)], false)
	_add_tree_line([Vector2(1640, 1120), Vector2(1760, 1170), Vector2(1900, 1120), Vector2(2040, 1180)], false)
	_add_tree_line([Vector2(690, 160), Vector2(790, 118), Vector2(910, 170), Vector2(1010, 120)], false)
	_add_tree_line([Vector2(1240, 1160), Vector2(1360, 1120), Vector2(1490, 1180)], false)
	_add_tree_line([Vector2(1120, 150), Vector2(1210, 124), Vector2(1310, 160), Vector2(1410, 122), Vector2(1510, 150)], false)
	_add_tree_line([Vector2(90, 1050), Vector2(180, 1080), Vector2(270, 1040), Vector2(360, 1085)], false)
	_add_grass_patch(Vector2(650, 560), Vector2(180, 100))
	_add_grass_patch(Vector2(1020, 520), Vector2(220, 120))
	_add_grass_patch(Vector2(1460, 650), Vector2(180, 110))
	_add_grass_patch(Vector2(470, 780), Vector2(170, 90))
	_add_grass_patch(Vector2(1870, 760), Vector2(200, 110))
	_add_grass_patch(Vector2(820, 260), Vector2(190, 120))
	_add_grass_patch(Vector2(1500, 1040), Vector2(220, 140))
	_add_grass_patch(Vector2(300, 930), Vector2(160, 110))

	_add_stall_image("sap_thit", STALL_MEAT_TEX, 1.05, -6.0)
	_add_stall_image("sap_rau", STALL_VEGGIE_TEX, 1.02, -4.0)
	_add_stall_image("quan_tra", TEA_SHOP_TEX, 1.0, -5.0)
	_add_stall_image("tap_hoa", STALL_GROCERY_TEX, 1.03, -5.0)
	_add_upper_market_fillers()
	_add_market_lights()
	_add_rustic_detail_clusters()
	_add_park_zone()
	_spawn_pond_ducks()
	_add_darkworld_gate_visual()
	_spawn_motorbikes()

	var butcher_npc: HubNpc = _spawn_npc("Anh Hàng Thịt", "butcher", NPC_VENDOR_TEX, Vector2(300, 525), 10.0, 0.62, [
		"Sap thit hom nay co dao phay moi, nang cap la chat rat phe!",
		"Doi mat dao di, vao Di gioi dung combo 3 hit la te giac.",
		"Con cho vang nha ban nhin cung chien ghe."
	])
	var veggie_npc: HubNpc = _spawn_npc("Chi Sap Rau", "veggie", NPC_FEMALE_VENDOR_TEX, Vector2(640, 525), 9.0, 0.65, [
		"Ot hiem nay cay xuyen giap, dung dung luc la ket map nhanh.",
		"Ot bot pha vao dao phay, danh la de lai vet bong.",
		"Dan di cho chieu ma khong co ot thi thieu lua lam."
	])
	var tea_npc: HubNpc = _spawn_npc("Co Tuan Tra Da", "tea", NPC_FEMALE_TEA_TEX, Vector2(1000, 520), 9.0, 0.58, [
		"Uong tra da roi moi vao Di gioi, tinh than phai that lanh.",
		"Dieu cay cap cao khoi no rong, dich se loan nhip ngay.",
		"Thay con duong kia khong? luc nguy cap thi rut ve dung luc."
	])
	var shop_npc: HubNpc = _spawn_npc("Co Tap Hoa", "shop", NPC_CUSTOMER_TEX, Vector2(1360, 525), 10.0, 0.66, [
		"Tap hoa co mu, giap, balo... song dai la nho do!",
		"Cang mang nhieu tien cang run tay, nang cap balo cho an toan.",
		"Vo Di gioi thi danh nhanh rut gon, dung cham chap."
	])

	_spawn_park_npcs()
	_spawn_bench_sitters()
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
	_add_fence_strip(40.0, 520.0, 17, 128.0)
	_add_fence_strip(40.0, 736.0, 17, 128.0)

	for x in range(120, int(world_size.x) - 100, 210):
		_add_lantern_pole(Vector2(x, 532), x % 420 == 0)




func _add_fence_strip(start_x: float, y: float, count: int, spacing: float) -> void:
	for i in count:
		var x := start_x + float(i) * spacing
		var post := ColorRect.new()
		post.position = Vector2(x, y)
		post.size = Vector2(9, 26)
		post.color = Color(0.51, 0.36, 0.22, 0.7)
		post.z_index = 1
		_decor_root.add_child(post)

		var rail := ColorRect.new()
		rail.position = Vector2(x - 28, y + 8)
		rail.size = Vector2(64, 6)
		rail.color = Color(0.61, 0.43, 0.27, 0.55)
		rail.z_index = 1
		_decor_root.add_child(rail)


func _add_lantern_pole(position: Vector2, warm: bool) -> void:
	var pole := ColorRect.new()
	pole.position = position + Vector2(-3, -72)
	pole.size = Vector2(6, 72)
	pole.color = Color(0.3, 0.28, 0.26)
	pole.z_index = 2
	_decor_root.add_child(pole)

	var lamp := ColorRect.new()
	lamp.position = position + Vector2(-9, -84)
	lamp.size = Vector2(18, 14)
	lamp.color = Color(0.96, 0.83, 0.45) if warm else Color(0.8, 0.92, 1.0)
	lamp.z_index = 2
	_decor_root.add_child(lamp)

	var glow := ColorRect.new()
	glow.position = position + Vector2(-26, -98)
	glow.size = Vector2(52, 40)
	glow.color = Color(1.0, 0.9, 0.6, 0.16) if warm else Color(0.8, 0.95, 1.0, 0.14)
	glow.z_index = 1
	_decor_root.add_child(glow)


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
	label.add_theme_color_override("font_color", Color(0.97, 0.97, 0.95))
	label.z_index = 3
	_decor_root.add_child(label)


func _add_market_lights() -> void:
	for i in range(0, 12):
		var x := 430.0 + float(i) * 110.0
		var cable := ColorRect.new()
		cable.position = Vector2(x, 280 + sin(float(i) * 0.7) * 6.0)
		cable.size = Vector2(58, 3)
		cable.color = Color(0.18, 0.16, 0.15, 0.7)
		cable.z_index = 2
		_decor_root.add_child(cable)

		var bulb := ColorRect.new()
		bulb.position = cable.position + Vector2(24, 3)
		bulb.size = Vector2(8, 10)
		bulb.color = Color(1.0, 0.88, 0.58, 0.9)
		bulb.z_index = 3
		_decor_root.add_child(bulb)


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
	var lawn := ColorRect.new()
	lawn.position = Vector2(0, 804)
	lawn.size = Vector2(world_size.x, 486)
	lawn.color = Color(0.62, 0.84, 0.61, 0.45)
	lawn.z_index = 0
	_park_root.add_child(lawn)

	var inner_path := ColorRect.new()
	inner_path.position = Vector2(140, 930)
	inner_path.size = Vector2(world_size.x - 280.0, 90)
	inner_path.color = Color(0.88, 0.82, 0.68, 0.5)
	inner_path.z_index = 1
	_park_root.add_child(inner_path)

	var pond_rect: Rect2 = _pond_rects[0] as Rect2
	var pond := ColorRect.new()
	pond.position = pond_rect.position
	pond.size = pond_rect.size
	pond.color = Color(0.43, 0.74, 0.88, 0.5)
	pond.z_index = 1
	_park_root.add_child(pond)

	var pond_glow := ColorRect.new()
	pond_glow.position = pond.position + Vector2(26, 24)
	pond_glow.size = pond.size - Vector2(52, 48)
	pond_glow.color = Color(0.73, 0.9, 0.98, 0.3)
	pond_glow.z_index = 1
	_park_root.add_child(pond_glow)

	var pond2_rect: Rect2 = _pond_rects[1] as Rect2
	var pond2 := ColorRect.new()
	pond2.position = pond2_rect.position
	pond2.size = pond2_rect.size
	pond2.color = Color(0.4, 0.7, 0.86, 0.46)
	pond2.z_index = 1
	_park_root.add_child(pond2)

	var pond2_glow := ColorRect.new()
	pond2_glow.position = pond2.position + Vector2(20, 18)
	pond2_glow.size = pond2.size - Vector2(40, 36)
	pond2_glow.color = Color(0.72, 0.9, 0.98, 0.28)
	pond2_glow.z_index = 1
	_park_root.add_child(pond2_glow)

	_add_park_bench(Vector2(320, 970))
	_add_park_bench(Vector2(760, 1050))
	_add_park_bench(Vector2(1180, 970))
	_add_park_bench(Vector2(1460, 1046))

	_add_grass_patch(Vector2(520, 1120), Vector2(230, 120))
	_add_grass_patch(Vector2(980, 1140), Vector2(210, 110))
	_add_grass_patch(Vector2(1380, 1120), Vector2(260, 130))
	_add_grass_patch(Vector2(1860, 1110), Vector2(240, 120))


func _add_park_bench(position: Vector2) -> void:
	var legs_left := ColorRect.new()
	legs_left.position = position + Vector2(4, 26)
	legs_left.size = Vector2(6, 14)
	legs_left.color = Color(0.38, 0.26, 0.18, 0.9)
	legs_left.z_index = 2
	_park_root.add_child(legs_left)

	var legs_right := ColorRect.new()
	legs_right.position = position + Vector2(66, 26)
	legs_right.size = Vector2(6, 14)
	legs_right.color = Color(0.38, 0.26, 0.18, 0.9)
	legs_right.z_index = 2
	_park_root.add_child(legs_right)

	var seat := ColorRect.new()
	seat.position = position
	seat.size = Vector2(76, 12)
	seat.color = Color(0.64, 0.45, 0.29, 0.86)
	seat.z_index = 2
	_park_root.add_child(seat)

	var back := ColorRect.new()
	back.position = position + Vector2(0, -9)
	back.size = Vector2(76, 8)
	back.color = Color(0.7, 0.5, 0.32, 0.8)
	back.z_index = 2
	_park_root.add_child(back)


func _spawn_park_npcs() -> void:
	_spawn_park_npc(NPC_CUSTOMER_TEX, Vector2(380, 1010), 120.0, 0.34)
	_spawn_park_npc(NPC_FEMALE_CITIZEN_TEX, Vector2(640, 1100), 110.0, 0.3)
	_spawn_park_npc(NPC_VENDOR_TEX, Vector2(980, 1008), 130.0, 0.36)
	_spawn_park_npc(NPC_FEMALE_CITIZEN_TEX, Vector2(1260, 1105), 130.0, 0.33)
	_spawn_park_npc(NPC_OLDMAN_TEX, Vector2(1700, 1020), 120.0, 0.31)


func _spawn_bench_sitters() -> void:
	_spawn_seated_npc("Bac Thu Gian", "citizen", NPC_OLDMAN_TEX, Vector2(358, 978), [
		"Ngoi ghe hong mat, ngoi tam la het stress ngay.",
		"Cho chieu nay vui ghe, ngoi day xem nguoi ta mua ban la du roi."
	])
	_spawn_seated_npc("Chi Nham Nhi", "citizen", NPC_FEMALE_CITIZEN_TEX, Vector2(798, 1058), [
		"Nghi chan chut roi di tiep, toi nay con nhieu viec.",
		"Tra da ma co ban than tam phet nua la het bai."
	])
	_spawn_seated_npc("Chu Tan Guong", "citizen", NPC_CUSTOMER_TEX, Vector2(1498, 1054), [
		"Ngoi ghe cong vien ma nghe xe may vun vut, dung la vibe cho chieu.",
		"Nhin troi chieu dep qua, tiec la mai lai di cuoc chien tiep."
	])


func _spawn_park_animals() -> void:
	_spawn_park_npc(DOG_PARK_TEX, Vector2(520, 1030), 170.0, 0.52, false)
	_spawn_park_npc(DOG_PARK_TEX, Vector2(1520, 1110), 150.0, 0.5, false)
	_spawn_park_npc(CAT_PARK_TEX, Vector2(900, 1080), 150.0, 0.48, false)
	_spawn_park_npc(CAT_PARK_TEX, Vector2(1840, 1040), 130.0, 0.45, false)
	_spawn_park_npc(BIRD_PARK_TEX, Vector2(1340, 1080), 120.0, 0.62, false)
	_spawn_park_npc(BIRD_PARK_TEX, Vector2(1660, 980), 110.0, 0.64, false)


func _spawn_park_npc(texture: Texture2D, position: Vector2, radius: float, speed: float, register_as_citizen: bool = true) -> void:
	var npc := HUB_NPC_SCENE.instantiate() as HubNpc
	npc.global_position = position
	npc.wander_radius = radius
	npc.wander_speed = speed
	npc.set_blocked_areas(_pond_rects)
	_npc_root.add_child(npc)
	var sprite := npc.get_node("Sprite2D") as Sprite2D
	sprite.texture = texture
	if register_as_citizen:
		_register_npc_role(npc, "citizen")


func _spawn_seated_npc(npc_name: String, role: String, texture: Texture2D, position: Vector2, lines: Array[String]) -> void:
	var seated_npc: HubNpc = _spawn_npc(npc_name, role, texture, position, 0.0, 0.0, lines)
	seated_npc.set_seated(true, Vector2(0, 10))


func _spawn_pond_ducks() -> void:
	_add_duck_swimmer(_pond_rects[0].get_center() + Vector2(-40, -12), 64.0, 22.0, 1.1)
	_add_duck_swimmer(_pond_rects[0].get_center() + Vector2(30, 8), 54.0, 18.0, 1.3)
	_add_duck_swimmer(_pond_rects[1].get_center() + Vector2(-18, -8), 46.0, 16.0, 1.2)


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


func _spawn_motorbikes() -> void:
	_add_motorbike(MOTORBIKE_RED_TEX, Vector2(220, 676), 1.0, 156.0)
	_add_motorbike(MOTORBIKE_BLUE_TEX, Vector2(980, 704), -1.0, 132.0)
	_add_motorbike(MOTORBIKE_RED_TEX, Vector2(1780, 676), -1.0, 148.0)


func _add_motorbike(texture: Texture2D, start_pos: Vector2, dir: float, speed: float) -> void:
	var bike := Sprite2D.new()
	bike.texture = texture
	bike.global_position = start_pos
	bike.scale = Vector2(0.72 * dir, 0.72)
	bike.z_index = 2
	_vehicle_root.add_child(bike)

	_motorbikes.append({
		"sprite": bike,
		"speed": speed * dir,
		"min_x": -130.0,
		"max_x": world_size.x + 130.0,
		"dir": dir
	})


func _process(delta: float) -> void:
	_vehicle_damage_cooldown = maxf(0.0, _vehicle_damage_cooldown - delta)
	_update_ducks(delta)
	_update_npc_ambient_dialog(delta)
	_update_npc_bubbles(delta)

	if _motorbikes.is_empty():
		return

	for bike_data in _motorbikes:
		var sprite: Sprite2D = bike_data["sprite"] as Sprite2D
		if sprite == null:
			continue

		sprite.global_position.x += float(bike_data["speed"]) * delta
		var min_x: float = float(bike_data["min_x"])
		var max_x: float = float(bike_data["max_x"])
		var dir: float = float(bike_data["dir"])

		if dir > 0.0 and sprite.global_position.x > max_x:
			sprite.global_position.x = min_x
		elif dir < 0.0 and sprite.global_position.x < min_x:
			sprite.global_position.x = max_x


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
		var sprite: Sprite2D = bike_data.get("sprite") as Sprite2D
		if sprite == null or sprite.texture == null:
			continue

		var tex_size: Vector2 = sprite.texture.get_size() * sprite.scale.abs()
		var bike_hitbox := Rect2(sprite.global_position - tex_size * 0.5, tex_size)
		var player_hitbox := Rect2(player.global_position - Vector2(16, 16), Vector2(32, 32))
		if bike_hitbox.intersects(player_hitbox):
			player.take_damage(10.0)
			_vehicle_damage_cooldown = 0.45
			return true

	return false


func _add_rustic_detail_clusters() -> void:
	_add_crate_cluster(Vector2(430, 470))
	_add_crate_cluster(Vector2(1020, 1160))
	_add_crate_cluster(Vector2(1540, 470))
	_add_crate_cluster(Vector2(1860, 1050))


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
	var grass := ColorRect.new()
	grass.position = center - size * 0.5
	grass.size = size
	grass.color = Color(0.58, 0.76, 0.52, 0.35)
	grass.z_index = 0
	_decor_root.add_child(grass)

	var sparkle := ColorRect.new()
	sparkle.position = center - size * 0.34
	sparkle.size = size * 0.68
	sparkle.color = Color(0.74, 0.9, 0.64, 0.2)
	sparkle.z_index = 0
	_decor_root.add_child(sparkle)


func _add_stall_image(stall_name: String, texture: Texture2D, fit_ratio: float, y_offset: float) -> void:
	var rect: Rect2 = _stall_rects[stall_name] as Rect2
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

	var title: String = _get_main_stall_title(stall_name)
	if title != "":
		_add_stall_nameplate_on_sprite(sprite, stall_name, title, 4)


func _get_main_stall_title(stall_name: String) -> String:
	match stall_name:
		"sap_thit":
			return "THỊT NGON ĐÂY"
		"sap_rau":
			return "RAU TƯƠI"
		"quan_tra":
			return "TRÀ ĐÁ "
		"tap_hoa":
			return "TẠP HÓA"
		_:
			return ""


func _get_main_stall_sign_rect(stall_name: String) -> Rect2:
	match stall_name:
		"sap_thit":
			return Rect2(82, 12, 96, 26)
		"sap_rau":
			return Rect2(110, 55, 100, 45)
		"quan_tra":
			return Rect2(75, 8, 110, 34)
		"tap_hoa":
			return Rect2(85, 12, 100, 32)
		_:
			return Rect2(0, 0, 0, 0)


func _add_stall_nameplate_on_sprite(sprite: Sprite2D, stall_name: String, title: String, z_layer: int) -> void:
	var sign_rect: Rect2 = _get_main_stall_sign_rect(stall_name)
	if sign_rect.size.x <= 0.0 or sign_rect.size.y <= 0.0:
		return

	var tex_size: Vector2 = sprite.texture.get_size()
	var scaled_size: Vector2 = Vector2(tex_size.x * sprite.scale.x, tex_size.y * sprite.scale.y)
	var top_left: Vector2 = sprite.global_position - scaled_size * 0.5
	var sign_pos: Vector2 = top_left + Vector2(sign_rect.position.x * sprite.scale.x, sign_rect.position.y * sprite.scale.y)
	var sign_size: Vector2 = Vector2(sign_rect.size.x * sprite.scale.x, sign_rect.size.y * sprite.scale.y)

	var label := Label.new()
	label.position = sign_pos + Vector2(0, 1)
	label.size = sign_size
	label.text = title
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", Color(0.97, 0.96, 0.9))
	label.add_theme_color_override("font_outline_color", Color(0.08, 0.08, 0.08, 0.95))
	label.add_theme_constant_override("outline_size", 2)
	var font_size: int = int(clampf(sign_size.y * 0.42, 10.0, 16.0))
	label.add_theme_font_size_override("font_size", font_size)
	label.z_index = z_layer + 1
	_decor_root.add_child(label)


func _add_stall_nameplate(center: Vector2, title: String, z_layer: int) -> void:
	var label := Label.new()
	label.position = center + Vector2(-58, -10)
	label.size = Vector2(116, 20)
	label.text = title
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.add_theme_color_override("font_color", Color(0.97, 0.96, 0.9))
	label.add_theme_color_override("font_outline_color", Color(0.08, 0.08, 0.08, 0.95))
	label.add_theme_constant_override("outline_size", 2)
	label.add_theme_font_size_override("font_size", 13)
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
				"Dao nay ma gap toi la khong co duong lui nha!",
				"Banh mi thit hay danh quai, toi deu can dao that ben."
			][randi() % 2]
		"veggie":
			return [
				"Ot nay ma cay qua thi dung uong tra da lia lia nhe.",
				"Co ai goi combo ot bot + ot hiem khong ne?"
			][randi() % 2]
		"tea":
			return [
				"Tra da 10 diem, tam trang len 100 diem!",
				"Nham che da ngoi hong gio, toi nay dung la dep troi."
			][randi() % 2]
		"shop":
			return [
				"Giap mu balo day du, vao map la tu tin ngay.",
				"Mua dung do, danh do, ve lai mua tiep!"
			][randi() % 2]
		_:
			return [
				"Hom nay cho dong vui ghia.",
				"Chieu mat troi dep qua, dung la ngay de chill.",
				"Di cho xong roi lai ngoi ghe tam su tiep."
			][randi() % 3]


func _emit_random_npc_chat() -> void:
	var chats: Array[Dictionary] = [
		{
			"a": "butcher",
			"b": "veggie",
			"line_a": "Cho toi it ot de uop thit di!",
			"line_b": "Co ngay, nho tra them mot coc tra da nha!"
		},
		{
			"a": "tea",
			"b": "shop",
			"line_a": "Nay ben tap hoa con balo xinh khong?",
			"line_b": "Con nhieu, mua xong qua day toi moi tra!"
		},
		{
			"a": "citizen",
			"b": "citizen",
			"line_a": "Chieu nay gio dep qua ta.",
			"line_b": "Uh, ngoi ghe tam chuyen cho doi met!"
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

	_show_npc_bubble(npc_a, String(chat.get("line_a", "Nay!")), 3.1, Color(1.0, 0.94, 0.86, 1.0))
	_show_npc_bubble(npc_b, String(chat.get("line_b", "Oi!")), 3.1, Color(0.9, 0.98, 1.0, 1.0))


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
	var bubble := Label.new()
	bubble.text = text
	bubble.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	bubble.add_theme_font_size_override("font_size", 15)
	bubble.add_theme_color_override("font_color", font_color)
	bubble.add_theme_color_override("font_outline_color", Color(0.06, 0.08, 0.12, 0.92))
	bubble.add_theme_constant_override("outline_size", 2)
	bubble.z_index = 40
	_npc_root.add_child(bubble)

	_npc_bubbles.append({
		"label": bubble,
		"npc": npc,
		"ttl": duration,
		"offset": Vector2(0, -56)
	})


func _update_npc_bubbles(delta: float) -> void:
	if _npc_bubbles.is_empty():
		return

	for i in range(_npc_bubbles.size() - 1, -1, -1):
		var bubble_data: Dictionary = _npc_bubbles[i]
		var label: Label = bubble_data.get("label") as Label
		var npc: HubNpc = bubble_data.get("npc") as HubNpc
		if label == null or npc == null or !is_instance_valid(label) or !is_instance_valid(npc):
			if label != null and is_instance_valid(label):
				label.queue_free()
			_npc_bubbles.remove_at(i)
			continue

		var ttl: float = float(bubble_data.get("ttl", 0.0)) - delta
		bubble_data["ttl"] = ttl
		_npc_bubbles[i] = bubble_data

		label.global_position = npc.global_position + (bubble_data.get("offset") as Vector2)
		if ttl <= 0.0:
			label.queue_free()
			_npc_bubbles.remove_at(i)
			continue

		label.modulate.a = 1.0 if ttl > 0.55 else clampf(ttl / 0.55, 0.0, 1.0)


func _clear_npc_bubbles() -> void:
	for bubble_data in _npc_bubbles:
		var label: Label = bubble_data.get("label") as Label
		if label != null and is_instance_valid(label):
			label.queue_free()
	_npc_bubbles.clear()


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
	# === NỀN CỎ PHÍA TRÊN (khu chợ, y 0–560) ===
	# Base layer — cỏ xanh buổi chiều ấm áp
	draw_rect(Rect2(Vector2.ZERO, Vector2(world_size.x, 560)), Color(0.48, 0.72, 0.40), true)
	# Lớp ánh nắng chiều nhạt hơn ở phần trên cùng
	draw_rect(Rect2(0, 0, world_size.x, 200), Color(0.62, 0.86, 0.50, 0.22), true)
	# Bóng mờ phía gần đường (cỏ đậm hơn)
	draw_rect(Rect2(0, 420, world_size.x, 140), Color(0.38, 0.60, 0.30, 0.28), true)

	# Gợn cỏ mịn — hàng 1 (cao)
	for x in range(0, int(world_size.x), 20):
		var jitter: float = sin(float(x) * 0.078) * 5.0
		var h: int = 10 + int(sin(float(x) * 0.13) * 4.0)
		draw_rect(Rect2(x, 100 + jitter, 3, h), Color(0.36, 0.58, 0.28, 0.32), true)
	# Gợn cỏ — hàng 2
	for x in range(10, int(world_size.x), 22):
		var jitter: float = cos(float(x) * 0.061) * 4.0
		draw_rect(Rect2(x, 280 + jitter, 3, 9), Color(0.42, 0.66, 0.33, 0.26), true)
	# Gợn cỏ — hàng 3 (sát đường)
	for x in range(0, int(world_size.x), 18):
		var jitter: float = sin(float(x) * 0.047) * 3.0
		draw_rect(Rect2(x, 490 + jitter, 3, 8), Color(0.46, 0.70, 0.36, 0.30), true)

	# Vệt sáng mặt trời xen kẽ trên cỏ
	for x in range(60, int(world_size.x), 320):
		var lw: float = 140.0 + sin(float(x) * 0.03) * 40.0
		var ly: float = 80.0 + sin(float(x) * 0.021) * 30.0
		draw_rect(Rect2(x, ly, lw, 38), Color(0.82, 0.98, 0.66, 0.10), true)
	for x in range(200, int(world_size.x), 360):
		var lw: float = 110.0 + cos(float(x) * 0.04) * 30.0
		draw_rect(Rect2(x, 330 + sin(float(x) * 0.028) * 20.0, lw, 28), Color(0.76, 0.96, 0.60, 0.08), true)

	# === ĐƯỜNG / VỈA HÈ (y 560–780) ===

	# ---- Vỉa hè trên (y 560–600) ----
	draw_rect(Rect2(0, 560, world_size.x, 40), Color(0.82, 0.75, 0.60), true)
	# Rìa trên/dưới vỉa hè
	draw_rect(Rect2(0, 560, world_size.x, 5), Color(0.56, 0.50, 0.38, 0.45), true)
	draw_rect(Rect2(0, 595, world_size.x, 5), Color(0.50, 0.44, 0.34, 0.40), true)
	# Vân gạch lát — kẻ dọc
	for x in range(0, int(world_size.x), 42):
		draw_line(Vector2(x, 560), Vector2(x, 600), Color(0.60, 0.53, 0.41, 0.28), 1.5)
	# Vân gạch lát — kẻ ngang
	draw_line(Vector2(0, 574), Vector2(world_size.x, 574), Color(0.60, 0.53, 0.41, 0.20), 1.5)
	draw_line(Vector2(0, 588), Vector2(world_size.x, 588), Color(0.60, 0.53, 0.41, 0.18), 1.5)
	# Ánh sáng chiều loang trên vỉa hè
	for x in range(40, int(world_size.x), 280):
		draw_rect(Rect2(x, 563, 90.0 + sin(float(x) * 0.022) * 22.0, 26), Color(1.0, 0.92, 0.72, 0.09), true)

	# ---- Gờ bê-tông trên (y 600–618) ----
	draw_rect(Rect2(0, 600, world_size.x, 18), Color(0.58, 0.54, 0.46), true)
	draw_line(Vector2(0, 600), Vector2(world_size.x, 600), Color(0.88, 0.82, 0.68, 0.55), 2.5)
	draw_line(Vector2(0, 618), Vector2(world_size.x, 618), Color(0.34, 0.30, 0.26, 0.50), 2.0)

	# ---- Mặt nhựa đường chính (y 618–728) ----
	draw_rect(Rect2(0, 618, world_size.x, 110), Color(0.34, 0.31, 0.27), true)
	# Lớp phản ánh nắng chiều — ấm giữa làn đường
	draw_rect(Rect2(0, 635, world_size.x, 52), Color(0.45, 0.40, 0.32, 0.30), true)
	# Texture mặt nhựa — hạt đá nhỏ hàng trên
	for x in range(0, int(world_size.x), 9):
		draw_rect(Rect2(x, 618 + int(sin(float(x) * 0.11) * 4.0), 2, 3), Color(0.26, 0.24, 0.20, 0.24), true)
	# Texture mặt nhựa — hàng dưới
	for x in range(4, int(world_size.x), 13):
		draw_rect(Rect2(x, 690 + int(cos(float(x) * 0.09) * 3.0), 2, 3), Color(0.26, 0.24, 0.20, 0.20), true)
	# Phản chiếu ánh hoàng hôn trên mặt đường (warm glow dài)
	for x in range(0, int(world_size.x), 240):
		var gw: float = 155.0 + sin(float(x) * 0.018) * 48.0
		draw_rect(Rect2(x, 626, gw, 34), Color(0.96, 0.80, 0.48, 0.08), true)
	# Vệt lốp xe mờ dọc đường
	for x in range(40, int(world_size.x), 190):
		draw_line(Vector2(x, 620), Vector2(x + 2, 726), Color(0.20, 0.18, 0.15, 0.16), 4.5)
	for x in range(140, int(world_size.x), 200):
		draw_line(Vector2(x, 620), Vector2(x + 1, 726), Color(0.20, 0.18, 0.15, 0.12), 3.0)

	# ---- Vạch kẻ đường giữa — nét đứt vàng (y ~671) ----
	for x in range(0, int(world_size.x), 90):
		draw_rect(Rect2(x, 669, 56, 7), Color(0.97, 0.88, 0.28, 0.86), true)
		draw_rect(Rect2(x, 676, 56, 2), Color(0.58, 0.52, 0.15, 0.38), true)

	# ---- Gờ bê-tông dưới (y 728–746) ----
	draw_rect(Rect2(0, 728, world_size.x, 18), Color(0.58, 0.54, 0.46), true)
	draw_line(Vector2(0, 728), Vector2(world_size.x, 728), Color(0.34, 0.30, 0.26, 0.50), 2.0)
	draw_line(Vector2(0, 746), Vector2(world_size.x, 746), Color(0.88, 0.82, 0.68, 0.50), 2.5)

	# ---- Vỉa hè dưới (y 746–780) ----
	draw_rect(Rect2(0, 746, world_size.x, 34), Color(0.72, 0.66, 0.52), true)
	draw_rect(Rect2(0, 774, world_size.x, 6), Color(0.44, 0.40, 0.32, 0.38), true)
	# Vân gạch
	for x in range(0, int(world_size.x), 42):
		draw_line(Vector2(x, 746), Vector2(x, 780), Color(0.54, 0.48, 0.38, 0.26), 1.5)
	draw_line(Vector2(0, 760), Vector2(world_size.x, 760), Color(0.54, 0.48, 0.38, 0.18), 1.5)
	draw_line(Vector2(0, 772), Vector2(world_size.x, 772), Color(0.54, 0.48, 0.38, 0.16), 1.5)

	# === NỀN CỎ PHÍA DƯỚI (khu công viên, y 780–1300) ===
	# Base layer xanh đậm hơn (bóng cây, chiều mát)
	draw_rect(Rect2(0, 780, world_size.x, world_size.y - 780), Color(0.44, 0.68, 0.36), true)
	# Lớp sáng hơn ở giữa công viên
	draw_rect(Rect2(0, 860, world_size.x, 240), Color(0.55, 0.80, 0.46, 0.30), true)
	# Viền sáng ngay dưới đường
	draw_rect(Rect2(0, 780, world_size.x, 48), Color(0.50, 0.75, 0.42, 0.35), true)

	# Gợn cỏ công viên — hàng sát đường
	for x in range(0, int(world_size.x), 17):
		var jitter: float = sin(float(x) * 0.082) * 6.0
		draw_rect(Rect2(x, 798 + jitter, 3, 11 + int(cos(float(x) * 0.10) * 3.0)), Color(0.34, 0.56, 0.26, 0.36), true)
	# Gợn cỏ — hàng giữa công viên
	for x in range(0, int(world_size.x), 21):
		var jitter: float = cos(float(x) * 0.065) * 5.0
		draw_rect(Rect2(x, 1040 + jitter, 3, 9), Color(0.38, 0.62, 0.30, 0.28), true)
	# Gợn cỏ — hàng cuối
	for x in range(8, int(world_size.x), 19):
		var jitter: float = sin(float(x) * 0.055) * 4.0
		draw_rect(Rect2(x, 1230 + jitter, 3, 8), Color(0.34, 0.56, 0.26, 0.24), true)

	# Vệt sáng dappled (bóng lá cây) trên bãi cỏ công viên
	for x in range(80, int(world_size.x), 300):
		var pw: float = 170.0 + sin(float(x) * 0.025) * 40.0
		var ph: float = 65.0 + cos(float(x) * 0.038) * 20.0
		draw_rect(Rect2(x, 880 + sin(float(x) * 0.019) * 35.0, pw, ph), Color(0.68, 0.92, 0.55, 0.13), true)
	for x in range(220, int(world_size.x), 280):
		var pw: float = 120.0 + cos(float(x) * 0.033) * 30.0
		draw_rect(Rect2(x, 1100 + cos(float(x) * 0.022) * 40.0, pw, 50), Color(0.60, 0.88, 0.48, 0.10), true)

	if _show_gate_prompt:
		draw_string(ThemeDB.fallback_font, gate_to_darkworld + Vector2(-138, 102), "Cánh cửa thần kì [E]", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(0.98, 0.92, 1.0))
	draw_circle(spawn_point, 14.0, Color(0.3, 0.9, 1.0))
