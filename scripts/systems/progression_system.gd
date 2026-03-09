class_name ProgressionSystem
extends Node

signal progression_changed

const MAX_WEAPON_LEVEL: int = 10
const MAX_CHARACTER_LEVEL: int = 30
const MAX_SMOKE_TIER: int = 5
const MAX_ARMOR_LEVEL: int = 3
const MAX_HELMET_LEVEL: int = 3

var chili_levels := {
	"ot_hiem": 0,
	"ot_bot": 0,
	"ot_ngam": 0,
	"ot_kho": 0
}

var smoke_tier: int = 1
var armor_level: int = 0
var helmet_level: int = 0
var backpack_level: int = 1
var character_level: int = 1
var character_exp: int = 0
var cleaver_level: int = 1
var spear_level: int = 1
var weapon_mastery_points: int = 0
var tobacco_stock := {
	"tien_lang": 4,
	"vinh_bao": 6,
	"nghe_an": 8
}

var meat_stock := {
	"thit_bo": 2,
	"thit_lon": 2,
	"thit_ga": 3
}

var veggie_stock := {
	"rau_song": 2,
	"rau_xanh": 1
}

var maps_cleared: Array[String] = []


func get_save_data() -> Dictionary:
	return {
		"chili_levels": chili_levels.duplicate(true),
		"smoke_tier": smoke_tier,
		"armor_level": armor_level,
		"helmet_level": helmet_level,
		"backpack_level": backpack_level,
		"character_level": character_level,
		"character_exp": character_exp,
		"cleaver_level": cleaver_level,
		"spear_level": spear_level,
		"weapon_mastery_points": weapon_mastery_points,
		"tobacco_stock": tobacco_stock.duplicate(true),
		"meat_stock": meat_stock.duplicate(true),
		"veggie_stock": veggie_stock.duplicate(true),
		"maps_cleared": maps_cleared.duplicate()
	}


func apply_save_data(data: Dictionary) -> void:
	var loaded_chili: Dictionary = data.get("chili_levels", {}) as Dictionary
	for key in chili_levels.keys():
		chili_levels[key] = maxi(0, int(loaded_chili.get(key, chili_levels[key])))

	smoke_tier = clampi(int(data.get("smoke_tier", smoke_tier)), 1, MAX_SMOKE_TIER)
	armor_level = clampi(int(data.get("armor_level", armor_level)), 0, MAX_ARMOR_LEVEL)
	helmet_level = clampi(int(data.get("helmet_level", helmet_level)), 0, MAX_HELMET_LEVEL)
	backpack_level = clampi(int(data.get("backpack_level", backpack_level)), 1, 3)
	character_level = clampi(int(data.get("character_level", character_level)), 1, MAX_CHARACTER_LEVEL)
	character_exp = maxi(0, int(data.get("character_exp", character_exp)))
	cleaver_level = clampi(int(data.get("cleaver_level", cleaver_level)), 1, MAX_WEAPON_LEVEL)
	spear_level = clampi(int(data.get("spear_level", spear_level)), 1, MAX_WEAPON_LEVEL)
	weapon_mastery_points = maxi(0, int(data.get("weapon_mastery_points", weapon_mastery_points)))

	var loaded_tobacco: Dictionary = data.get("tobacco_stock", {}) as Dictionary
	for key in tobacco_stock.keys():
		tobacco_stock[key] = maxi(0, int(loaded_tobacco.get(key, tobacco_stock[key])))

	var loaded_meat: Dictionary = data.get("meat_stock", {}) as Dictionary
	for key in meat_stock.keys():
		meat_stock[key] = maxi(0, int(loaded_meat.get(key, meat_stock[key])))

	var loaded_veggie: Dictionary = data.get("veggie_stock", {}) as Dictionary
	for key in veggie_stock.keys():
		veggie_stock[key] = maxi(0, int(loaded_veggie.get(key, veggie_stock[key])))

	maps_cleared.clear()
	for m in (data.get("maps_cleared", []) as Array):
		if m is String and !(m as String).is_empty():
			maps_cleared.append(m as String)

	if character_level >= MAX_CHARACTER_LEVEL:
		character_exp = 0
	else:
		var needed_exp: int = get_exp_needed_for_next_level(character_level)
		if needed_exp > 0:
			character_exp = mini(character_exp, needed_exp - 1)

	progression_changed.emit()

const MEAT_HEAL_AMOUNT := {
	"thit_bo": 15.0,
	"thit_lon": 10.0,
	"thit_ga": 5.0
}

const VEGGIE_STAMINA_RECOVER := {
	"rau_song": 10.0,
	"rau_xanh": 20.0
}


func level_up_chili(type_name: String) -> void:
	if !chili_levels.has(type_name):
		return
	chili_levels[type_name] += 1
	progression_changed.emit()


func upgrade_cleaver() -> bool:
	if cleaver_level >= MAX_WEAPON_LEVEL:
		return false
	cleaver_level += 1
	progression_changed.emit()
	return true


func upgrade_spear() -> bool:
	if spear_level >= MAX_WEAPON_LEVEL:
		return false
	spear_level += 1
	progression_changed.emit()
	return true


func gain_weapon_mastery(points: int = 1) -> void:
	var safe_points: int = maxi(0, points)
	if safe_points <= 0:
		return

	weapon_mastery_points += safe_points
	var changed: bool = false
	while weapon_mastery_points >= 2:
		if cleaver_level < MAX_WEAPON_LEVEL:
			cleaver_level += 1
			weapon_mastery_points -= 2
			changed = true
			continue
		if spear_level < MAX_WEAPON_LEVEL:
			spear_level += 1
			weapon_mastery_points -= 2
			changed = true
			continue
		weapon_mastery_points = 0
		break

	if changed:
		progression_changed.emit()


func gain_character_exp(exp_gain: int = 0) -> int:
	var safe_exp: int = maxi(0, exp_gain)
	if safe_exp <= 0:
		return 0
	if character_level >= MAX_CHARACTER_LEVEL:
		character_exp = 0
		return 0

	character_exp += safe_exp
	var leveled_up: int = 0
	while character_level < MAX_CHARACTER_LEVEL:
		var needed_exp: int = get_exp_needed_for_next_level(character_level)
		if character_exp < needed_exp:
			break
		character_exp -= needed_exp
		character_level += 1
		leveled_up += 1

	if character_level >= MAX_CHARACTER_LEVEL:
		character_level = MAX_CHARACTER_LEVEL
		character_exp = 0

	progression_changed.emit()
	return leveled_up


func get_exp_needed_for_next_level(level: int = character_level) -> int:
	var safe_level: int = clampi(level, 1, MAX_CHARACTER_LEVEL)
	if safe_level >= MAX_CHARACTER_LEVEL:
		return 0
	return 80 + (safe_level - 1) * 18


func upgrade_smoke() -> void:
	smoke_tier = mini(smoke_tier + 1, MAX_SMOKE_TIER)
	progression_changed.emit()


func upgrade_armor() -> void:
	armor_level = mini(armor_level + 1, MAX_ARMOR_LEVEL)
	progression_changed.emit()


func upgrade_helmet() -> void:
	helmet_level = mini(helmet_level + 1, MAX_HELMET_LEVEL)
	progression_changed.emit()


func get_gear_display_name(item_key: String) -> String:
	match item_key:
		"armor":
			return "Giáp"
		"helmet":
			return "Mũ"
		"cleaver":
			return "Dao phay"
		"spear":
			return "Phóng lợn"
		"smoke":
			return "Điếu cày"
		_:
			return "Vật phẩm"


func get_gear_level(item_key: String) -> int:
	match item_key:
		"armor":
			return armor_level
		"helmet":
			return helmet_level
		"cleaver":
			return cleaver_level
		"spear":
			return spear_level
		"smoke":
			return smoke_tier
		_:
			return -1


func get_gear_max_level(item_key: String) -> int:
	match item_key:
		"armor":
			return MAX_ARMOR_LEVEL
		"helmet":
			return MAX_HELMET_LEVEL
		"cleaver":
			return MAX_WEAPON_LEVEL
		"spear":
			return MAX_WEAPON_LEVEL
		"smoke":
			return MAX_SMOKE_TIER
		_:
			return -1


func get_gear_min_level(item_key: String) -> int:
	match item_key:
		"armor":
			return 0
		"helmet":
			return 0
		"cleaver":
			return 1
		"spear":
			return 1
		"smoke":
			return 1
		_:
			return 0


func can_increase_gear(item_key: String) -> bool:
	var current_level: int = get_gear_level(item_key)
	var max_level: int = get_gear_max_level(item_key)
	if current_level < 0 or max_level < 0:
		return false
	return current_level < max_level


func can_decrease_gear(item_key: String) -> bool:
	var current_level: int = get_gear_level(item_key)
	if current_level < 0:
		return false
	return current_level > get_gear_min_level(item_key)


func increase_gear_level(item_key: String) -> bool:
	if !can_increase_gear(item_key):
		return false

	match item_key:
		"armor":
			armor_level += 1
		"helmet":
			helmet_level += 1
		"cleaver":
			cleaver_level += 1
		"spear":
			spear_level += 1
		"smoke":
			smoke_tier += 1
		_:
			return false

	progression_changed.emit()
	return true


func decrease_gear_level(item_key: String) -> bool:
	if !can_decrease_gear(item_key):
		return false

	match item_key:
		"armor":
			armor_level -= 1
		"helmet":
			helmet_level -= 1
		"cleaver":
			cleaver_level -= 1
		"spear":
			spear_level -= 1
		"smoke":
			smoke_tier -= 1
		_:
			return false

	progression_changed.emit()
	return true


func upgrade_backpack() -> void:
	backpack_level = mini(backpack_level + 1, 3)
	progression_changed.emit()


func get_damage_bonus() -> float:
	var bonus := 0.0
	bonus += float(cleaver_level - 1) * 1.4
	bonus += float(spear_level - 1) * 1.2
	bonus += chili_levels["ot_hiem"] * 1.3
	bonus += chili_levels["ot_kho"] * 0.8
	return bonus


func get_crit_bonus() -> float:
	return chili_levels["ot_ngam"] * 0.03 + float(spear_level - 1) * 0.004


func get_burn_bonus() -> float:
	return chili_levels["ot_bot"] * 0.7


func get_smoke_stun_time() -> float:
	match smoke_tier:
		1:
			return 0.2
		2:
			return 0.35
		3:
			return 0.55
		4:
			return 0.75
		_:
			return 1.0


func get_armor_damage_reduction() -> float:
	return [0.0, 0.1, 0.2, 0.3][armor_level]


func get_helmet_stun_resist() -> float:
	return [0.0, 0.12, 0.2, 0.3][helmet_level]


func get_backpack_loss_reduction() -> float:
	return [0.0, 0.05, 0.1, 0.18][backpack_level]


func get_total_tobacco() -> int:
	return int(tobacco_stock.get("tien_lang", 0)) + int(tobacco_stock.get("vinh_bao", 0)) + int(tobacco_stock.get("nghe_an", 0))


func get_tobacco_count(type_name: String) -> int:
	return int(tobacco_stock.get(type_name, 0))


func add_tobacco(type_name: String, amount: int = 1) -> void:
	if !tobacco_stock.has(type_name):
		return
	var safe_amount: int = maxi(0, amount)
	if safe_amount <= 0:
		return
	tobacco_stock[type_name] = get_tobacco_count(type_name) + safe_amount
	progression_changed.emit()


func consume_tobacco(type_name: String) -> bool:
	if !tobacco_stock.has(type_name):
		return false
	if get_tobacco_count(type_name) <= 0:
		return false
	tobacco_stock[type_name] = get_tobacco_count(type_name) - 1
	progression_changed.emit()
	return true


func consume_best_tobacco() -> String:
	return consume_best_tobacco_for_tier(smoke_tier)


func consume_best_tobacco_for_tier(pipe_tier: int) -> String:
	var order: Array[String] = []
	if pipe_tier <= 2:
		order = ["nghe_an", "vinh_bao", "tien_lang"]
	elif pipe_tier <= 4:
		order = ["vinh_bao", "tien_lang", "nghe_an"]
	else:
		order = ["tien_lang", "vinh_bao", "nghe_an"]

	for tobacco_type in order:
		if consume_tobacco(tobacco_type):
			return tobacco_type

	return ""


func get_tobacco_power_multiplier(type_name: String) -> float:
	match type_name:
		"tien_lang":
			return 1.35
		"vinh_bao":
			return 1.2
		"nghe_an":
			return 1.0
		_:
			return 1.0


func get_tobacco_display_name(type_name: String) -> String:
	match type_name:
		"tien_lang":
			return "Thuốc lào Tiên Lãng"
		"vinh_bao":
			return "Thuốc lào Vĩnh Bảo"
		"nghe_an":
			return "Thuốc lào Nghệ An"
		_:
			return "Thuốc lào"


func get_meat_count(type_name: String) -> int:
	return int(meat_stock.get(type_name, 0))


func consume_meat(type_name: String) -> bool:
	if !meat_stock.has(type_name):
		return false
	if get_meat_count(type_name) <= 0:
		return false
	meat_stock[type_name] = get_meat_count(type_name) - 1
	progression_changed.emit()
	return true


func consume_chili(type_name: String) -> bool:
	if !chili_levels.has(type_name):
		return false
	var count: int = int(chili_levels.get(type_name, 0))
	if count <= 0:
		return false
	chili_levels[type_name] = count - 1
	progression_changed.emit()
	return true


func add_meat(type_name: String, amount: int = 1) -> void:
	if !meat_stock.has(type_name):
		return
	var safe_amount: int = maxi(0, amount)
	if safe_amount <= 0:
		return
	meat_stock[type_name] = get_meat_count(type_name) + safe_amount
	progression_changed.emit()


func consume_best_meat() -> String:
	if consume_meat("thit_bo"):
		return "thit_bo"
	if consume_meat("thit_lon"):
		return "thit_lon"
	if consume_meat("thit_ga"):
		return "thit_ga"
	return ""


func get_meat_heal_amount(type_name: String) -> float:
	return float(MEAT_HEAL_AMOUNT.get(type_name, 0.0))


func get_veggie_count(type_name: String) -> int:
	return int(veggie_stock.get(type_name, 0))


func consume_veggie(type_name: String) -> bool:
	if !veggie_stock.has(type_name):
		return false
	if get_veggie_count(type_name) <= 0:
		return false
	veggie_stock[type_name] = get_veggie_count(type_name) - 1
	progression_changed.emit()
	return true


func get_veggie_stamina_recover(type_name: String) -> float:
	return float(VEGGIE_STAMINA_RECOVER.get(type_name, 0.0))


func add_veggie(type_name: String, amount: int = 1) -> void:
	if !veggie_stock.has(type_name):
		return
	var safe_amount: int = maxi(0, amount)
	if safe_amount <= 0:
		return
	veggie_stock[type_name] = get_veggie_count(type_name) + safe_amount
	progression_changed.emit()
