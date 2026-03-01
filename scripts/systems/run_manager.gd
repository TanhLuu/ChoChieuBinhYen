class_name RunManager
extends Node

signal money_changed(money: int)
signal world_changed(world_name: String)
signal run_reset

@export var death_loss_min_ratio: float = 0.3
@export var death_loss_max_ratio: float = 0.5

var money: int = 100
var current_world: String = "hub"
var extra_loss_reduction: float = 0.0


func get_save_data() -> Dictionary:
	return {
		"money": money,
		"current_world": current_world,
		"extra_loss_reduction": extra_loss_reduction
	}


func apply_save_data(data: Dictionary) -> void:
	money = maxi(0, int(data.get("money", money)))
	current_world = String(data.get("current_world", current_world))
	if current_world != "hub" and current_world != "darkworld":
		current_world = "hub"
	extra_loss_reduction = clampf(float(data.get("extra_loss_reduction", extra_loss_reduction)), 0.0, 0.25)
	money_changed.emit(money)
	world_changed.emit(current_world)


func set_world(world_name: String) -> void:
	current_world = world_name
	world_changed.emit(current_world)


func add_money(amount: int) -> void:
	if amount <= 0:
		return
	money += amount
	money_changed.emit(money)


func spend_money(amount: int) -> bool:
	if amount <= 0:
		return true
	if money < amount:
		return false

	money -= amount
	money_changed.emit(money)
	return true


func set_loss_reduction(value: float) -> void:
	extra_loss_reduction = clampf(value, 0.0, 0.25)


func on_player_death() -> int:
	if money <= 0:
		return 0

	var rng := RandomNumberGenerator.new()
	rng.randomize()
	var ratio: float = rng.randf_range(death_loss_min_ratio, death_loss_max_ratio)
	ratio = clampf(ratio - extra_loss_reduction, 0.1, 0.8)
	var lost := int(round(money * ratio))
	money = max(0, money - lost)
	money_changed.emit(money)
	return lost


func reset_run() -> void:
	money = 100
	set_world("hub")
	money_changed.emit(money)
	run_reset.emit()
