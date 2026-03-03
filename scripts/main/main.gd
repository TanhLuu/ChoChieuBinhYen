extends Node2D

const PLAYER_SCENE := preload("res://scenes/player/Player.tscn")
const CAU_VANG_SCENE := preload("res://scenes/companion/CauVang.tscn")
const MUTANT_DUCK_SCENE := preload("res://scenes/enemies/MutantDuck.tscn")
const MVP_MAP_SCENE := preload("res://scenes/world/MVPMap.tscn")

@onready var world: Node2D = $World
@onready var entities: Node2D = $Entities
@onready var hud_label: Label = $UI/HUDLabel

var loyalty_system: LoyaltySystem
var altered_state_system: AlteredStateSystem
var mvp_map: MVPMap
var player_ref: Player

func _ready() -> void:
	_spawn_map()
	_setup_systems()
	_spawn_mvp_entities()
	_update_hud("MVP ready | WASD move | LMB attack | Space dodge | Q smoke")


func _spawn_map() -> void:
	mvp_map = MVP_MAP_SCENE.instantiate() as MVPMap
	world.add_child(mvp_map)
	AudioManager.play_bgm("dark")


func _setup_systems() -> void:
	loyalty_system = LoyaltySystem.new()
	altered_state_system = AlteredStateSystem.new()
	add_child(loyalty_system)
	add_child(altered_state_system)

	altered_state_system.altered_state_started.connect(_on_altered_state_started)
	altered_state_system.altered_state_ended.connect(_on_altered_state_ended)


func _spawn_mvp_entities() -> void:
	var player := PLAYER_SCENE.instantiate() as Player
	if mvp_map != null:
		player.global_position = mvp_map.get_player_spawn()
	else:
		player.global_position = Vector2(640, 360)
	entities.add_child(player)
	player_ref = player

	var cau_vang := CAU_VANG_SCENE.instantiate() as CauVang
	cau_vang.global_position = player.global_position + Vector2(72, 28)
	cau_vang.set_loyalty_system(loyalty_system)
	cau_vang.set_player(player)
	entities.add_child(cau_vang)

	var spawns: Array[Vector2] = [Vector2(900, 420), Vector2(980, 540), Vector2(1110, 420)]
	if mvp_map != null:
		spawns = mvp_map.get_enemy_spawns()

	for i in min(3, spawns.size()):
		var duck := MUTANT_DUCK_SCENE.instantiate() as MutantDuck
		duck.global_position = spawns[i]
		duck.set_target(player)
		entities.add_child(duck)

	player.attack_performed.connect(func() -> void:
		loyalty_system.apply_event("player_attack")
	)
	player.smoke_used.connect(func() -> void:
		altered_state_system.trigger_basic_smoke(player)
	)
	player.stamina_changed.connect(func(current: float, max_value: float) -> void:
		_update_hud("Stamina %.0f/%.0f | Loyalty State: %s" % [current, max_value, loyalty_system.get_loyalty_state()])
	)


func _on_altered_state_started() -> void:
	Engine.time_scale = 0.8
	_update_hud("Phê mode ON | Lộ lớp perception thứ 2")


func _on_altered_state_ended() -> void:
	Engine.time_scale = 1.0
	_update_hud("Phê mode OFF")


func _update_hud(text: String) -> void:
	hud_label.text = text
