extends Node2D

const PLAYER_SCENE := preload("res://scenes/player/DeskversePlayer.tscn")
const DOG_SCENE := preload("res://scenes/companion/CauVangCompanion.tscn")
const ENEMY_SCENE := preload("res://scenes/enemies/GangEnemy.tscn")
const BOSS_ENEMY_SCENE := preload("res://scenes/enemies/BossEnemy.tscn")
const SPEAR_SCENE := preload("res://scenes/weapons/SpearProjectile.tscn")
const START_MENU_SCENE_PATH := "res://scenes/main/StartMenu.tscn"
const HUB_CAR_VAN_TEX := preload("res://assets/art/world/props/khu_tu_tri_vehicle_van_do_hang.svg")
const HUB_CAR_MPV_TEX := preload("res://assets/art/world/props/khu_tu_tri_vehicle_mpv_gia_dinh.svg")
const HUB_CAR_TRUCK_TEX := preload("res://assets/art/world/props/khu_tu_tri_vehicle_xe_tai_cu.svg")



@onready var hub_world = $Worlds/HubWorld
@onready var dark_world = $Worlds/DarkWorld
@onready var entities: Node2D = $Entities
@onready var projectiles: Node2D = $Projectiles
@onready var hud_card: Panel = $UI/HUDCard
@onready var hint_card: Panel = $UI/HintCard
@onready var hud_label: Label = $UI/HUDLabel
@onready var hint_label: Label = $UI/HintLabel
@onready var top_notice_panel: Panel = $UI/TopNoticePanel
@onready var top_notice_label: Label = $UI/TopNoticePanel/TopNoticeLabel
@onready var top_action_buttons: HBoxContainer = $UI/TopActionButtons
@onready var music_toggle_button: Button = $UI/TopActionButtons/MusicToggleButton
@onready var save_game_button: Button = $UI/TopActionButtons/SaveGameButton
@onready var back_to_menu_button: Button = $UI/TopActionButtons/BackToMenuButton
@onready var boss_hud_panel: Panel = $UI/BossHudPanel
@onready var boss_name_label: Label = $UI/BossHudPanel/BossNameLabel
@onready var boss_health_bar: ProgressBar = $UI/BossHudPanel/BossHealthBar
@onready var butcher_menu_panel: Panel = $UI/ButcherMenuPanel
@onready var butcher_title_label: Label = $UI/ButcherMenuPanel/ButcherTitle
@onready var butcher_buy_panel: Panel = $UI/ButcherMenuPanel/BuyPanel
@onready var butcher_talk_button: Button = $UI/ButcherMenuPanel/TalkButton
@onready var butcher_buy_button: Button = $UI/ButcherMenuPanel/BuyButton
@onready var butcher_steal_button: Button = $UI/ButcherMenuPanel/StealButton
@onready var butcher_steal_second_button: Button = $UI/ButcherMenuPanel/StealSecondButton
@onready var butcher_steal_third_button: Button = $UI/ButcherMenuPanel/StealThirdButton
@onready var butcher_buy_title_label: Label = $UI/ButcherMenuPanel/BuyPanel/BuyTitle
@onready var butcher_type_label: Label = $UI/ButcherMenuPanel/BuyPanel/TypeLabel
@onready var butcher_kg_label: Label = $UI/ButcherMenuPanel/BuyPanel/KgLabel
@onready var butcher_meat_type_option: OptionButton = $UI/ButcherMenuPanel/BuyPanel/MeatTypeOption
@onready var butcher_kg_spin: SpinBox = $UI/ButcherMenuPanel/BuyPanel/KgSpin
@onready var butcher_price_label: Label = $UI/ButcherMenuPanel/BuyPanel/PriceLabel
@onready var butcher_confirm_buy_button: Button = $UI/ButcherMenuPanel/BuyPanel/ConfirmBuyButton
@onready var butcher_back_buy_button: Button = $UI/ButcherMenuPanel/BuyPanel/BackBuyButton
@onready var dark_map_select_panel: Panel = $UI/DarkMapSelectPanel
@onready var dark_map_list: ItemList = $UI/DarkMapSelectPanel/DarkMapList
@onready var dark_map_info_label: Label = $UI/DarkMapSelectPanel/DarkMapInfo
@onready var dark_map_enter_button: Button = $UI/DarkMapSelectPanel/DarkMapEnterButton
@onready var dark_map_back_button: Button = $UI/DarkMapSelectPanel/DarkMapBackButton
@onready var backpack_panel: Panel = $UI/BackpackPanel
@onready var bag_stats_label: Label = $UI/BackpackPanel/CharacterFrame/BagStats
@onready var equipment_items_box: VBoxContainer = $UI/BackpackPanel/EquipmentFrame/EquipmentItems
@onready var chili_items_box: VBoxContainer = $UI/BackpackPanel/ChiliFrame/ChiliItems
@onready var tobacco_items_box: VBoxContainer = $UI/BackpackPanel/TobaccoFrame/TobaccoItems
@onready var meat_items_box: VBoxContainer = $UI/BackpackPanel/MeatFrame/MeatItems
@onready var bag_effects_label: Label = $UI/BackpackPanel/EffectsFrame/BagEffects
@onready var bag_character_preview: TextureRect = $UI/BackpackPanel/CharacterFrame/BagCharacterPreview
@onready var dialogue_panel: Panel = $UI/DialoguePanel
@onready var speaker_label: Label = $UI/DialoguePanel/SpeakerLabel
@onready var dialogue_label: Label = $UI/DialoguePanel/DialogueLabel
@onready var continue_label: Label = $UI/DialoguePanel/ContinueLabel
@onready var dino_game_popup: Panel = $UI/DinoGamePopup
@onready var dino_status_label: Label = $UI/DinoGamePopup/Status
@onready var dino_reward_label: Label = $UI/DinoGamePopup/Reward
@onready var dino_area: Panel = $UI/DinoGamePopup/GameArea
@onready var dino_actor: Control = $UI/DinoGamePopup/GameArea/Dino
@onready var dino_obstacle: Control = $UI/DinoGamePopup/GameArea/Obstacle

var _settings_popup: Panel = null
var _stall_repair_bg_dim: ColorRect = null
var _stall_repair_confirm_dialog: Panel = null
var _stall_repair_title_label: Label = null
var _stall_repair_body_label: Label = null
var _stall_repair_ok_btn: Button = null
var _stall_repair_cancel_btn: Button = null
var _pending_repair_stall_id: String = ""
var _chili_types_list: Array = ["ot_bot", "ot_kho", "ot_ngam", "ot_hiem"]
var _current_chili_index: int = 0
var _chili_scrolled: bool = false
var _chili_auto_use_timer: float = 0.0

var _tobacco_types_list: Array = ["tien_lang", "vinh_bao", "nghe_an"]
var _current_tobacco_index: int = 0
var _tobacco_scrolled: bool = false
var _tobacco_auto_use_timer: float = 0.0

var _meat_types_list: Array = ["thit_ga", "thit_lon", "thit_bo"]
var _current_meat_index: int = 0
var _meat_scrolled: bool = false
var _meat_auto_use_timer: float = 0.0

var _veggie_types_list: Array = ["rau_song", "rau_xanh"]
var _current_veggie_index: int = 0
var _veggie_scrolled: bool = false
var _veggie_auto_use_timer: float = 0.0

const MEAT_DISPLAY_NAME = { "thit_ga": "Thịt gà", "thit_lon": "Thịt lợn", "thit_bo": "Thịt bò" }
const VEGGIE_DISPLAY_NAME = { "rau_song": "Rau sống", "rau_xanh": "Rau xanh" }

var run_manager: RunManager
var progression: ProgressionSystem
var player: DeskversePlayer
var cau_vang: CauVangCompanion

var _dialogue_full_text: String = ""
var _dialogue_char_index: int = 0
var _dialogue_char_timer: float = 0.0
var _dialogue_linger_timer: float = 0.0
var _bag_open: bool = false
var _top_notice_timer: float = 0.0
var _last_player_hp: float = 0.0
var _enemies_alive: int = 0
var _hub_turn_one_started: bool = false
var _hub_turn_one_active: bool = false
var _hub_turn_one_completed: bool = false
var _hub_turn_one_boss_deployed: bool = false
var _hub_turn_one_phase: int = 0
var _hub_turn_one_alive: int = 0
var _hub_turn_one_spawned_total: int = 0
var _hub_turn_one_wait_elapsed: float = 0.0
var _hub_turn_two_started: bool = false
var _hub_turn_two_active: bool = false
var _hub_turn_two_completed: bool = false
var _hub_turn_two_boss_deployed: bool = false
var _hub_turn_two_phase: int = 0
var _hub_turn_two_alive: int = 0
var _hub_turn_two_spawned_total: int = 0
var _hub_turn_two_wait_elapsed: float = 0.0
var _hub_turn_one_warned: bool = false
var _hub_turn_two_warned: bool = false
var _hub_enemy_stall_retarget_cd: float = 0.0
var _victory_overlay: Panel = null
var _hub_death_overlay: Panel = null
var _darkworld_defeat_overlay: Panel = null
var _victory_video_player: VideoStreamPlayer = null
var _is_processing_meat_heal: bool = false
var _butcher_menu_open: bool = false
var _butcher_close_grace_timer: float = 0.0
var _butcher_reopen_lock_timer: float = 0.0
var _interact_key_just_pressed: bool = false
var _hud_icon_hover_ranges: Array[Dictionary] = []
var _market_menu_mode: String = "butcher"
var _market_trade_action: String = "buy"
var _buy_option_keys: Array[String] = []
var _map_select_open: bool = false
var _dark_map_ids: Array[String] = []
var _current_dark_map_index: int = 0
var _smoke_buff_timer: float = 0.0
var _smoke_buff_damage_bonus: float = 0.0
var _smoke_buff_crit_bonus: float = 0.0
var _smoke_buff_armor_bonus: float = 0.0
var _chili_buff_timer: float = 0.0
var _chili_buff_damage_bonus: float = 0.0
var _chili_buff_crit_bonus: float = 0.0
var _chili_cd: float = 0.0
var _dino_game_open: bool = false
var _dino_game_running: bool = false
var _god_mode: bool = false
var _dino_score: int = 0
var _dino_speed: float = 220.0
var _dino_ground_y: float = 236.0
var _dino_velocity_y: float = 0.0
var _dino_obstacle_start_x: float = 524.0

var _center_warning_panel: Panel = null
var _center_warning_timer: float = 0.0

const DIALOGUE_CHAR_INTERVAL: float = 0.018
const EMPTY_ITEM_NOTICE := "bạn hết rồi, đi mua đi, hết tiền thì dẹp nhé"
const BASE_COMBAT_POWER: int = 1000
const CHARACTER_LEVEL_POWER_PER_LEVEL: int = 65
const CLEAVER_POWER_BASE: int = 50
const CLEAVER_POWER_PER_LEVEL: int = 60
const SPEAR_POWER_BASE: int = 100
const SPEAR_POWER_PER_LEVEL: int = 75
const ARMOR_POWER_PER_LEVEL: int = 130
const HELMET_POWER_PER_LEVEL: int = 110
const STEAL_MEAT_SUCCESS_RATE: float = 0.30
const STEAL_VEGGIE_SUCCESS_RATE: float = 0.20
const STEAL_CHILI_SUCCESS_RATE: float = 0.15
const MEAT_PRICE_PER_KG := {
	"thit_ga": 50,
	"thit_lon": 75,
	"thit_bo": 100
}
const VEGGIE_PRICE_PER_UNIT := {
	"rau_song": 1,
	"rau_xanh": 2
}
const CHILI_PRICE_PER_UNIT := {
	"ot_bot": 1,
	"ot_kho": 1,
	"ot_ngam": 2,
	"ot_hiem": 3
}
# Tầm choáng (px) khi tung ớt vào địch
const CHILI_STUN_RANGE := {
	"ot_bot":  220.0,   # bột → AoE rộng
	"ot_kho":  160.0,
	"ot_ngam": 130.0,
	"ot_hiem":  90.0,   # hiểm → nhỏ nhưng độc nhất
}
# Thời gian choáng địch (giây) theo loại ớt
const CHILI_STUN_DURATION := {
	"ot_bot":  1.2,
	"ot_kho":  2.0,
	"ot_ngam": 3.0,
	"ot_hiem": 4.5,
}
# Thời gian buff tấn công cho người chơi (giây)
const CHILI_BUFF_DURATION := {
	"ot_bot":   6.0,
	"ot_kho":   8.0,
	"ot_ngam":  10.0,
	"ot_hiem":  12.0,
}
# Bonus sát thương tạm thời khi dùng ớt
const CHILI_BUFF_DAMAGE := {
	"ot_bot":   0.6,
	"ot_kho":   1.6,
	"ot_ngam":  0.5,
	"ot_hiem":  3.0,
}
# Bonus chí mạng tạm thời
const CHILI_BUFF_CRIT := {
	"ot_bot":   0.0,
	"ot_kho":   0.0,
	"ot_ngam":  0.05,
	"ot_hiem":  0.04,
}
const CHILI_DISPLAY_NAME := {
	"ot_bot":  "Ờt bột",
	"ot_kho":  "Ờt khô",
	"ot_ngam": "Ờt ngâm",
	"ot_hiem": "Ờt hiểm",
}
const CHILI_USE_CD: float = 1.5   # cooldown giữa các lần tung ớt
const TEA_PRICE_PER_CUP := {
	"tra_da_nho": 3,
	"tra_da_to": 5
}
const TEA_STAMINA_RECOVER := {
	"tra_da_nho": 5.0,
	"tra_da_to": 10.0
}
const TOBACCO_PRICE_PER_UNIT := {
	"nghe_an": 5,
	"vinh_bao": 7,
	"tien_lang": 10
}
const GROCERY_BUY_PRICE := {
	"armor": 320,
	"helmet": 340,
	"cleaver": 700,
	"spear": 800,
	"smoke": 500
}
const GROCERY_SELL_PRICE := {
	"armor": 220,
	"helmet": 240,
	"cleaver": 420,
	"spear": 500,
	"smoke": 300
}
const GROCERY_UPGRADE_PRICE := {
	"armor": 120,
	"helmet": 130,
	"cleaver": 260,
	"spear": 300,
	"smoke": 180
}
const DINO_GRAVITY: float = 1450.0
const DINO_JUMP_VELOCITY: float = -520.0
const SAVE_FILE_PATH: String = "user://deskverse_save.json"
const SAVE_VERSION: int = 1
const AUTO_SAVE_INTERVAL: float = 6.0
const HUB_TURN_ONE_DELAY_SECONDS: float = 30.0
const HUB_TURN_TWO_DELAY_SECONDS: float = 30.0 # Giảm xuống 30s theo yêu cầu
const HUB_STALL_REPAIR_COST: int = 300

var _auto_save_timer: float = AUTO_SAVE_INTERVAL
var _is_restoring_save: bool = false
var _last_fit_viewport_width: float = -1.0


func _ready() -> void:
	_redesign_dark_map_panel()
	_setup_top_notice_style()

	process_mode = Node.PROCESS_MODE_ALWAYS
	_register_extra_input_actions()
	_is_restoring_save = true
	_set_gameplay_pause_modes()
	run_manager = RunManager.new()
	add_child(run_manager)
	run_manager.money_changed.connect(_on_money_changed)

	progression = ProgressionSystem.new()
	add_child(progression)
	progression.progression_changed.connect(_on_progression_changed)

	_spawn_player_and_companion()
	_enter_hub(true)
	_on_progression_changed()
	_update_hud()
	_setup_settings_popup()
	
	# Khởi tạo Video chiến thắng
	_victory_video_player = VideoStreamPlayer.new()
	_victory_video_player.stream = load("res://assets/video/victory_turn_2..ogv")
	_victory_video_player.expand = true
	_victory_video_player.set_anchors_preset(Control.PRESET_FULL_RECT)
	_victory_video_player.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_victory_video_player.visible = false
	_victory_video_player.z_index = 100 # Luôn trên cùng
	$UI.add_child(_victory_video_player)
	_victory_video_player.finished.connect(func(): 
		_victory_video_player.visible = false
		AudioManager.bgm_enabled = true
		AudioManager.sfx_enabled = true
		AudioManager.play_bgm("hub_guitar")
	)
	_setup_stall_repair_confirm_dialog()

	get_tree().create_timer(1.2).timeout.connect(func(): if player: player.say("Ngủ ngon quá,\nđến lúc vui chơi rồi!", 4.0))
	_update_bag_panel()
	backpack_panel.visible = false
	top_notice_panel.visible = false
	if butcher_menu_panel != null:
		butcher_menu_panel.visible = false
	if butcher_buy_panel != null:
		butcher_buy_panel.visible = false
	_hide_boss_hud()
	if dark_map_select_panel != null:
		dark_map_select_panel.visible = false
	if dino_game_popup != null:
		dino_game_popup.visible = false
	_setup_butcher_menu()
	_setup_dark_map_selector()
	_hide_dialogue()
	_fit_top_cards()
	_setup_hud_icon_tooltips()
	_setup_top_action_buttons()
	_fit_backpack_panel_to_content()
	_setup_dino_game_state()
	var loaded: bool = _load_game_if_exists()
	if !loaded:
		_is_restoring_save = false
		_save_game(false)
	else:
		_is_restoring_save = false
	_refresh_dark_map_selector()


func _setup_hud_icon_tooltips() -> void:
	if hud_label == null:
		return
	hud_label.mouse_filter = Control.MOUSE_FILTER_STOP
	if !hud_label.gui_input.is_connected(_on_hud_label_gui_input):
		hud_label.gui_input.connect(_on_hud_label_gui_input)
	if !hud_label.mouse_exited.is_connected(_on_hud_label_mouse_exited):
		hud_label.mouse_exited.connect(_on_hud_label_mouse_exited)
	_rebuild_hud_icon_hover_ranges()


func _setup_top_action_buttons() -> void:
	if music_toggle_button != null and !music_toggle_button.pressed.is_connected(_on_music_toggle_button_pressed):
		music_toggle_button.pressed.connect(_on_music_toggle_button_pressed)
	if save_game_button != null and !save_game_button.pressed.is_connected(_on_save_game_button_pressed):
		save_game_button.pressed.connect(_on_save_game_button_pressed)
	if back_to_menu_button != null and !back_to_menu_button.pressed.is_connected(_on_back_to_menu_button_pressed):
		back_to_menu_button.pressed.connect(_on_back_to_menu_button_pressed)


func _setup_butcher_menu() -> void:
	if butcher_talk_button != null and !butcher_talk_button.pressed.is_connected(_on_butcher_talk_pressed):
		butcher_talk_button.pressed.connect(_on_butcher_talk_pressed)
	if butcher_buy_button != null and !butcher_buy_button.pressed.is_connected(_on_butcher_buy_pressed):
		butcher_buy_button.pressed.connect(_on_butcher_buy_pressed)
	if butcher_steal_button != null and !butcher_steal_button.pressed.is_connected(_on_butcher_steal_pressed):
		butcher_steal_button.pressed.connect(_on_butcher_steal_pressed)
	if butcher_steal_second_button != null and !butcher_steal_second_button.pressed.is_connected(_on_butcher_steal_second_pressed):
		butcher_steal_second_button.pressed.connect(_on_butcher_steal_second_pressed)
	if butcher_steal_third_button != null and !butcher_steal_third_button.pressed.is_connected(_on_butcher_steal_third_pressed):
		butcher_steal_third_button.pressed.connect(_on_butcher_steal_third_pressed)
	if butcher_confirm_buy_button != null and !butcher_confirm_buy_button.pressed.is_connected(_on_butcher_confirm_buy_pressed):
		butcher_confirm_buy_button.pressed.connect(_on_butcher_confirm_buy_pressed)
	if butcher_back_buy_button != null and !butcher_back_buy_button.pressed.is_connected(_on_butcher_back_buy_pressed):
		butcher_back_buy_button.pressed.connect(_on_butcher_back_buy_pressed)
	if butcher_meat_type_option != null and !butcher_meat_type_option.item_selected.is_connected(_on_butcher_buy_params_changed):
		butcher_meat_type_option.item_selected.connect(_on_butcher_buy_params_changed)
	if butcher_kg_spin != null and !butcher_kg_spin.value_changed.is_connected(_on_butcher_kg_changed):
		butcher_kg_spin.value_changed.connect(_on_butcher_kg_changed)

	_configure_market_menu_for_mode("butcher")
	_rebuild_buy_options_for_current_mode()
	_update_butcher_price_label()


func _setup_dino_game_state() -> void:
	if dino_actor != null:
		_dino_ground_y = dino_actor.position.y
	if dino_obstacle != null:
		_dino_obstacle_start_x = dino_obstacle.position.x
	_reset_dino_round(false)


func _setup_dark_map_selector() -> void:
	if dark_map_list != null and !dark_map_list.item_selected.is_connected(_on_dark_map_item_selected):
		dark_map_list.item_selected.connect(_on_dark_map_item_selected)
	if dark_map_enter_button != null and !dark_map_enter_button.pressed.is_connected(_on_dark_map_enter_pressed):
		dark_map_enter_button.pressed.connect(_on_dark_map_enter_pressed)
	if dark_map_back_button != null and !dark_map_back_button.pressed.is_connected(_on_dark_map_back_pressed):
		dark_map_back_button.pressed.connect(_on_dark_map_back_pressed)
	_refresh_dark_map_selector()


func _refresh_dark_map_selector() -> void:
	if dark_map_list == null or dark_world == null:
		return
	dark_map_list.clear()
	_dark_map_ids.clear()
	var entries: Array[Dictionary] = dark_world.get_map_entries()
	for entry in entries:
		var map_id: String = String(entry.get("id", ""))
		if map_id == "":
			continue
		_dark_map_ids.append(map_id)

	if _dark_map_ids.size() > 0:
		var active_id: String = dark_world.get_active_map_id()
		_current_dark_map_index = 0
		for i in _dark_map_ids.size():
			if _dark_map_ids[i] == active_id:
				_current_dark_map_index = i
				break
		_update_custom_map_nav_ui()
		_update_dark_map_info(_current_dark_map_index)

func _update_dark_map_info(index: int) -> void:
	if dark_map_info_label == null or dark_world == null:
		return
	if index < 0 or index >= _dark_map_ids.size():
		dark_map_info_label.text = ""
		return
	var map_id: String = _dark_map_ids[index]
	var unlocked: bool = _is_map_unlocked(map_id, index)
	var cleared: bool = progression != null and progression.maps_cleared.has(map_id)
	var entries: Array[Dictionary] = dark_world.get_map_entries()
	for entry in entries:
		if String(entry.get("id", "")) == map_id:
			var title: String = String(entry.get("title", ""))
			var theme: String = String(entry.get("theme", ""))
			var tier: int = int(entry.get("tier", 1))
			var npc_count: int = int(entry.get("npc_count", 0))
			var boss_count: int = int(entry.get("boss_count", 0))
			var status_text: String = ""
			if !unlocked and index > 0:
				var prev_title: String = ""
				for e in entries:
					if String(e.get("id", "")) == _dark_map_ids[index - 1]:
						prev_title = String(e.get("title", "Lv trước"))
						break
				status_text = "\n🔒 Hoàn thành [%s] để mở khoá." % prev_title
			elif cleared:
				status_text = "\n✅ Đã hoàn thành"
			var display_status: String = "Trạng thái: Sẵn sàng đột nhập."
			if !unlocked and index > 0:
				var prev_name: String = ""
				for e in entries:
					if String(e.get("id", "")) == _dark_map_ids[index - 1]:
						prev_name = String(e.get("title", "Lv truoc"))
						break
				display_status = "Trạng thái: Khóa tuyến. Hoàn thành [%s] để mở cổng." % prev_name
			elif cleared:
				display_status = "Trạng thái: Đã quét sạch khu vực này."
			dark_map_info_label.text = "%s\n\nBối cảnh: %s\nNguy hiểm: Cấp %d\nLực lượng: %d NPC / %d Boss\n%s" % [
				title,
				theme,
				tier,
				npc_count,
				boss_count,
				display_status
			]
			return
	dark_map_info_label.text = ""


func _on_dark_map_item_selected(index: int) -> void:
	_update_dark_map_info(index)


func _on_dark_map_enter_pressed() -> void:
	_start_selected_dark_map()


func _on_dark_map_back_pressed() -> void:
	_close_dark_map_selector()


func _configure_market_menu_for_mode(mode: String) -> void:
	_market_menu_mode = mode
	_market_trade_action = "buy"
	var is_butcher: bool = mode == "butcher"
	var is_veggie: bool = mode == "veggie"
	var is_tea: bool = mode == "tea"
	var is_grocery: bool = mode == "grocery"
	if butcher_title_label != null:
		if is_butcher:
			butcher_title_label.text = "🥩 Sạp thịt"
		elif is_veggie:
			butcher_title_label.text = "🥬 Sạp rau"
		elif is_grocery:
			butcher_title_label.text = "🛍️ Tiệm tạp hóa"
		else:
			butcher_title_label.text = "🧊 Quán trà đá"
	if butcher_buy_button != null:
		if is_butcher:
			butcher_buy_button.text = "🛒 Mua thịt"
		elif is_veggie:
			butcher_buy_button.text = "🛒 Mua rau"
		elif is_grocery:
			butcher_buy_button.text = "🛒 Mua vật phẩm"
		else:
			butcher_buy_button.text = "🛒 Mua trà / thuốc"
	if butcher_steal_button != null:
		butcher_steal_button.visible = !is_tea
		if is_butcher:
			butcher_steal_button.text = "🥷 'Luộc' thịt"
		elif is_veggie:
			butcher_steal_button.text = "🥷 'Băm' rau"
		else:
			butcher_steal_button.text = "⬆️ Nâng cấp"
	if butcher_steal_second_button != null:
		butcher_steal_second_button.visible = is_veggie or is_grocery
		butcher_steal_second_button.text = "🥷 'Băm' ớt" if is_veggie else "💸 Bán vật phẩm"
	if butcher_steal_third_button != null:
		butcher_steal_third_button.visible = is_grocery
		butcher_steal_third_button.text = "🎮 Chơi Dino"
	if butcher_buy_title_label != null:
		if is_butcher:
			butcher_buy_title_label.text = "Mua thịt theo kg"
		elif is_veggie:
			butcher_buy_title_label.text = "Mua rau/ớt"
		elif is_grocery:
			butcher_buy_title_label.text = "Mua vật phẩm"
		else:
			butcher_buy_title_label.text = "Mua trà đá & thuốc lào"
	if butcher_type_label != null:
		butcher_type_label.text = "Loại vật phẩm" if is_grocery else ("Loại thịt" if is_butcher else "Loại")
	if butcher_kg_label != null:
		butcher_kg_label.text = "Số cấp" if is_grocery else ("Số kg" if is_butcher else "Số lượng")
	if butcher_kg_spin != null:
		butcher_kg_spin.min_value = 1.0
		butcher_kg_spin.max_value = 1.0 if is_grocery else 10.0
		butcher_kg_spin.value = 1.0
	if butcher_confirm_buy_button != null:
		butcher_confirm_buy_button.text = "Mua"


func _rebuild_buy_options_for_current_mode() -> void:
	if butcher_meat_type_option == null:
		return
	butcher_meat_type_option.clear()
	_buy_option_keys.clear()

	if _market_menu_mode == "butcher":
		butcher_meat_type_option.add_item("Thịt gà (50k/kg)", 0)
		_buy_option_keys.append("thit_ga")
		butcher_meat_type_option.add_item("Thịt lợn (75k/kg)", 1)
		_buy_option_keys.append("thit_lon")
		butcher_meat_type_option.add_item("Thịt bò (100k/kg)", 2)
		_buy_option_keys.append("thit_bo")
	elif _market_menu_mode == "veggie":
		butcher_meat_type_option.add_item("Rau sống (1k)", 0)
		_buy_option_keys.append("rau_song")
		butcher_meat_type_option.add_item("Rau xanh (2k)", 1)
		_buy_option_keys.append("rau_xanh")
		butcher_meat_type_option.add_item("Ớt bột (1k)", 2)
		_buy_option_keys.append("ot_bot")
		butcher_meat_type_option.add_item("Ớt khô (1k)", 3)
		_buy_option_keys.append("ot_kho")
		butcher_meat_type_option.add_item("Ớt ngâm (2k)", 4)
		_buy_option_keys.append("ot_ngam")
		butcher_meat_type_option.add_item("Ớt hiểm (3k)", 5)
		_buy_option_keys.append("ot_hiem")
	else:
		if _market_menu_mode == "tea":
			butcher_meat_type_option.add_item("Trà đá cốc nhỏ (3k)", 0)
			_buy_option_keys.append("tra_da_nho")
			butcher_meat_type_option.add_item("Trà đá cốc to (5k)", 1)
			_buy_option_keys.append("tra_da_to")
			butcher_meat_type_option.add_item("Thuốc lào Nghệ An (5k)", 2)
			_buy_option_keys.append("nghe_an")
			butcher_meat_type_option.add_item("Thuốc lào Vĩnh Bảo (7k)", 3)
			_buy_option_keys.append("vinh_bao")
			butcher_meat_type_option.add_item("Thuốc lào Tiên Lãng (10k)", 4)
			_buy_option_keys.append("tien_lang")
		else:
			_rebuild_grocery_trade_options()

	butcher_meat_type_option.select(0)


func _rebuild_grocery_trade_options() -> void:
	if butcher_meat_type_option == null:
		return
	var keys: Array[String] = ["armor", "helmet", "cleaver", "spear", "smoke"]
	for i in keys.size():
		var item_key: String = keys[i]
		var display_name: String = progression.get_gear_display_name(item_key)
		var level_now: int = progression.get_gear_level(item_key)
		var level_max: int = progression.get_gear_max_level(item_key)
		var action_text: String = "Mua" if _market_trade_action == "buy" else ("Nâng" if _market_trade_action == "upgrade" else "Bán")
		butcher_meat_type_option.add_item("%s - %s Lv.%d/%d" % [action_text, display_name, level_now, level_max], i)
		_buy_option_keys.append(item_key)


func _set_gameplay_pause_modes() -> void:
	hub_world.process_mode = Node.PROCESS_MODE_PAUSABLE
	dark_world.process_mode = Node.PROCESS_MODE_PAUSABLE
	entities.process_mode = Node.PROCESS_MODE_PAUSABLE
	projectiles.process_mode = Node.PROCESS_MODE_PAUSABLE


func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if Input.is_key_pressed(KEY_Q):
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_current_chili_index = (_current_chili_index - 1 + 4) % 4
				_show_top_notice("🌶️ Đã chọn " + CHILI_DISPLAY_NAME.get(_chili_types_list[_current_chili_index], ""), 1.0)
				_chili_scrolled = true
				_chili_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_current_chili_index = (_current_chili_index + 1) % 4
				_show_top_notice("🌶️ Đã chọn " + CHILI_DISPLAY_NAME.get(_chili_types_list[_current_chili_index], ""), 1.0)
				_chili_scrolled = true
				_chili_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
		elif Input.is_key_pressed(KEY_F):
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_current_tobacco_index = (_current_tobacco_index - 1 + 3) % 3
				_show_top_notice("🚬 Đã chọn " + progression.get_tobacco_display_name(_tobacco_types_list[_current_tobacco_index]), 1.0)
				_tobacco_scrolled = true
				_tobacco_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_current_tobacco_index = (_current_tobacco_index + 1) % 3
				_show_top_notice("🚬 Đã chọn " + progression.get_tobacco_display_name(_tobacco_types_list[_current_tobacco_index]), 1.0)
				_tobacco_scrolled = true
				_tobacco_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
		elif Input.is_key_pressed(KEY_E):
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_current_meat_index = (_current_meat_index - 1 + 3) % 3
				_show_top_notice("🥩 Đã chọn " + MEAT_DISPLAY_NAME.get(_meat_types_list[_current_meat_index], ""), 1.0)
				_meat_scrolled = true
				_meat_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_current_meat_index = (_current_meat_index + 1) % 3
				_show_top_notice("🥩 Đã chọn " + MEAT_DISPLAY_NAME.get(_meat_types_list[_current_meat_index], ""), 1.0)
				_meat_scrolled = true
				_meat_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
		elif Input.is_key_pressed(KEY_R):
			if event.button_index == MOUSE_BUTTON_WHEEL_UP:
				_current_veggie_index = (_current_veggie_index - 1 + 2) % 2
				_show_top_notice("🥬 Đã chọn " + VEGGIE_DISPLAY_NAME.get(_veggie_types_list[_current_veggie_index], ""), 1.0)
				_veggie_scrolled = true
				_veggie_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return
			elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
				_current_veggie_index = (_current_veggie_index + 1) % 2
				_show_top_notice("🥬 Đã chọn " + VEGGIE_DISPLAY_NAME.get(_veggie_types_list[_current_veggie_index], ""), 1.0)
				_veggie_scrolled = true
				_veggie_auto_use_timer = 0.2
				get_viewport().set_input_as_handled()
				return


	if !(event is InputEventKey):
		return

	var key_event := event as InputEventKey
	var pressed_e: bool = key_event.keycode == KEY_E or key_event.physical_keycode == KEY_E
	if _is_stall_repair_confirm_open() and key_event.pressed and !key_event.echo:
		if key_event.keycode == KEY_ENTER or key_event.keycode == KEY_KP_ENTER:
			_on_stall_repair_confirmed()
			get_viewport().set_input_as_handled()
			return
		if key_event.keycode == KEY_ESCAPE:
			_on_stall_repair_canceled()
			get_viewport().set_input_as_handled()
			return
		if pressed_e:
			get_viewport().set_input_as_handled()
			return
	if _map_select_open and key_event.pressed and !key_event.echo:
		if key_event.keycode == KEY_E or key_event.physical_keycode == KEY_E:
			_close_dark_map_selector()
			get_viewport().set_input_as_handled()
			return
		if key_event.keycode == KEY_ENTER or key_event.keycode == KEY_KP_ENTER or key_event.keycode == KEY_SPACE:
			_start_selected_dark_map()
			get_viewport().set_input_as_handled()
			return

	if _dino_game_open and key_event.pressed and !key_event.echo:
		if key_event.keycode == KEY_SPACE or key_event.physical_keycode == KEY_SPACE:
			_on_dino_space_pressed()
			get_viewport().set_input_as_handled()
			return
		if key_event.keycode == KEY_E or key_event.physical_keycode == KEY_E:
			_close_dino_game_popup()
			get_viewport().set_input_as_handled()
			return

	if key_event.pressed and !key_event.echo and pressed_e:
		_interact_key_just_pressed = true
	if _butcher_menu_open and key_event.pressed and !key_event.echo and pressed_e:
		get_viewport().set_input_as_handled()
		return

	if key_event.is_action("open_bag") or key_event.keycode == KEY_TAB:
		if key_event.pressed and !key_event.echo:
			_set_bag_open(!_bag_open)
			get_viewport().set_input_as_handled()


# ─────────────────────────────────────────────────────────────────────────────
# CHEAT / DEBUG KEYS (Ctrl + phím)
# ─────────────────────────────────────────────────────────────────────────────
func _process_cheat_keys() -> void:
	# Ctrl+M — Thêm 5000k tiền
	if Input.is_action_just_pressed("cheat_money"):
		run_manager.add_money(5000)
		_show_top_notice("[CHEAT] 💰 +5000k tiền")

	# Ctrl+H — Hồi đầy HP và thể lực
	elif Input.is_action_just_pressed("cheat_heal"):
		player.heal_full()
		player.stamina = player.stamina_max
		_update_hud()
		_show_top_notice("[CHEAT] ❤️ Hồi đầy HP và thể lực")

	# Ctrl+G — Bật/tắt God Mode (bất tử)
	elif Input.is_action_just_pressed("cheat_godmode"):
		_god_mode = !_god_mode
		_show_top_notice("[CHEAT] 🛡️ God Mode %s" % ("BẬT — bất tử" if _god_mode else "TẮT"))

	# Ctrl+L — Lên cấp tối đa Lv.30
	elif Input.is_action_just_pressed("cheat_maxlevel"):
		if progression != null:
			progression.character_level = 30
			progression.character_exp = 0
			progression.progression_changed.emit()
			_update_hud()
			_show_top_notice("[CHEAT] 🌟 Lên tối đa Lv.30")

	# Ctrl+U — Max toàn bộ gear
	elif Input.is_action_just_pressed("cheat_maxgear"):
		if progression != null:
			progression.cleaver_level  = progression.MAX_WEAPON_LEVEL
			progression.spear_level    = progression.MAX_WEAPON_LEVEL
			progression.armor_level    = progression.MAX_ARMOR_LEVEL
			progression.helmet_level   = progression.MAX_HELMET_LEVEL
			progression.smoke_tier     = progression.MAX_SMOKE_TIER
			progression.backpack_level = 3
			progression.progression_changed.emit()
			_update_hud()
			_show_top_notice("[CHEAT] ⚔️ Max tất cả gear (Lv.10/3/5)")

	# Ctrl+K — Tiêu diệt tất cả quái trên màn hình
	elif Input.is_action_just_pressed("cheat_killall"):
		var killed := 0
		for enemy_node in get_tree().get_nodes_in_group("enemy"):
			if is_instance_valid(enemy_node) and enemy_node.has_method("take_damage"):
				enemy_node.take_damage(99999.0)
				killed += 1
		_show_top_notice("[CHEAT] 💀 Tiêu diệt %d quái" % killed)

	# Ctrl+R — Hồi toàn bộ cooldown Cậu Vàng
	elif Input.is_action_just_pressed("cheat_resetcd"):
		if cau_vang != null:
			cau_vang.commanded_skill_cd = 0.0
			cau_vang._bark_cd  = 0.0
			cau_vang._bite_cd  = 0.0
			cau_vang._support_cd = 0.0
		_show_top_notice("[CHEAT] ⚡ Reset toàn bộ cooldown Cậu Vàng")

	# Ctrl+E — Thêm 500 EXP
	elif Input.is_action_just_pressed("cheat_addexp"):
		if progression != null:
			var leveled: int = progression.gain_character_exp(500)
			progression.progression_changed.emit()
			_update_hud()
			if leveled > 0:
				_show_top_notice("[CHEAT] 📈 +500 EXP — Lên cấp! Lv.%d" % progression.character_level)
			else:
				_show_top_notice("[CHEAT] 📈 +500 EXP")


# ─────────────────────────────────────────────────────────────────────────────
func _register_extra_input_actions() -> void:
	if !InputMap.has_action("cau_vang_skill"):
		InputMap.add_action("cau_vang_skill")
		var ev := InputEventKey.new()
		ev.keycode = KEY_Z
		InputMap.action_add_event("cau_vang_skill", ev)

	# Đăng ký phím cheat: Ctrl + phím
	var _cheat_defs: Array = [
		["cheat_money",    KEY_M],
		["cheat_heal",     KEY_H],
		["cheat_godmode",  KEY_G],
		["cheat_maxlevel", KEY_L],
		["cheat_maxgear",  KEY_U],
		["cheat_killall",  KEY_K],
		["cheat_resetcd",  KEY_J],
		["cheat_addexp",   KEY_E],
	]
	for def in _cheat_defs:
		var action_name: String = def[0]
		var keycode: int = def[1]
		if !InputMap.has_action(action_name):
			InputMap.add_action(action_name)
			var ev := InputEventKey.new()
			ev.keycode = keycode
			ev.ctrl_pressed = true
			InputMap.action_add_event(action_name, ev)

	# Phím nóng dùng ớt: [1] bột  [2] khô  [3] ngâm  [4] hiểm
	var _chili_hotkeys: Array = [
		["use_ot_bot",  KEY_1],
		["use_ot_kho",  KEY_2],
		["use_ot_ngam", KEY_3],
		["use_ot_hiem", KEY_4],
	]
	for def in _chili_hotkeys:
		var action_name: String = def[0]
		var keycode: int = def[1]
		if !InputMap.has_action(action_name):
			InputMap.add_action(action_name)
			var ev2 := InputEventKey.new()
			ev2.keycode = keycode
			InputMap.action_add_event(action_name, ev2)


func _process(delta: float) -> void:
	if player == null:
		return
	# Phím Z: kỹ năng chủ động của Cậu Vàng (Thunder Bark)
	if cau_vang != null and Input.is_action_just_pressed("cau_vang_skill"):
		var skill_fired: bool = cau_vang.use_commanded_skill()
		if skill_fired:
			_show_top_notice("⚡ Cậu Vàng tổng tấn công!")
		else:
			var cd_left: float = cau_vang.commanded_skill_cd
			_show_top_notice("Cậu Vàng kỹ năng hồi sức: %.1fs" % cd_left)
	_process_cheat_keys()
	_process_chili_hotkeys()
	_process_smoke_hotkeys()
	_process_food_hotkeys()
	if _god_mode:
		player.hp = player.hp_max
		player.stamina = player.stamina_max
	_auto_save_timer = maxf(0.0, _auto_save_timer - delta)
	if _auto_save_timer <= 0.0:
		_save_game(false)
		_auto_save_timer = AUTO_SAVE_INTERVAL
	_update_boss_hud()
	if _map_select_open:
		hint_label.text = "🌀 Chọn bản đồ Địa bàn băng đảng - Enter/Space để vào, E để đóng"
		_fit_top_cards()
		return
	if _dino_game_open:
		_update_dino_minigame(delta)
		hint_label.text = "🎮 Mini game Dino đang mở - SPACE để chơi, E để đóng"
		_fit_top_cards()
		return
	if _smoke_buff_timer > 0.0:
		_smoke_buff_timer = maxf(0.0, _smoke_buff_timer - delta)
		if _smoke_buff_timer <= 0.0:
			_clear_smoke_combo_buff()
	_chili_cd = maxf(0.0, _chili_cd - delta)
	if _chili_buff_timer > 0.0:
		_chili_buff_timer = maxf(0.0, _chili_buff_timer - delta)
		if _chili_buff_timer <= 0.0:
			_clear_chili_buff()
	var interact_just_pressed: bool = Input.is_action_just_pressed("interact") or _interact_key_just_pressed
	_interact_key_just_pressed = false
	_butcher_reopen_lock_timer = maxf(0.0, _butcher_reopen_lock_timer - delta)

	_update_dialogue(delta)
	var viewport_width_now: float = get_viewport_rect().size.x
	if absf(viewport_width_now - _last_fit_viewport_width) > 0.5:
		_last_fit_viewport_width = viewport_width_now
		_fit_top_cards()
	_update_top_notice(delta)
	if _is_stall_repair_confirm_open():
		_set_hint_text("🛠️ Xác nhận sửa sạp (Enter: đồng ý / Esc: hủy)")
		return

	if _bag_open:
		_set_hint_text("🎒 Đang mở ba lô - nhấn TAB để đóng")
		return

	if _butcher_menu_open:
		_butcher_close_grace_timer = maxf(0.0, _butcher_close_grace_timer - delta)
		if _butcher_close_grace_timer <= 0.0 and interact_just_pressed:
			_close_butcher_menu()
			_butcher_reopen_lock_timer = 0.18
			return
		if _market_menu_mode == "butcher":
			_set_hint_text("🥩 Sạp thịt - chọn thao tác")
		elif _market_menu_mode == "veggie":
			_set_hint_text("🥬 Sạp rau - chọn thao tác")
		elif _market_menu_mode == "grocery":
			_set_hint_text("🛍️ Tiệm tạp hóa - mua / nâng / bán / chơi")
		else:
			_set_hint_text("🧊 Quán trà đá - chọn thao tác")
		return

	if _consume_dialogue_interaction():
		return

	if run_manager.current_world == "hub":
		_hide_boss_hud()
		var hit_by_bike: bool = hub_world.apply_vehicle_damage_to_player(player)
		var is_near_gate: bool = _is_near(player.global_position, hub_world.get_gate_point(), 120.0)
		hub_world.set_gate_prompt_visible(is_near_gate)
		var hub_turn_countdown_hint: String = ""
		if !_hub_turn_one_started and !_hub_turn_one_completed:
			if hub_world != null and hub_world.has_method("tick_stall_passive_regen"):
				hub_world.call("tick_stall_passive_regen", delta)
			_hub_turn_one_wait_elapsed += delta
			if _hub_turn_one_wait_elapsed >= HUB_TURN_ONE_DELAY_SECONDS:
				_maybe_start_hub_turn_one_event()
			else:
				var turn_one_left_f: float = HUB_TURN_ONE_DELAY_SECONDS - _hub_turn_one_wait_elapsed
				if !_hub_turn_one_warned and turn_one_left_f <= 10.0:
					_hub_turn_one_warned = true
					_show_center_warning("⚠️ 10 giây nữa CƯỚP sẽ tràn vào!", 2.0)
				
				var turn_one_left: int = maxi(0, int(ceili(turn_one_left_f)))
				hub_turn_countdown_hint = "   ⏳ Turn 1: %ds" % turn_one_left
		elif _hub_turn_one_completed and !_hub_turn_two_started and !_hub_turn_two_completed and !_hub_turn_one_active:
			if hub_world != null and hub_world.has_method("tick_stall_passive_regen"):
				hub_world.call("tick_stall_passive_regen", delta)
			_hub_turn_two_wait_elapsed += delta
			if _hub_turn_two_wait_elapsed >= HUB_TURN_TWO_DELAY_SECONDS:
				_maybe_start_hub_turn_two_event()
			else:
				var turn_two_left_f: float = HUB_TURN_TWO_DELAY_SECONDS - _hub_turn_two_wait_elapsed
				if !_hub_turn_two_warned and turn_two_left_f <= 10.0:
					_hub_turn_two_warned = true
					_show_center_warning("⚠️ 10 giây nữa CƯỚP sẽ tràn vào!", 2.0)
					
				var turn_two_left: int = maxi(0, int(ceili(turn_two_left_f)))
				hub_turn_countdown_hint = "   ⏳ Turn 2: %ds" % turn_two_left
		if _hub_turn_one_active or _hub_turn_two_active:
			_refresh_hub_enemy_stall_objectives(delta)
			var counter_suffix: String = ""
			var stall_suffix: String = _get_hub_stall_counter_text()
			if _hub_turn_one_active:
				counter_suffix = " [Xuất hiện: %d | Còn: %d%s]" % [_hub_turn_one_spawned_total, _hub_turn_one_alive, stall_suffix]
				if _hub_turn_one_phase == 1:
					_set_hint_text("🚨 Turn 1: Cướp Khu tự trị đang tràn vào công viên, hạ hết để sống sót!" + counter_suffix)
				else:
					_set_hint_text("🚗 Boss Phi Bàn từ Sòng Bài đã đổ bộ bằng xe, tiêu diệt hắn!" + counter_suffix)
			else:
				counter_suffix = " [Xuất hiện: %d | Còn: %d%s]" % [_hub_turn_two_spawned_total, _hub_turn_two_alive, stall_suffix]
				if _hub_turn_two_phase == 1:
					_set_hint_text("🚧 Turn 2: Địch Kho Hàng tràn xuống Chợ Chiều, giữ vững vị trí!" + counter_suffix)
				else:
					_set_hint_text("🔫 Boss Đen cầm súng từ Bến Cảng đã xuất hiện, hạ hắn ngay!" + counter_suffix)
			if hit_by_bike:
				_set_hint_text("💥 -10❤️  Tránh xe và giữ vị trí!")
			if interact_just_pressed:
				_show_top_notice("Hạ hết địch rồi mới tương tác được!", 0.9)
			return
		var hub_hint: String = "🅴 Mở tương tác/Map   ⌨️ TAB 🎒   [Z] ⚡ Cậu Vàng   Giữ [Q,E,R,F] + Lăn: Chọn đồ"
		var destroyed_stall_nearby: String = ""
		if hub_world != null and hub_world.has_method("get_near_destroyed_stall"):
			destroyed_stall_nearby = String(hub_world.call("get_near_destroyed_stall", player.global_position))
		if !destroyed_stall_nearby.is_empty():
			hub_hint = "🛠️ Sạp bị sập: nhấn E để sửa (-%dk)   ⌨️ TAB 🎒   [Z] ⚡ Cậu Vàng" % HUB_STALL_REPAIR_COST
		if !hub_turn_countdown_hint.is_empty():
			hub_hint += hub_turn_countdown_hint
		_set_hint_text(hub_hint)
		if hit_by_bike:
			_set_hint_text("💥 -10❤️")
		if interact_just_pressed and _butcher_reopen_lock_timer <= 0.0:
			if is_near_gate:
				_open_dark_map_selector()
			else:
				var handled: bool = _handle_hub_interaction()
				if !handled:
					_show_top_notice("Không có gì để tương tác ở đây.")
	else:
		hub_world.set_gate_prompt_visible(false)
		_set_hint_text("🆁 Thoát   ⌨️ TAB 🎒   [Z] ⚡ Cậu Vàng   Giữ [Q,E,R,F] + Lăn: Chọn đồ")
		var _victory_showing: bool = _victory_overlay != null and _victory_overlay.visible
		if Input.is_action_just_pressed("return_portal") and (_victory_showing or _is_near(player.global_position, dark_world.get_return_gate_point(), 140.0)):
			_withdraw_to_hub(false, 0)



func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST or what == NOTIFICATION_EXIT_TREE:
		_save_game(false)


func _measure_label_text_width(label: Label, text: String) -> float:
	if label == null:
		return 0.0
	var font: Font = label.get_theme_font("font")
	var font_size: int = label.get_theme_font_size("font_size")
	var outline_size: int = label.get_theme_constant("outline_size")
	if font == null:
		return label.get_minimum_size().x
	return font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x + float(outline_size * 2)


func _measure_label_text_width_at_size(label: Label, text: String, font_size: int) -> float:
	if label == null:
		return 0.0
	var font: Font = label.get_theme_font("font")
	var outline_size: int = label.get_theme_constant("outline_size")
	if font == null:
		return label.get_minimum_size().x
	return font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x + float(outline_size * 2)


func _fit_label_font_to_width(label: Label, text: String, max_text_width: float, preferred_size: int, min_size: int) -> int:
	if label == null:
		return preferred_size
	var font: Font = label.get_theme_font("font")
	if font == null:
		return preferred_size
	var outline_size: int = label.get_theme_constant("outline_size")
	var fit_size: int = preferred_size
	for size in range(preferred_size, min_size - 1, -1):
		var width: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, size).x + float(outline_size * 2)
		if width <= max_text_width:
			fit_size = size
			break
	label.add_theme_font_size_override("font_size", fit_size)
	label.clip_text = true
	return fit_size


func _set_hint_text(text: String) -> void:
	if hint_label == null:
		return
	if hint_label.text == text:
		return
	hint_label.text = text
	_fit_top_cards()


func _spawn_player_and_companion() -> void:
	player = PLAYER_SCENE.instantiate() as DeskversePlayer
	player.process_mode = Node.PROCESS_MODE_PAUSABLE
	entities.add_child(player)
	var player_sprite := player.get_node("Sprite2D") as Sprite2D
	if player_sprite != null and bag_character_preview != null:
		bag_character_preview.texture = player_sprite.texture
	player.spear_thrown.connect(_on_player_spear_thrown)
	#player.smoke_used.connect(...) removed
	player.player_died.connect(_on_player_died)
	player.health_changed.connect(_on_player_health_changed)
	player.stamina_changed.connect(func(_current: float, _max_v: float) -> void:
		_update_hud()
	)
	_last_player_hp = player.hp

	cau_vang = DOG_SCENE.instantiate() as CauVangCompanion
	cau_vang.process_mode = Node.PROCESS_MODE_PAUSABLE
	entities.add_child(cau_vang)
	cau_vang.set_player(player)
	player.add_collision_exception_with(cau_vang)
	cau_vang.add_collision_exception_with(player)


func _save_game(show_notice: bool = false) -> bool:
	if _is_restoring_save:
		return false
	if player == null or progression == null or run_manager == null or dark_world == null:
		return false

	var file := FileAccess.open(SAVE_FILE_PATH, FileAccess.WRITE)
	if file == null:
		if show_notice:
			_show_top_notice("⚠️ Không lưu được game")
		return false

	var payload: Dictionary = {
		"version": SAVE_VERSION,
		"saved_at_unix": Time.get_unix_time_from_system(),
		"hub_turn_one_completed": _hub_turn_one_completed,
		"hub_turn_one_wait_elapsed": _hub_turn_one_wait_elapsed,
		"hub_turn_two_completed": _hub_turn_two_completed,
		"hub_turn_two_wait_elapsed": _hub_turn_two_wait_elapsed,
		"run": run_manager.get_save_data(),
		"progression": progression.get_save_data(),
		"dark_map_id": dark_world.get_active_map_id(),
		"player": {
			"position": _vector_to_dict(player.global_position),
			"hp": player.hp,
			"stamina": player.stamina
		},
		"companion": {
			"position": _vector_to_dict(cau_vang.global_position)
		}
	}

	file.store_string(JSON.stringify(payload))
	if show_notice:
		_show_top_notice("💾 Đã lưu game", 1.1)
	return true


func _load_game_if_exists() -> bool:
	if !FileAccess.file_exists(SAVE_FILE_PATH):
		return false

	var file := FileAccess.open(SAVE_FILE_PATH, FileAccess.READ)
	if file == null:
		return false

	var raw_text: String = file.get_as_text()
	if raw_text.strip_edges().is_empty():
		return false

	var parsed: Variant = JSON.parse_string(raw_text)
	if !(parsed is Dictionary):
		return false

	var data: Dictionary = parsed as Dictionary
	var run_data: Dictionary = data.get("run", {}) as Dictionary
	var progression_data: Dictionary = data.get("progression", {}) as Dictionary
	var dark_map_id: String = String(data.get("dark_map_id", dark_world.get_active_map_id()))
	_hub_turn_one_completed = bool(data.get("hub_turn_one_completed", false))
	_hub_turn_one_started = _hub_turn_one_completed
	_hub_turn_one_active = false
	_hub_turn_one_boss_deployed = false
	_hub_turn_one_phase = 0
	_hub_turn_one_alive = 0
	_hub_turn_one_spawned_total = 0
	_hub_turn_one_wait_elapsed = clampf(float(data.get("hub_turn_one_wait_elapsed", 0.0)), 0.0, HUB_TURN_ONE_DELAY_SECONDS)
	_hub_turn_two_completed = bool(data.get("hub_turn_two_completed", false))
	_hub_turn_two_started = _hub_turn_two_completed
	_hub_turn_two_active = false
	_hub_turn_two_boss_deployed = false
	_hub_turn_two_phase = 0
	_hub_turn_two_alive = 0
	_hub_turn_two_spawned_total = 0
	_hub_turn_two_wait_elapsed = clampf(float(data.get("hub_turn_two_wait_elapsed", 0.0)), 0.0, HUB_TURN_TWO_DELAY_SECONDS)

	_hub_turn_one_warned = _hub_turn_one_completed or (HUB_TURN_ONE_DELAY_SECONDS - _hub_turn_one_wait_elapsed <= 10.0)
	_hub_turn_two_warned = _hub_turn_two_completed or (HUB_TURN_TWO_DELAY_SECONDS - _hub_turn_two_wait_elapsed <= 10.0)
	var player_data: Dictionary = data.get("player", {}) as Dictionary
	var companion_data: Dictionary = data.get("companion", {}) as Dictionary

	_is_restoring_save = true
	progression.apply_save_data(progression_data)
	run_manager.apply_save_data(run_data)
	if !dark_map_id.is_empty():
		dark_world.set_active_map(dark_map_id)

	if run_manager.current_world == "darkworld":
		_enter_dark_world()
	else:
		_enter_hub(true)

	player.global_position = _dict_to_vector(player_data.get("position", {}), player.global_position)
	player.hp = clampf(float(player_data.get("hp", player.hp_max)), 1.0, player.hp_max)
	player.stamina = clampf(float(player_data.get("stamina", player.stamina_max)), 0.0, player.stamina_max)
	player.health_changed.emit(player.hp, player.hp_max)
	player.stamina_changed.emit(player.stamina, player.stamina_max)

	if cau_vang != null:
		cau_vang.global_position = _dict_to_vector(companion_data.get("position", {}), player.global_position + Vector2(70, 24))

	_is_restoring_save = false
	_update_hud()
	_update_bag_panel()
	_show_top_notice("📂 Đã tải save game", 1.2)
	return true


func _vector_to_dict(value: Vector2) -> Dictionary:
	return {
		"x": value.x,
		"y": value.y
	}


func _dict_to_vector(data: Variant, fallback: Vector2) -> Vector2:
	if data is Dictionary:
		var dict_data: Dictionary = data as Dictionary
		return Vector2(float(dict_data.get("x", fallback.x)), float(dict_data.get("y", fallback.y)))
	return fallback


func _update_camera_limits(world_size: Vector2) -> void:
	if player == null:
		return
	var cam := player.get_node_or_null("Camera2D") as Camera2D
	if cam == null:
		return
	cam.limit_left = 0
	cam.limit_top = 0
	cam.limit_right = int(world_size.x)
	cam.limit_bottom = int(world_size.y)


func _enter_hub(initial_spawn: bool) -> void:
	if _bag_open:
		_bag_open = false
		backpack_panel.visible = false
	_close_dark_map_selector(false)
	_close_butcher_menu(false)
	get_tree().paused = false
	run_manager.set_world("hub")
	hub_world.visible = true
	dark_world.visible = false
	hub_world.set_collision_enabled(true)
	dark_world.set_collision_enabled(false)
	player.z_index = 12
	cau_vang.z_index = 11
	AudioManager.play_bgm("hub_guitar")
	_clear_enemies()
	_hide_dialogue()

	if initial_spawn:
		player.global_position = hub_world.get_gate_point() + Vector2(-130, 0)
	else:
		player.global_position = hub_world.get_gate_point() + Vector2(-130, 0)

	cau_vang.global_position = player.global_position + Vector2(70, 24)
	_update_camera_limits(hub_world.world_size)
	_show_top_notice("🌇 Thế giới: Chợ Chiều", 1.4)
	if !_hub_turn_one_started and !_hub_turn_one_completed:
		if _hub_turn_one_wait_elapsed <= 0.0:
			_show_top_notice("⏳ Chợ Chiều báo động: 30s nữa cướp sẽ tràn vào!", 1.8)
	if _hub_turn_one_completed and !_hub_turn_two_started and !_hub_turn_two_completed:
		if _hub_turn_two_wait_elapsed <= 0.0:
			_show_top_notice("⏳ Chợ Chiều báo động: 1m30s nữa cướp sẽ tràn vào!", 1.9)
	if !_is_restoring_save:
		_save_game(false)


func _enter_dark_world() -> void:
	if _bag_open:
		_bag_open = false
		backpack_panel.visible = false
	_close_dark_map_selector(false)
	_close_butcher_menu(false)
	get_tree().paused = false
	run_manager.set_world("darkworld")
	hub_world.visible = false
	dark_world.visible = true
	hub_world.set_collision_enabled(false)
	dark_world.set_collision_enabled(true)
	player.z_index = 0
	cau_vang.z_index = 0
	AudioManager.play_map_bgm(dark_world.get_active_map_id())
	_hide_dialogue()

	player.global_position = dark_world.get_entry_point()
	cau_vang.global_position = player.global_position + Vector2(80, 20)
	_update_camera_limits(dark_world.world_size)
	_spawn_darkworld_enemies()
	_update_hud()
	_show_top_notice("🌌 Địa bàn băng đảng: %s" % dark_world.get_active_map_name(), 1.4)
	if !_is_restoring_save:
		_save_game(false)


func _spawn_darkworld_enemies() -> void:
	_clear_enemies()
	var spawn_profiles: Array[Dictionary] = dark_world.get_spawn_profiles()
	_enemies_alive = spawn_profiles.size()
	for profile in spawn_profiles:
		var is_boss: bool = bool(profile.get("is_boss", false))
		var enemy_scene: PackedScene = BOSS_ENEMY_SCENE if is_boss else ENEMY_SCENE
		var enemy := enemy_scene.instantiate() as GangEnemy
		enemy.hp_max *= float(profile.get("hp_mult", 1.0))
		enemy.move_speed *= float(profile.get("speed_mult", 1.0))
		enemy.contact_damage *= float(profile.get("damage_mult", 1.0))
		enemy.money_drop = int(round(float(enemy.money_drop) * float(profile.get("money_mult", 1.0))))
		enemy.scale = Vector2.ONE * (1.24 if is_boss else 1.0)
		enemy.process_mode = Node.PROCESS_MODE_PAUSABLE
		enemy.global_position = profile.get("position", Vector2.ZERO)
		enemy.configure_profile(profile)
		enemy.set_target(player)
		var exp_drop: int = int(profile.get("exp_drop", 18))
		var enemy_name: String = String(profile.get("name", "Địch"))
		enemy.defeated.connect(func(money_drop: int) -> void:
			run_manager.add_money(money_drop)
			progression.gain_weapon_mastery(1)
			var leveled_up: int = progression.gain_character_exp(exp_drop)
			if leveled_up > 0:
				_show_top_notice("🌟 Lên cấp! Nhân vật đạt Lv.%d" % progression.character_level, 1.7)
			elif is_boss:
				_show_top_notice("👑 Hạ boss %s! +%dk, +%d EXP" % [enemy_name, money_drop, exp_drop], 1.7)
			_update_hud()
			_enemies_alive -= 1
			if _enemies_alive <= 0:
				_show_victory_banner()
		)
		entities.add_child(enemy)


func _maybe_start_hub_turn_one_event() -> void:
	if _is_restoring_save:
		return
	if run_manager == null or player == null:
		return
	if run_manager.current_world != "hub":
		return
	if _hub_turn_one_started or _hub_turn_one_completed:
		return

	_hub_turn_one_started = true
	_hub_turn_one_active = true
	_hub_turn_one_boss_deployed = false
	_hub_turn_one_phase = 1
	_hub_turn_one_alive = 0
	_hub_turn_one_spawned_total = 0
	_hub_turn_one_wait_elapsed = HUB_TURN_ONE_DELAY_SECONDS
	if hub_world != null and hub_world.has_method("set_stall_turn_profile"):
		hub_world.call("set_stall_turn_profile", 1)
	if hub_world != null and hub_world.has_method("start_npc_emergency_evacuation"):
		hub_world.call("start_npc_emergency_evacuation", "Quái đang tràn vào")
	_show_top_notice("🚨 Turn 1: Quái đang tràn vào công viên!", 2.0)
	_spawn_hub_turn_one_raiders()
	_trigger_hub_turn_one_casino_crash_phase()


func _spawn_hub_turn_one_raiders() -> void:
	if player == null:
		return
	var raider_profiles: Array[Dictionary] = [
		{
			"position": Vector2(760, 636),
			"name": "Đàn em Khu Tự Trị",
			"role_id": "ngo_blade_runner",
			"skill": "dash",
			"color": Color(0.95, 0.55, 0.5),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_runner_idle.svg",
			"hp_mult": 0.92,
			"speed_mult": 1.06,
			"damage_mult": 0.94,
			"money_mult": 0.82,
			"exp_drop": 14
		},
		{
			"position": Vector2(960, 642),
			"name": "Đàn em Khu Tự Trị",
			"role_id": "ngo_blade_tattoo",
			"skill": "blink",
			"color": Color(0.87, 0.68, 0.95),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_tattoo_idle.svg",
			"hp_mult": 0.96,
			"speed_mult": 1.08,
			"damage_mult": 0.96,
			"money_mult": 0.84,
			"exp_drop": 14
		},
		{
			"position": Vector2(1180, 646),
			"name": "Đàn em Khu Tự Trị",
			"role_id": "ngo_bat_hammer",
			"skill": "heavy_hit",
			"color": Color(0.95, 0.78, 0.5),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_gay_hammer_idle.svg",
			"hp_mult": 1.04,
			"speed_mult": 0.94,
			"damage_mult": 1.02,
			"money_mult": 0.9,
			"exp_drop": 15
		},
		{
			"position": Vector2(1410, 642),
			"name": "Đàn em Khu Tự Trị",
			"role_id": "ngo_blade_runner",
			"skill": "dash",
			"color": Color(0.95, 0.55, 0.5),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_runner_idle.svg",
			"hp_mult": 0.96,
			"speed_mult": 1.1,
			"damage_mult": 0.96,
			"money_mult": 0.84,
			"exp_drop": 14
		},
		{
			"position": Vector2(1640, 636),
			"name": "Đội phó Khu Tự Trị",
			"role_id": "ngo_bat_captain",
			"skill": "frenzy",
			"color": Color(0.98, 0.52, 0.78),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_gay_captain_idle.svg",
			"hp_mult": 1.14,
			"speed_mult": 1.03,
			"damage_mult": 1.1,
			"money_mult": 1.05,
			"exp_drop": 18
		},
		{
			"position": Vector2(1000, 680),
			"name": "Đại ca tự trị",
			"role_id": "boss_overlord",
			"skill": "frenzy",
			"color": Color(0.98, 0.22, 0.14),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_boss_ba_tri_idle.svg",
			"hp_mult": 1.45,
			"speed_mult": 1.12,
			"damage_mult": 1.55,
			"money_mult": 2.2,
			"exp_drop": 35,
			"is_boss": true,
			"scale": 1.25
		},
		{
			"position": Vector2(1300, 680),
			"name": "Sát thủ áo trắng",
			"role_id": "boss_shadow",
			"skill": "frenzy",
			"color": Color(0.86, 0.86, 0.92),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_boss_anh_den_idle.svg",
			"hp_mult": 1.4,
			"speed_mult": 1.15,
			"damage_mult": 1.5,
			"money_mult": 2.1,
			"exp_drop": 32,
			"is_boss": true,
			"scale": 1.25
		}
	]

	for profile_data in raider_profiles:
		_spawn_hub_turn_one_enemy(profile_data, false)
	_show_hub_turn_one_counter_notice(true)


func _trigger_hub_turn_one_casino_crash_phase() -> void:
	if !_hub_turn_one_active or _hub_turn_one_boss_deployed:
		return

	_hub_turn_one_boss_deployed = true
	_hub_turn_one_phase = 2
	_show_top_notice("🚗 Boss Sòng Bài lao xe vào công viên!", 1.9)
	_spawn_hub_crash_car(HUB_CAR_VAN_TEX, Vector2(860, 640), Vector2(930, 930), 0.95)
	_spawn_hub_crash_car(HUB_CAR_MPV_TEX, Vector2(1260, 648), Vector2(1210, 918), 0.9)
	_spawn_hub_crash_car(HUB_CAR_TRUCK_TEX, Vector2(1560, 636), Vector2(1470, 948), 1.05)
	if !_hub_turn_one_active or run_manager == null or run_manager.current_world != "hub":
		return
	var casino_wave: Array[Dictionary] = [
		{
			"position": Vector2(1470, 950),
			"name": "Boss Phi Bàn",
			"role_id": "boss_casino_king",
			"skill": "overlord",
			"color": Color(0.98, 0.82, 0.34),
			"texture_path": "res://assets/art/darkworld_chars/song_bai_boss_casino_king_idle.svg",
			"attack_vfx_tint": Color(1.0, 0.84, 0.2, 0.94),
			"attack_pose_time": 0.16,
			"is_ranged": true,
			"anim_style": "sway",
			"player_style": true,
			"player_melee_only": false,
			"player_throw_count": 2,
			"player_throw_interval": 1.25,
			"player_prefer_min_dist": 150.0,
			"player_prefer_max_dist": 260.0,
			"player_throw_min_dist": 120.0,
			"player_throw_max_dist": 330.0,
			"is_boss": true,
			"scale": 1.26,
			"boss_damage_min": 8.0,
			"boss_damage_max": 14.0,
			"boss_keep_distance": 62.0,
			"boss_chase_distance": 430.0,
			"hp_mult": 2.0,
			"speed_mult": 1.16,
			"damage_mult": 1.25,
			"money_mult": 2.4,
			"exp_drop": 48
		}
	]
	for profile_data in casino_wave:
		_spawn_hub_turn_one_enemy(profile_data, bool(profile_data.get("is_boss", false)))
	_show_top_notice("👑 Boss Phi Bàn đã nhảy khỏi xe, truy sát người chơi!", 2.2)
	_show_hub_turn_one_counter_notice(true)


func _spawn_hub_crash_car(texture: Texture2D, start_pos: Vector2, end_pos: Vector2, duration: float, style: Dictionary = {}) -> void:
	if texture == null or entities == null:
		return
	var car := Sprite2D.new()
	car.texture = texture
	car.global_position = start_pos
	var start_scale: float = float(style.get("start_scale", 0.46))
	var end_scale: float = float(style.get("end_scale", 0.64))
	var start_rotation: float = float(style.get("start_rotation", randf_range(-0.09, 0.09)))
	var impact_tint: Color = style.get("impact_tint", Color(1.0, 0.72, 0.34, 0.65))
	var drift_spin: float = float(style.get("drift_spin", randf_range(-0.34, 0.34)))
	car.scale = Vector2(start_scale, start_scale)
	car.rotation = start_rotation
	car.z_index = 20
	car.modulate = style.get("car_modulate", Color(1.0, 1.0, 1.0, 0.97))

	var shadow := Sprite2D.new()
	shadow.texture = texture
	shadow.global_position = start_pos + Vector2(12, 14)
	shadow.scale = car.scale * 1.02
	shadow.rotation = start_rotation
	shadow.modulate = Color(0.0, 0.0, 0.0, 0.28)
	shadow.z_index = 18
	entities.add_child(shadow)

	var streak := Line2D.new()
	streak.width = 7.0
	streak.default_color = impact_tint
	streak.begin_cap_mode = Line2D.LINE_CAP_ROUND
	streak.end_cap_mode = Line2D.LINE_CAP_ROUND
	streak.z_index = 19
	streak.points = PackedVector2Array([start_pos, start_pos])
	entities.add_child(streak)

	entities.add_child(car)
	var tween := create_tween()
	tween.set_trans(Tween.TRANS_CUBIC)
	tween.set_ease(Tween.EASE_IN)
	tween.tween_property(car, "global_position", end_pos, duration)
	tween.parallel().tween_property(car, "rotation", drift_spin, duration)
	tween.parallel().tween_property(car, "scale", Vector2(end_scale, end_scale), duration)
	tween.parallel().tween_method(func(t: float) -> void:
		if streak == null:
			return
		var p: Vector2 = start_pos.lerp(end_pos, t)
		streak.points = PackedVector2Array([start_pos.lerp(end_pos, maxf(0.0, t - 0.16)), p])
	, 0.0, 1.0, duration)
	tween.parallel().tween_method(func(t: float) -> void:
		if shadow == null:
			return
		shadow.global_position = start_pos.lerp(end_pos, t) + Vector2(12, 14)
		shadow.rotation = lerpf(start_rotation, drift_spin, t)
		shadow.scale = Vector2.ONE * lerpf(start_scale, end_scale * 1.02, t)
	, 0.0, 1.0, duration)
	tween.tween_callback(func() -> void:
		if car == null:
			return
		_spawn_hub_car_impact_wave(end_pos, impact_tint)
		var shake := create_tween()
		shake.tween_property(car, "position", car.position + Vector2(12, -8), 0.05)
		shake.tween_property(car, "position", car.position + Vector2(-14, 9), 0.05)
		shake.tween_property(car, "position", car.position + Vector2(6, -4), 0.04)
		shake.tween_property(car, "modulate:a", 0.35, 0.30)
		shake.parallel().tween_property(streak, "modulate:a", 0.0, 0.32)
		shake.parallel().tween_property(shadow, "modulate:a", 0.0, 0.3)
		shake.tween_callback(func() -> void:
			if car != null:
				car.queue_free()
			if streak != null:
				streak.queue_free()
			if shadow != null:
				shadow.queue_free()
		)
	)


func _spawn_hub_car_impact_wave(center: Vector2, tint: Color) -> void:
	if entities == null:
		return
	var ring := Line2D.new()
	ring.width = 6.0
	ring.default_color = tint
	ring.closed = true
	ring.z_index = 22
	var radius: float = 26.0
	var points: PackedVector2Array = PackedVector2Array()
	for i in 20:
		var ang: float = TAU * float(i) / 20.0
		points.append(center + Vector2(cos(ang), sin(ang)) * radius)
	ring.points = points
	entities.add_child(ring)

	var flash := ColorRect.new()
	flash.position = center - Vector2(56, 56)
	flash.size = Vector2(112, 112)
	flash.color = Color(tint.r, tint.g, tint.b, 0.48)
	flash.z_index = 21
	entities.add_child(flash)

	var tw := create_tween()
	tw.set_trans(Tween.TRANS_QUAD)
	tw.set_ease(Tween.EASE_OUT)
	tw.tween_method(func(t: float) -> void:
		if ring == null:
			return
		var r: float = lerpf(26.0, 140.0, t)
		var pts: PackedVector2Array = PackedVector2Array()
		for j in 20:
			var a: float = TAU * float(j) / 20.0
			pts.append(center + Vector2(cos(a), sin(a)) * r)
		ring.points = pts
	, 0.0, 1.0, 0.28)
	tw.parallel().tween_property(ring, "modulate:a", 0.0, 0.30)
	tw.parallel().tween_property(flash, "modulate:a", 0.0, 0.22)
	tw.tween_callback(func() -> void:
		if ring != null:
			ring.queue_free()
		if flash != null:
			flash.queue_free()
	)


func _assign_enemy_hub_stall_objective(enemy: GangEnemy, is_boss: bool) -> void:
	if enemy == null or hub_world == null:
		return
	if !hub_world.has_method("get_nearest_alive_stall_target"):
		return
	if !enemy.has_method("set_stall_objective"):
		return
	var target_variant: Variant = hub_world.call("get_nearest_alive_stall_target", enemy.global_position)
	if !(target_variant is Node2D):
		return
	var target: Node2D = target_variant as Node2D
	if target == null:
		return
	var damage_mult: float = 3.4 if is_boss else 2.1
	enemy.call("set_stall_objective", target, hub_world, damage_mult, 120.0 if is_boss else 94.0)


func _refresh_hub_enemy_stall_objectives(delta: float) -> void:
	if run_manager == null or run_manager.current_world != "hub":
		return
	if hub_world == null or entities == null:
		return
	if !hub_world.has_method("has_alive_stalls"):
		return

	_hub_enemy_stall_retarget_cd = maxf(0.0, _hub_enemy_stall_retarget_cd - delta)
	if _hub_enemy_stall_retarget_cd > 0.0:
		return
	_hub_enemy_stall_retarget_cd = 0.35

	if !bool(hub_world.call("has_alive_stalls")):
		return

	for child in entities.get_children():
		if !(child is GangEnemy):
			continue
		var enemy := child as GangEnemy
		_assign_enemy_hub_stall_objective(enemy, bool(enemy.is_boss))


func _get_hub_stall_counter_text() -> String:
	if hub_world == null:
		return ""
	if !hub_world.has_method("get_intact_stall_count") or !hub_world.has_method("get_total_combat_stall_count"):
		return ""
	var intact: int = int(hub_world.call("get_intact_stall_count"))
	var total: int = int(hub_world.call("get_total_combat_stall_count"))
	if total <= 0:
		return ""
	return " | Sạp còn %d/%d" % [intact, total]


func _spawn_hub_turn_one_enemy(profile_data: Dictionary, is_boss_override: bool) -> void:
	if player == null:
		return
	var configured_profile: Dictionary = profile_data.duplicate(true)
	configured_profile["show_hp_bar"] = true
	var is_boss: bool = is_boss_override or bool(profile_data.get("is_boss", false))
	var enemy_scene: PackedScene = BOSS_ENEMY_SCENE if is_boss else ENEMY_SCENE
	var enemy := enemy_scene.instantiate() as GangEnemy
	enemy.hp_max *= float(profile_data.get("hp_mult", 1.0))
	enemy.move_speed *= float(profile_data.get("speed_mult", 1.0))
	enemy.contact_damage *= float(profile_data.get("damage_mult", 1.0))
	enemy.money_drop = int(round(float(enemy.money_drop) * float(profile_data.get("money_mult", 1.0))))
	enemy.scale = Vector2.ONE * float(profile_data.get("scale", 1.0 if !is_boss else 1.24))
	enemy.process_mode = Node.PROCESS_MODE_PAUSABLE
	enemy.global_position = configured_profile.get("position", Vector2.ZERO)
	enemy.configure_profile(configured_profile)
	enemy.set_target(player)
	_assign_enemy_hub_stall_objective(enemy, is_boss)
	var exp_drop: int = int(profile_data.get("exp_drop", 16))
	var enemy_name: String = String(profile_data.get("name", "Địch"))
	enemy.defeated.connect(func(money_drop: int) -> void:
		run_manager.add_money(money_drop)
		progression.gain_weapon_mastery(1)
		var leveled_up: int = progression.gain_character_exp(exp_drop)
		if leveled_up > 0:
			_show_top_notice("🌟 Lên cấp! Nhân vật đạt Lv.%d" % progression.character_level, 1.6)
		elif is_boss:
			_show_top_notice("👑 Hạ %s! +%dk, +%d EXP" % [enemy_name, money_drop, exp_drop], 1.9)
		else:
			_show_top_notice("⚔️ Hạ %s +%dk" % [enemy_name, money_drop], 0.8)
		_update_hud()
		_hub_turn_one_alive = maxi(0, _hub_turn_one_alive - 1)
		_show_hub_turn_one_counter_notice(false)
		if _hub_turn_one_active and _hub_turn_one_alive <= 0:
			_hub_turn_one_active = false
			_hub_turn_one_completed = true
			_hub_turn_one_phase = 3
			_hub_turn_one_spawned_total = 0
			_hub_turn_one_wait_elapsed = 0.0
			_hub_turn_two_wait_elapsed = 0.0
			if hub_world != null and hub_world.has_method("end_npc_emergency_evacuation"):
				hub_world.call("end_npc_emergency_evacuation", 1.0)
			_show_top_notice("✅ Turn 1 hoàn tất: bảo vệ được công viên Chợ Chiều!", 2.2)
			_show_top_notice("⏳ Chợ Chiều báo động: 1m30s nữa cướp sẽ tràn vào!", 1.9)
			_save_game(false)
	)
	entities.add_child(enemy)
	_hub_turn_one_alive += 1
	_hub_turn_one_spawned_total += 1


func _show_hub_turn_one_counter_notice(force_long: bool = false) -> void:
	if !_hub_turn_one_active:
		return
	if _hub_turn_one_spawned_total <= 0:
		return
	var counter_text: String = "📢 Chợ Chiều: Cướp xuất hiện %d | Còn lại %d%s" % [_hub_turn_one_spawned_total, _hub_turn_one_alive, _get_hub_stall_counter_text()]
	_show_top_notice(counter_text, 1.9 if force_long else 1.05)


func _maybe_start_hub_turn_two_event() -> void:
	if _is_restoring_save:
		return
	if run_manager == null or player == null:
		return
	if run_manager.current_world != "hub":
		return
	if !_hub_turn_one_completed:
		return
	if _hub_turn_two_started or _hub_turn_two_completed:
		return

	_hub_turn_two_started = true
	_hub_turn_two_active = true
	_hub_turn_two_boss_deployed = false
	_hub_turn_two_phase = 1
	_hub_turn_two_alive = 0
	_hub_turn_two_spawned_total = 0
	_hub_turn_two_wait_elapsed = HUB_TURN_TWO_DELAY_SECONDS
	if hub_world != null and hub_world.has_method("set_stall_turn_profile"):
		hub_world.call("set_stall_turn_profile", 2)
	if hub_world != null and hub_world.has_method("start_npc_emergency_evacuation"):
		hub_world.call("start_npc_emergency_evacuation", "Quái đang tràn vào")
	_show_top_notice("🚨 Turn 2: Quái đang tràn vào công viên!", 2.0)
	_spawn_hub_turn_two_raiders()
	_trigger_hub_turn_two_harbor_boss_phase()


func _spawn_hub_turn_two_raiders() -> void:
	if player == null:
		return
	var raider_profiles: Array[Dictionary] = [
		{
			"position": Vector2(650, 644),
			"name": "Vệ sĩ Kho Hàng",
			"role_id": "kho_ve_si_non_cung",
			"skill": "guard",
			"color": Color(0.66, 0.82, 0.96),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_ve_si_non_cung_idle.svg",
			"hp_mult": 1.34,
			"speed_mult": 1.14,
			"damage_mult": 1.22,
			"money_mult": 1.2,
			"exp_drop": 28
		},
		{
			"position": Vector2(890, 636),
			"name": "Bốc xếp Mohawk",
			"role_id": "kho_boc_xep_mohawk",
			"skill": "stomp",
			"color": Color(0.95, 0.69, 0.42),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_boc_xep_toc_mohawk_idle.svg",
			"hp_mult": 1.38,
			"speed_mult": 1.1,
			"damage_mult": 1.26,
			"money_mult": 1.24,
			"exp_drop": 30
		},
		{
			"position": Vector2(1140, 632),
			"name": "Tay súng kính đen",
			"role_id": "kho_tay_sung_kinh_den",
			"skill": "burst",
			"color": Color(0.72, 0.86, 0.96),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_tay_sung_kinh_den_idle.svg",
			"hp_mult": 1.3,
			"speed_mult": 1.18,
			"damage_mult": 1.24,
			"money_mult": 1.24,
			"exp_drop": 31
		},
		{
			"position": Vector2(1400, 640),
			"name": "Kẻ pha hóa chất",
			"role_id": "kho_hoa_chat_mat_seo",
			"skill": "poison",
			"color": Color(0.68, 0.9, 0.66),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_hoa_chat_mat_seo_idle.svg",
			"hp_mult": 1.28,
			"speed_mult": 1.14,
			"damage_mult": 1.28,
			"money_mult": 1.24,
			"exp_drop": 31
		},
		{
			"position": Vector2(1660, 646),
			"name": "Đập thùng lực điền",
			"role_id": "kho_dap_thung_beo",
			"skill": "heavy_hit",
			"color": Color(0.92, 0.62, 0.52),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_dap_thung_beo_idle.svg",
			"hp_mult": 1.48,
			"speed_mult": 1.04,
			"damage_mult": 1.32,
			"money_mult": 1.28,
			"exp_drop": 34
		},
		{
			"position": Vector2(1040, 840),
			"name": "Kỹ thuật cắt sắt",
			"role_id": "kho_ky_thuat_cat_sat",
			"skill": "dash",
			"color": Color(0.72, 0.84, 0.76),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_ky_thuat_cat_sat_idle.svg",
			"hp_mult": 1.32,
			"speed_mult": 1.26,
			"damage_mult": 1.24,
			"money_mult": 1.28,
			"exp_drop": 32
		},
		{
			"position": Vector2(1540, 860),
			"name": "Tổ xung kích kho",
			"role_id": "kho_tay_sung_kinh_den",
			"skill": "burst",
			"color": Color(0.82, 0.9, 0.98),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_tay_sung_kinh_den_idle.svg",
			"hp_mult": 1.36,
			"speed_mult": 1.22,
			"damage_mult": 1.28,
			"money_mult": 1.3,
			"exp_drop": 34
		},
		{
			"position": Vector2(1000, 680),
			"name": "Đội trưởng bảo vệ",
			"role_id": "boss_kho_captain",
			"skill": "frenzy",
			"color": Color(0.62, 0.82, 0.96),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_boss_doi_truong_bao_ve_idle.svg",
			"hp_mult": 2.2,
			"speed_mult": 1.12,
			"damage_mult": 1.4,
			"money_mult": 2.8,
			"exp_drop": 55,
			"is_boss": true,
			"scale": 1.25
		},
		{
			"position": Vector2(1360, 680),
			"name": "Ông trùm buôn lậu",
			"role_id": "boss_kho_smuggler",
			"skill": "burst",
			"color": Color(0.96, 0.72, 0.32),
			"texture_path": "res://assets/art/darkworld_chars/kho_hang_boss_ong_trum_buon_lau_idle.svg",
			"hp_mult": 2.0,
			"speed_mult": 1.15,
			"damage_mult": 1.35,
			"money_mult": 3.0,
			"exp_drop": 58,
			"is_boss": true,
			"is_ranged": true,
			"scale": 1.25
		}
	]

	for profile_data in raider_profiles:
		_spawn_hub_turn_two_enemy(profile_data, false)
	_show_hub_turn_two_counter_notice(true)


func _trigger_hub_turn_two_harbor_boss_phase() -> void:
	if !_hub_turn_two_active or _hub_turn_two_boss_deployed:
		return

	_hub_turn_two_boss_deployed = true
	_hub_turn_two_phase = 2
	_show_top_notice("🔥 Convoy Bến Cảng lao thẳng vào Chợ Chiều!", 2.0)
	_spawn_hub_crash_car(HUB_CAR_VAN_TEX, Vector2(1960, 626), Vector2(1670, 905), 0.9, {
		"start_scale": 0.48,
		"end_scale": 0.66,
		"drift_spin": -0.38,
		"impact_tint": Color(1.0, 0.48, 0.2, 0.68),
		"car_modulate": Color(1.0, 0.96, 0.9, 1.0)
	})
	_spawn_hub_crash_car(HUB_CAR_TRUCK_TEX, Vector2(1740, 638), Vector2(1535, 920), 1.0, {
		"start_scale": 0.52,
		"end_scale": 0.72,
		"drift_spin": 0.34,
		"impact_tint": Color(0.95, 0.66, 0.22, 0.70),
		"car_modulate": Color(0.95, 1.0, 1.0, 1.0)
	})
	_spawn_hub_crash_car(HUB_CAR_MPV_TEX, Vector2(1280, 646), Vector2(1315, 910), 0.95, {
		"start_scale": 0.46,
		"end_scale": 0.64,
		"drift_spin": -0.27,
		"impact_tint": Color(0.72, 0.9, 1.0, 0.64),
		"car_modulate": Color(0.9, 0.97, 1.0, 1.0)
	})
	if !_hub_turn_two_active or run_manager == null or run_manager.current_world != "hub":
		return
	var harbor_wave: Array[Dictionary] = [
			{
				"position": Vector2(1535, 934),
				"name": "Boss Đen cầm súng",
				"role_id": "boss_port_mafia",
				"skill": "burst",
				"color": Color(0.2, 0.2, 0.2),
				"texture_path": "res://assets/art/darkworld_chars/ben_cang_den_boss_port_mafia_idle.svg",
				"attack_pose_time": 0.12,
				"is_ranged": true,
				"anim_style": "sway",
				"player_style": true,
				"player_melee_only": false,
				"player_throw_count": 4,
				"player_throw_interval": 0.42,
				"player_prefer_min_dist": 190.0,
				"player_prefer_max_dist": 320.0,
				"player_throw_min_dist": 140.0,
				"player_throw_max_dist": 430.0,
				"player_throw_color": Color(0.88, 0.93, 1.0, 0.98),
				"is_boss": true,
				"scale": 1.34,
				"boss_damage_min": 11.0,
				"boss_damage_max": 19.0,
				"boss_keep_distance": 78.0,
				"boss_chase_distance": 500.0,
				"hp_mult": 2.65,
				"speed_mult": 1.26,
				"damage_mult": 1.48,
				"money_mult": 3.2,
				"exp_drop": 82
			}
	]
	for profile_data in harbor_wave:
		_spawn_hub_turn_two_enemy(profile_data, bool(profile_data.get("is_boss", false)))
	_show_top_notice("⚠️ Boss Đen cầm súng đã đổ bộ!", 2.4)
	_show_hub_turn_two_counter_notice(true)


func _spawn_hub_turn_two_enemy(profile_data: Dictionary, is_boss_override: bool) -> void:
	if player == null:
		return
	var configured_profile: Dictionary = profile_data.duplicate(true)
	configured_profile["show_hp_bar"] = true
	var is_boss: bool = is_boss_override or bool(profile_data.get("is_boss", false))
	var enemy_scene: PackedScene = BOSS_ENEMY_SCENE if is_boss else ENEMY_SCENE
	var enemy := enemy_scene.instantiate() as GangEnemy
	enemy.hp_max *= float(profile_data.get("hp_mult", 1.0))
	enemy.move_speed *= float(profile_data.get("speed_mult", 1.0))
	enemy.contact_damage *= float(profile_data.get("damage_mult", 1.0))
	enemy.money_drop = int(round(float(enemy.money_drop) * float(profile_data.get("money_mult", 1.0))))
	enemy.scale = Vector2.ONE * float(profile_data.get("scale", 1.0 if !is_boss else 1.24))
	enemy.process_mode = Node.PROCESS_MODE_PAUSABLE
	enemy.global_position = configured_profile.get("position", Vector2.ZERO)
	enemy.configure_profile(configured_profile)
	enemy.set_target(player)
	_assign_enemy_hub_stall_objective(enemy, is_boss)
	var exp_drop: int = int(profile_data.get("exp_drop", 20))
	var enemy_name: String = String(profile_data.get("name", "Địch"))
	enemy.defeated.connect(func(money_drop: int) -> void:
		run_manager.add_money(money_drop)
		progression.gain_weapon_mastery(1)
		var leveled_up: int = progression.gain_character_exp(exp_drop)
		if leveled_up > 0:
			_show_top_notice("🌟 Lên cấp! Nhân vật đạt Lv.%d" % progression.character_level, 1.6)
		elif is_boss:
			_show_top_notice("👑 Hạ %s! +%dk, +%d EXP" % [enemy_name, money_drop, exp_drop], 1.9)
		else:
			_show_top_notice("⚔️ Hạ %s +%dk" % [enemy_name, money_drop], 0.8)
		_update_hud()
		_hub_turn_two_alive = maxi(0, _hub_turn_two_alive - 1)
		_show_hub_turn_two_counter_notice(false)
		if _hub_turn_two_active and _hub_turn_two_alive <= 0:
			_hub_turn_two_active = false
			_hub_turn_two_completed = true
			_hub_turn_two_phase = 3
			_hub_turn_two_spawned_total = 0
			_hub_turn_two_wait_elapsed = 0.0
			if hub_world != null and hub_world.has_method("end_npc_emergency_evacuation"):
				hub_world.call("end_npc_emergency_evacuation", 1.25)
			
			# Hiện thông báo chúc mừng màu vàng trước (2 giây)
			_show_center_warning("Chúc mừng bạn đã bảo vệ sự bình yên cho khu chợ", 2.0, Color(1.0, 0.8, 0.2))
			
			# Đợi 2 giây rồi mới chiếu video
			var timer := get_tree().create_timer(2.0)
			timer.timeout.connect(func():
				if _victory_video_player != null:
					_victory_video_player.visible = true
					AudioManager.stop_bgm(0.1)
					AudioManager.sfx_enabled = false
					_victory_video_player.play()
			)
			
			_show_top_notice("✅ Turn 2 hoàn tất: chặn đứng đợt tấn công từ Bến Cảng!", 2.2)
			_save_game(false)
	)
	entities.add_child(enemy)
	_hub_turn_two_alive += 1
	_hub_turn_two_spawned_total += 1


func _show_hub_turn_two_counter_notice(force_long: bool = false) -> void:
	if !_hub_turn_two_active:
		return
	if _hub_turn_two_spawned_total <= 0:
		return
	var counter_text: String = "📢 Chợ Chiều Turn 2: Cướp xuất hiện %d | Còn lại %d%s" % [_hub_turn_two_spawned_total, _hub_turn_two_alive, _get_hub_stall_counter_text()]
	_show_top_notice(counter_text, 1.9 if force_long else 1.05)


func _clear_enemies() -> void:
	_enemies_alive = 0
	_hide_victory_banner()
	for child in entities.get_children():
		if child is GangEnemy:
			child.queue_free()


func _on_player_spear_thrown(origin: Vector2, direction: Vector2) -> void:
	var spear := SPEAR_SCENE.instantiate() as SpearProjectile
	spear.process_mode = Node.PROCESS_MODE_PAUSABLE
	spear.global_position = origin
	spear.direction = direction.normalized()
	var _spear_cp_bonus: float = float(max(0, _get_combat_power() - BASE_COMBAT_POWER)) * 0.015
	spear.damage = player.spear_damage + progression.get_damage_bonus() + _spear_cp_bonus
	projectiles.add_child(spear)


# Tính lượng thể lực hồi khi hút, tăng theo loại thuốc + cấp điếu
func _get_tobacco_stamina_gain(tobacco_type: String, pipe_tier: int) -> float:
	var base: float = 22.0
	match tobacco_type:
		"vinh_bao": base = 28.0
		"tien_lang": base = 36.0
	return base + float(pipe_tier) * 2.0


func _on_player_smoke_used(position: Vector2) -> void:
	var pipe_tier: int = progression.smoke_tier
	var tobacco_type: String = progression.consume_best_tobacco_for_tier(pipe_tier)
	if tobacco_type == "":
		hint_label.text = "Hết thuốc lào! Không thể dùng điếu cày."
		return

	# Hồi thể lực theo loại thuốc và cấp điếu
	var stamina_gain: float = _get_tobacco_stamina_gain(tobacco_type, pipe_tier)
	if player != null:
		player.recover_stamina(stamina_gain)

	var stun_time := progression.get_smoke_stun_time() * progression.get_tobacco_power_multiplier(tobacco_type)
	for node in get_tree().get_nodes_in_group("enemy"):
		if node is GangEnemy:
			var enemy := node as GangEnemy
			if enemy.global_position.distance_to(position) <= 180.0:
				enemy.apply_stun(stun_time)

	var buff_summary: String = _apply_smoke_combo_buff(tobacco_type, pipe_tier)

	hint_label.text = "Hút %s (Điếu T%d) | còn %d điếu" % [
		progression.get_tobacco_display_name(tobacco_type),
		pipe_tier,
		progression.get_total_tobacco()
	]
	_show_top_notice("💨 %s · T%d | +%.0f⚡ %s" % [
		progression.get_tobacco_display_name(tobacco_type),
		pipe_tier,
		stamina_gain,
		buff_summary
	], 2.8)


func _on_player_died() -> void:
	if run_manager.current_world == "hub":
		_is_restoring_save = true  # chặn mọi auto-save kích hoạt sau đây
		if FileAccess.file_exists(SAVE_FILE_PATH):
			DirAccess.remove_absolute(SAVE_FILE_PATH)
		_show_hub_death_and_restart()
		return
	var lost := 0
	if run_manager.current_world == "darkworld":
		lost = run_manager.on_player_death()
		_show_darkworld_defeat_notice(lost)
	_withdraw_to_hub(true, lost)


func _withdraw_to_hub(from_death: bool, lost_money: int) -> void:
	if _bag_open:
		_bag_open = false
		backpack_panel.visible = false
	_close_dark_map_selector(false)
	_close_butcher_menu(false)
	get_tree().paused = false
	_enter_hub(false)
	player.heal_full()

	if from_death:
		hint_label.text = "☠️ -%dk" % lost_money
	else:
		hint_label.text = "✅ Về làng an toàn"

	_update_hud()
	if !_is_restoring_save:
		_save_game(false)


func _on_money_changed(_money: int) -> void:
	_update_hud()
	if !_is_restoring_save:
		_save_game(false)


func _on_progression_changed() -> void:
	_apply_player_modifiers()
	run_manager.set_loss_reduction(progression.get_backpack_loss_reduction())
	_update_hud()
	_update_bag_panel()
	if !_is_restoring_save:
		_save_game(false)


func _apply_player_modifiers() -> void:
	if player == null or progression == null:
		return
	var _cp_bonus: float = float(max(0, _get_combat_power() - BASE_COMBAT_POWER)) * 0.015
	player.set_upgrade_modifiers(
		progression.get_damage_bonus() + _cp_bonus + _smoke_buff_damage_bonus + _chili_buff_damage_bonus,
		progression.get_crit_bonus() + _smoke_buff_crit_bonus + _chili_buff_crit_bonus,
		progression.get_armor_damage_reduction() + _smoke_buff_armor_bonus
	)


func _clear_smoke_combo_buff() -> void:
	_smoke_buff_damage_bonus = 0.0
	_smoke_buff_crit_bonus = 0.0
	_smoke_buff_armor_bonus = 0.0
	_smoke_buff_timer = 0.0
	_apply_player_modifiers()


func _clear_chili_buff() -> void:
	_chili_buff_damage_bonus = 0.0
	_chili_buff_crit_bonus = 0.0
	_chili_buff_timer = 0.0
	_apply_player_modifiers()


# ─── Xử LÝ ỜT (hotkey + dùng từ ba lô) ────────────────────────────────────────
func _use_chili(chili_type: String) -> void:
	if player == null or progression == null:
		return
	if _chili_cd > 0.0:
		_show_top_notice("🌶️ Hồi chiẼu: %.1fs" % _chili_cd, 0.8)
		return
	if !progression.consume_chili(chili_type):
		_show_top_notice(EMPTY_ITEM_NOTICE)
		return

	_chili_cd = CHILI_USE_CD

	var stun_range: float = float(CHILI_STUN_RANGE.get(chili_type, 150.0))
	var stun_time: float  = float(CHILI_STUN_DURATION.get(chili_type, 1.5))
	var buff_dur: float   = float(CHILI_BUFF_DURATION.get(chili_type, 8.0))
	var buff_dmg: float   = float(CHILI_BUFF_DAMAGE.get(chili_type, 1.0))
	var buff_crit: float  = float(CHILI_BUFF_CRIT.get(chili_type, 0.0))
	var display: String   = String(CHILI_DISPLAY_NAME.get(chili_type, "Ót"))

	# Choáng tất cả địch trong tầm
	var stunned_count: int = 0
	for node in get_tree().get_nodes_in_group("enemy"):
		if node is GangEnemy:
			var enemy := node as GangEnemy
			if enemy.global_position.distance_to(player.global_position) <= stun_range:
				enemy.apply_stun(stun_time)
				stunned_count += 1

	# Buff tấn công tạm thời cho người chơi
	_chili_buff_damage_bonus = buff_dmg
	_chili_buff_crit_bonus   = buff_crit
	_chili_buff_timer        = buff_dur
	_apply_player_modifiers()

	# Thông báo chi tiết
	var stat_str: String = "+%.1f⚔️" % buff_dmg
	if buff_crit > 0.0:
		stat_str += " +%d%%💥" % int(round(buff_crit * 100.0))
	_show_top_notice("🌶️ %s | choáng %.1fs (×%d) | %s trong %.0fs" % [
		display, stun_time, stunned_count, stat_str, buff_dur
	], 2.5)
	hint_label.text = "🌶️ %s tung ra! (%d còn lại)" % [display, int(progression.chili_levels.get(chili_type, 0))]
	_update_hud()
	_update_bag_panel()


# Áp dụng buff và trả về chuỗi tóm tắt chỉ số để hiển thị trên màn hình
func _apply_smoke_combo_buff(tobacco_type: String, pipe_tier: int) -> String:
	var duration: float = 10.0 + float(pipe_tier) * 1.2
	var damage_bonus: float = 0.0
	var crit_bonus: float = 0.0
	var armor_bonus: float = 0.0

	# Chỉ số buff theo từng loại thuốc (nghe_an < vinh_bao < tien_lang)
	match tobacco_type:
		"nghe_an":
			# Nghệ An: tập trung tấn công + chút phòng thủ
			damage_bonus = 1.0 + float(pipe_tier) * 0.45
			armor_bonus  = 0.015 + float(pipe_tier) * 0.005
		"vinh_bao":
			# Vĩnh Bảo: tấn công + xác suất chí mạng
			damage_bonus = 1.8 + float(pipe_tier) * 0.5
			crit_bonus   = 0.01  + float(pipe_tier) * 0.003
		"tien_lang":
			# Tiên Lãng: tấn công + chí mạng + phòng thủ (toàn diện)
			damage_bonus = 2.4 + float(pipe_tier) * 0.55
			crit_bonus   = 0.02 + float(pipe_tier) * 0.004
			armor_bonus  = 0.01 + float(pipe_tier) * 0.003

	# Kiểm tra combo: đúng loại thuốc ưa của cấp điếu → buff cộng thêm
	var preferred_tobacco: String = "nghe_an"
	if pipe_tier <= 2:
		preferred_tobacco = "nghe_an"
	elif pipe_tier <= 4:
		preferred_tobacco = "vinh_bao"
	else:
		preferred_tobacco = "tien_lang"

	var is_combo: bool = (tobacco_type == preferred_tobacco)
	if is_combo:
		damage_bonus += 1.2
		crit_bonus   += 0.01
		armor_bonus  += 0.01
		duration += 2.0

	_smoke_buff_damage_bonus = damage_bonus
	_smoke_buff_crit_bonus   = crit_bonus
	_smoke_buff_armor_bonus  = armor_bonus
	_smoke_buff_timer = duration
	_apply_player_modifiers()

	# Tạo chuỗi tóm tắt chỉ số
	var parts: PackedStringArray = []
	if damage_bonus > 0.0:
		parts.append("+%.1f⚔️" % damage_bonus)
	if crit_bonus > 0.0:
		parts.append("+%d%%💥" % int(round(crit_bonus * 100.0)))
	if armor_bonus > 0.0:
		parts.append("+%d%%🛡️" % int(round(armor_bonus * 100.0)))
	parts.append("%.0fs⏱" % duration)
	var summary: String = " ".join(parts)
	if is_combo:
		summary = "✨COMBO! " + summary
	return summary


func _on_player_health_changed(current: float, max_value: float) -> void:
	if player != null and !_is_processing_meat_heal and current < _last_player_hp and current > 0.0:
		_try_auto_consume_meat(current, max_value)
	_last_player_hp = current
	_update_hud()
	_update_bag_panel()


func _try_auto_consume_meat(current: float, max_value: float) -> void:
	if progression == null or player == null:
		return
	if run_manager == null or run_manager.current_world != "darkworld":
		return
	if current >= max_value * 0.85:
		return

	var consumed_type: String = progression.consume_best_meat()
	if consumed_type == "":
		return

	var heal_amount: float = progression.get_meat_heal_amount(consumed_type)
	if heal_amount <= 0.0:
		return

	_is_processing_meat_heal = true
	player.heal(heal_amount)
	_is_processing_meat_heal = false
	_last_player_hp = player.hp


func _get_hub_stall_display_name(stall_id: String) -> String:
	match stall_id:
		"sap_thit":
			return "Sạp thịt"
		"sap_rau":
			return "Sạp rau"
		"quan_tra":
			return "Quán trà đá"
		"tap_hoa":
			return "Tiệm tạp hóa"
		_:
			return "Sạp hàng"


func _is_stall_repair_confirm_open() -> bool:
	return _stall_repair_confirm_dialog != null and _stall_repair_confirm_dialog.visible


func _open_stall_repair_confirm(stall_id: String) -> void:
	if stall_id.is_empty():
		return
	if _stall_repair_confirm_dialog == null:
		_setup_stall_repair_confirm_dialog()
	if _stall_repair_confirm_dialog == null:
		return
		
	_pending_repair_stall_id = stall_id
	var stall_name: String = _get_hub_stall_display_name(stall_id)
	
	if _stall_repair_body_label != null:
		_stall_repair_body_label.text = "Bạn có muốn sửa %s không?\nCần chi phí là %dk." % [stall_name, HUB_STALL_REPAIR_COST]
	if _stall_repair_ok_btn != null:
		_stall_repair_ok_btn.text = "Sửa ngay (-%dk)" % HUB_STALL_REPAIR_COST
	
	# Tính toán căn giữa tuyệt đối dựa trên kích thước thực tế
	var viewport_size := get_viewport_rect().size
	_stall_repair_confirm_dialog.position = (viewport_size - _stall_repair_confirm_dialog.size) / 2.0
	
	if _stall_repair_bg_dim != null:
		_stall_repair_bg_dim.visible = true
		_stall_repair_bg_dim.modulate.a = 0.0
	
	_stall_repair_confirm_dialog.visible = true
	_stall_repair_confirm_dialog.scale = Vector2(0.85, 0.85)
	_stall_repair_confirm_dialog.modulate.a = 0.0
	
	var tw := create_tween().set_parallel(true).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(_stall_repair_confirm_dialog, "scale", Vector2.ONE, 0.3)
	tw.tween_property(_stall_repair_confirm_dialog, "modulate:a", 1.0, 0.25)
	if _stall_repair_bg_dim != null:
		tw.tween_property(_stall_repair_bg_dim, "modulate:a", 1.0, 0.2)


func _close_stall_repair_confirm() -> void:
	if _stall_repair_confirm_dialog == null or !_stall_repair_confirm_dialog.visible:
		return
	
	var tw := create_tween().set_parallel(true).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
	tw.tween_property(_stall_repair_confirm_dialog, "scale", Vector2(0.9, 0.9), 0.15)
	tw.tween_property(_stall_repair_confirm_dialog, "modulate:a", 0.0, 0.15)
	if _stall_repair_bg_dim != null:
		tw.tween_property(_stall_repair_bg_dim, "modulate:a", 0.0, 0.15)
	
	tw.chain().tween_callback(func():
		_stall_repair_confirm_dialog.visible = false
		if _stall_repair_bg_dim != null:
			_stall_repair_bg_dim.visible = false
	)


func _on_stall_repair_confirmed() -> void:
	var stall_id: String = _pending_repair_stall_id
	_pending_repair_stall_id = ""
	_close_stall_repair_confirm()
	if stall_id.is_empty() or hub_world == null:
		return
	if hub_world.has_method("is_stall_destroyed") and !bool(hub_world.call("is_stall_destroyed", stall_id)):
		_show_top_notice("%s đã được sửa rồi." % _get_hub_stall_display_name(stall_id), 0.9)
		return
	if !run_manager.spend_money(HUB_STALL_REPAIR_COST):
		_show_top_notice("💸 Cần %dk để sửa %s." % [HUB_STALL_REPAIR_COST, _get_hub_stall_display_name(stall_id)], 1.1)
		return
	var repaired: bool = false
	if hub_world.has_method("repair_stall"):
		repaired = bool(hub_world.call("repair_stall", stall_id))
	if repaired:
		_update_hud()
		_show_top_notice("🛠️ Đã sửa %s (-%dk)." % [_get_hub_stall_display_name(stall_id), HUB_STALL_REPAIR_COST], 1.25)
		return
	run_manager.add_money(HUB_STALL_REPAIR_COST)
	_show_top_notice("Không thể sửa sạp lúc này.", 0.95)


func _on_stall_repair_canceled() -> void:
	_pending_repair_stall_id = ""
	_close_stall_repair_confirm()


func _handle_hub_interaction() -> bool:
	var destroyed_stall: String = ""
	if hub_world != null and hub_world.has_method("get_near_destroyed_stall"):
		destroyed_stall = String(hub_world.call("get_near_destroyed_stall", player.global_position))
	if !destroyed_stall.is_empty():
		_open_stall_repair_confirm(destroyed_stall)
		return true

	var stall: String = String(hub_world.get_near_stall(player.global_position))
	if stall == "":
		var npc_dialog_data: Dictionary = hub_world.get_near_npc_dialog_data_with_context(player.global_position, {
			"money": run_manager.money,
			"smoke_tier": progression.smoke_tier,
			"armor_level": progression.armor_level,
			"backpack_level": progression.backpack_level
		})
		if !npc_dialog_data.is_empty():
			var npc_role: String = String(npc_dialog_data.get("role", ""))
			if npc_role == "butcher":
				_open_butcher_menu()
				return true
			if npc_role == "veggie":
				_open_veggie_menu()
				return true
			if npc_role == "tea":
				_open_tea_menu()
				return true
			if npc_role == "shop":
				_open_grocery_menu()
				return true
			_show_dialogue(
				String(npc_dialog_data.get("name", "Người dân chợ")),
				String(npc_dialog_data.get("line", "..."))
			)
			return true
		return false

	match stall:
		"sap_thit":
			_open_butcher_menu()
			return true
		"sap_rau":
			_open_veggie_menu()
			return true
		"quan_tra":
			_open_tea_menu()
			return true
		"tap_hoa":
			_open_grocery_menu()
			return true

	return false


func _update_hud() -> void:
	if player == null:
		return

	var combat_power: int = _get_combat_power()
	var world_name: String = "Địa bàn băng đảng"
	if run_manager.current_world == "hub":
		world_name = "Chợ chiều"
	elif run_manager.current_world == "darkworld" and dark_world != null:
		world_name = dark_world.get_active_map_name()
	hud_label.text = "%s   ⭐ Lv.%d   ❤️ %.0f/%.0f   ⚡ %.0f/%.0f   💵 %dk   ⚔️ %d   💨 T%d   🛡️ %d/3   ⛑️ %d/3   🎒 %d/3" % [
		world_name,
		progression.character_level,
		player.hp,
		player.hp_max,
		player.stamina,
		player.stamina_max,
		run_manager.money,
		combat_power,
		progression.smoke_tier,
		progression.armor_level,
		progression.helmet_level,
		progression.backpack_level
	]
	_rebuild_hud_icon_hover_ranges()
	_fit_top_cards()


func _rebuild_hud_icon_hover_ranges() -> void:
	_hud_icon_hover_ranges.clear()
	if hud_label == null:
		return

	var font: Font = hud_label.get_theme_font("font")
	if font == null:
		return

	var font_size: int = hud_label.get_theme_font_size("font_size")
	if font_size <= 0:
		font_size = 16

	var icon_tips: Dictionary = {
		"⭐": "Cấp nhân vật",
		"❤️": "Máu",
		"⚡": "Thể lực",
		"💵": "Tiền",
		"⚔️": "Lực chiến",
		"💨": "Cấp Điếu cày",
		"🛡️": "Giáp",
		"⛑️": "Mũ",
		"🎒": "Ba lô"
	}

	var full_text: String = hud_label.text
	for icon_variant in icon_tips.keys():
		var icon: String = String(icon_variant)
		var idx: int = full_text.find(icon)
		if idx < 0:
			continue

		var prefix: String = full_text.substr(0, idx)
		var start_x: float = font.get_string_size(prefix, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		var icon_width: float = font.get_string_size(icon, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		_hud_icon_hover_ranges.append({
			"min_x": start_x - 2.0,
			"max_x": start_x + icon_width + 2.0,
			"tip": String(icon_tips.get(icon, ""))
		})


func _on_hud_label_gui_input(event: InputEvent) -> void:
	if !(event is InputEventMouseMotion):
		return
	if hud_label == null:
		return

	var motion: InputEventMouseMotion = event as InputEventMouseMotion
	hud_label.tooltip_text = _get_hud_icon_tooltip_at(motion.position)


func _on_hud_label_mouse_exited() -> void:
	if hud_label == null:
		return
	hud_label.tooltip_text = ""


func _on_music_toggle_button_pressed() -> void:
	var is_on := AudioManager.toggle_bgm()
	if music_toggle_button != null:
		music_toggle_button.text = "🎵" if is_on else "🔇"
		music_toggle_button.tooltip_text = "Tắt nhạc nền" if is_on else "Bật nhạc nền"


func _on_save_game_button_pressed() -> void:
	_save_game(true)


func _on_back_to_menu_button_pressed() -> void:
	_save_game(false)
	get_tree().change_scene_to_file(START_MENU_SCENE_PATH)


func _get_hud_icon_tooltip_at(local_pos: Vector2) -> String:
	if hud_label == null:
		return ""
	if local_pos.y < 0.0 or local_pos.y > hud_label.size.y:
		return ""

	for range_data in _hud_icon_hover_ranges:
		var min_x: float = float(range_data.get("min_x", -1.0))
		var max_x: float = float(range_data.get("max_x", -1.0))
		if local_pos.x >= min_x and local_pos.x <= max_x:
			return String(range_data.get("tip", ""))

	return ""


func _fit_top_cards() -> void:
	if hud_card == null or hint_card == null or hud_label == null or hint_label == null:
		return

	var left_margin: float = 20.0
	var right_margin: float = 14.0
	var hud_inner_padding: float = 14.0
	var hint_inner_padding: float = 12.0

	var viewport_width: float = get_viewport_rect().size.x
	var hud_min_width: float = 260.0
	var hud_max_width: float = maxf(hud_min_width, viewport_width - left_margin - right_margin)
	if top_action_buttons != null and top_action_buttons.visible:
		hud_max_width = maxf(hud_min_width, top_action_buttons.position.x - left_margin - 4.0)

	var hud_text_max_width: float = maxf(80.0, hud_max_width - (hud_inner_padding * 2.0))
	var hud_font_size: int = _fit_label_font_to_width(hud_label, hud_label.text, hud_text_max_width - 4.0, 16, 12)
	var hud_text_width: float = _measure_label_text_width_at_size(hud_label, hud_label.text, hud_font_size)
	var hud_width: float = clampf(hud_text_width + (hud_inner_padding * 2.0), hud_min_width, hud_max_width)
	hud_card.position = Vector2(left_margin, 10)
	hud_card.size = Vector2(hud_width, 46)
	hud_label.position = Vector2(left_margin + hud_inner_padding, 21)
	hud_label.size = Vector2(hud_width - (hud_inner_padding * 2.0), 32)
	hud_label.clip_text = true

	var hint_min_width: float = 96.0
	var hint_max_width: float = maxf(hint_min_width, viewport_width - left_margin - right_margin)
	if boss_hud_panel != null and boss_hud_panel.visible:
		hint_max_width = maxf(hint_min_width, boss_hud_panel.position.x - left_margin - 4.0)

	var hint_text_max_width: float = maxf(60.0, hint_max_width - (hint_inner_padding * 2.0))
	var hint_font_size: int = _fit_label_font_to_width(hint_label, hint_label.text, hint_text_max_width - 4.0, 14, 11)
	var hint_text_width: float = _measure_label_text_width_at_size(hint_label, hint_label.text, hint_font_size)
	var hint_width: float = clampf(hint_text_width + (hint_inner_padding * 2.0), hint_min_width, hint_max_width)
	hint_card.position = Vector2(left_margin, 60)
	hint_card.size = Vector2(hint_width, 38)
	hint_label.position = Vector2(left_margin + hint_inner_padding, 66)
	hint_label.size = Vector2(hint_width - (hint_inner_padding * 2.0), 26)
	hint_label.clip_text = true

	if boss_hud_panel != null and boss_hud_panel.visible:
		boss_hud_panel.position = Vector2(maxf(16.0, get_viewport_rect().size.x - boss_hud_panel.size.x - 14.0), 60.0)

	if top_action_buttons != null:
		top_action_buttons.position = Vector2(maxf(16.0, get_viewport_rect().size.x - top_action_buttons.size.x - 14.0), 10.0)


func _hide_boss_hud() -> void:
	if boss_hud_panel != null:
		boss_hud_panel.visible = false


func _update_boss_hud() -> void:
	if boss_hud_panel == null or boss_name_label == null or boss_health_bar == null:
		return
	if run_manager == null or player == null or run_manager.current_world != "darkworld":
		_hide_boss_hud()
		return

	var closest_boss: GangEnemy
	var closest_distance: float = INF
	for node in get_tree().get_nodes_in_group("boss_enemy"):
		if !(node is GangEnemy):
			continue
		var boss := node as GangEnemy
		if boss.hp <= 0.0:
			continue
		var distance: float = boss.global_position.distance_to(player.global_position)
		if distance < closest_distance:
			closest_distance = distance
			closest_boss = boss

	if closest_boss == null:
		_hide_boss_hud()
		return

	boss_hud_panel.visible = true
	boss_hud_panel.size = Vector2(360.0, 52.0)
	boss_hud_panel.position = Vector2(maxf(16.0, get_viewport_rect().size.x - boss_hud_panel.size.x - 14.0), 60.0)
	boss_name_label.text = "👑 %s" % closest_boss.enemy_name
	boss_health_bar.value = clampf((closest_boss.hp / maxf(1.0, closest_boss.hp_max)) * 100.0, 0.0, 100.0)


func _toggle_bag() -> void:
	_set_bag_open(!_bag_open)


func _set_bag_open(open: bool) -> void:
	if open and _butcher_menu_open:
		_close_butcher_menu(false)
	if _bag_open == open:
		return
	_bag_open = open
	if _bag_open:
		if player != null:
			player.velocity = Vector2.ZERO
		_fit_backpack_panel_to_content()
	backpack_panel.visible = _bag_open
	get_tree().paused = _bag_open
	_update_bag_panel()


func _update_bag_panel() -> void:
	if bag_stats_label == null or equipment_items_box == null or chili_items_box == null or tobacco_items_box == null or meat_items_box == null or bag_effects_label == null or progression == null:
		return
	var armor_power: int = max(0, progression.armor_level) * ARMOR_POWER_PER_LEVEL
	var helmet_power: int = max(0, progression.helmet_level) * HELMET_POWER_PER_LEVEL
	var exp_needed: int = progression.get_exp_needed_for_next_level()
	var exp_text: String = "MAX" if progression.character_level >= 30 else "%d/%d" % [progression.character_exp, exp_needed]
	bag_stats_label.text = "⭐ Cấp %d  (EXP %s)\n⚔️ Lực chiến %d\n🛡️ Giáp Lv.%d/3  (+%d LC)\n⛑️ Mũ Lv.%d/3  (+%d LC)" % [
		progression.character_level,
		exp_text,
		_get_combat_power(),
		progression.armor_level,
		armor_power,
		progression.helmet_level,
		helmet_power
	]

	bag_effects_label.text = "🧱 Giảm sát thương: %d%%    💫 Kháng choáng: %d%%    🪙 Giảm mất tiền khi chết: %d%%" % [
		int(round(progression.get_armor_damage_reduction() * 100.0)),
		int(round(progression.get_helmet_stun_resist() * 100.0)),
		int(round(progression.get_backpack_loss_reduction() * 100.0))
	]

	_rebuild_inventory_item_buttons()

	_fit_backpack_panel_to_content()


func _rebuild_inventory_item_buttons() -> void:
	var dao_level: int = progression.cleaver_level
	var phong_lon_level: int = progression.spear_level

	_clear_item_box(meat_items_box)
	_clear_item_box(tobacco_items_box)
	_clear_item_box(chili_items_box)
	_clear_item_box(equipment_items_box)

	_add_readonly_item_line(equipment_items_box, "• Dao phay Lv.%d/10" % dao_level)
	_add_readonly_item_line(equipment_items_box, "• Phóng lợn Lv.%d/10" % phong_lon_level)
	_add_readonly_item_line(equipment_items_box, "• Điếu cày Lv.%d" % progression.smoke_tier)
	_add_readonly_item_line(equipment_items_box, "  ↳ +%d LC từ Dao phay" % _get_cleaver_power(dao_level))
	_add_readonly_item_line(equipment_items_box, "  ↳ +%d LC từ Phóng lợn" % _get_spear_power(phong_lon_level))

	_add_inventory_item_button(meat_items_box, "meat", "thit_ga", "Thịt gà", progression.get_meat_count("thit_ga"))
	_add_inventory_item_button(meat_items_box, "meat", "thit_bo", "Thịt bò", progression.get_meat_count("thit_bo"))
	_add_inventory_item_button(meat_items_box, "meat", "thit_lon", "Thịt lợn", progression.get_meat_count("thit_lon"))

	_add_inventory_item_button(tobacco_items_box, "tobacco", "tien_lang", "Tiên Lãng", progression.get_tobacco_count("tien_lang"))
	_add_inventory_item_button(tobacco_items_box, "tobacco", "vinh_bao", "Vĩnh Bảo", progression.get_tobacco_count("vinh_bao"))
	_add_inventory_item_button(tobacco_items_box, "tobacco", "nghe_an", "Nghệ An", progression.get_tobacco_count("nghe_an"))

	_add_inventory_item_button(chili_items_box, "veggie", "rau_song", "Rau sống", progression.get_veggie_count("rau_song"))
	_add_inventory_item_button(chili_items_box, "veggie", "rau_xanh", "Rau xanh", progression.get_veggie_count("rau_xanh"))
	_add_inventory_item_button(chili_items_box, "chili", "ot_hiem", "Ớt hiểm", int(progression.chili_levels.get("ot_hiem", 0)))
	_add_inventory_item_button(chili_items_box, "chili", "ot_ngam", "Ớt ngâm", int(progression.chili_levels.get("ot_ngam", 0)))
	_add_inventory_item_button(chili_items_box, "chili", "ot_bot", "Ớt bột", int(progression.chili_levels.get("ot_bot", 0)))
	_add_inventory_item_button(chili_items_box, "chili", "ot_kho", "Ớt khô", int(progression.chili_levels.get("ot_kho", 0)))


func _get_combat_power() -> int:
	if progression == null:
		return BASE_COMBAT_POWER
	var total: int = BASE_COMBAT_POWER
	total += max(0, progression.character_level - 1) * CHARACTER_LEVEL_POWER_PER_LEVEL
	total += _get_cleaver_power(progression.cleaver_level)
	total += _get_spear_power(progression.spear_level)
	total += max(0, progression.armor_level) * ARMOR_POWER_PER_LEVEL
	total += max(0, progression.helmet_level) * HELMET_POWER_PER_LEVEL
	if _smoke_buff_timer > 0.0:
		total += int(round(_smoke_buff_damage_bonus * 18.0 + _smoke_buff_crit_bonus * 800.0 + _smoke_buff_armor_bonus * 1100.0))
	if _chili_buff_timer > 0.0:
		total += int(round(_chili_buff_damage_bonus * 18.0 + _chili_buff_crit_bonus * 800.0))
	return total


func _get_cleaver_power(level: int) -> int:
	if level <= 0:
		return 0
	return CLEAVER_POWER_BASE + max(0, level - 1) * CLEAVER_POWER_PER_LEVEL


func _get_spear_power(level: int) -> int:
	if level <= 0:
		return 0
	return SPEAR_POWER_BASE + max(0, level - 1) * SPEAR_POWER_PER_LEVEL


func _clear_item_box(box: VBoxContainer) -> void:
	if box == null:
		return
	for child in box.get_children():
		box.remove_child(child)
		child.queue_free()


func _add_inventory_item_button(box: VBoxContainer, category: String, item_id: String, item_name: String, count: int) -> void:
	if box == null:
		return

	var item_button := Button.new()
	item_button.flat = true
	item_button.text = "• %s x%d" % [item_name, count]
	item_button.alignment = HORIZONTAL_ALIGNMENT_LEFT
	item_button.custom_minimum_size = Vector2(0.0, 26.0)
	item_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	item_button.add_theme_font_size_override("font_size", 15)
	item_button.add_theme_color_override("font_color", Color(0.9, 0.94, 0.98, 1))
	item_button.mouse_entered.connect(_on_inventory_item_hovered.bind(item_button))
	item_button.mouse_exited.connect(_on_inventory_item_unhovered.bind(item_button))
	item_button.pressed.connect(_on_inventory_item_pressed.bind(category, item_id, item_name))
	box.add_child(item_button)


func _add_readonly_item_line(box: VBoxContainer, line_text: String) -> void:
	if box == null:
		return
	var line_label := Label.new()
	line_label.text = line_text
	line_label.add_theme_font_size_override("font_size", 15)
	line_label.add_theme_color_override("font_color", Color(0.9, 0.94, 0.98, 1))
	box.add_child(line_label)


func _on_inventory_item_hovered(item_button: Button) -> void:
	if item_button == null:
		return
	item_button.add_theme_color_override("font_color", Color(1.0, 0.97, 0.78, 1.0))


func _on_inventory_item_unhovered(item_button: Button) -> void:
	if item_button == null:
		return
	item_button.add_theme_color_override("font_color", Color(0.9, 0.94, 0.98, 1))


func _on_inventory_item_pressed(category: String, item_id: String, item_name: String) -> void:
	if progression == null:
		return

	match category:
		"meat":
			if player != null and player.hp >= player.hp_max - 0.01:
				_show_top_notice("Máu đã đầy, không thể dùng thêm thịt.")
				return
			if !progression.consume_meat(item_id):
				_show_top_notice(EMPTY_ITEM_NOTICE)
				return
			var heal_amount: float = progression.get_meat_heal_amount(item_id)
			if player != null and heal_amount > 0.0 and player.hp > 0.0:
				_is_processing_meat_heal = true
				player.heal(heal_amount)
				_is_processing_meat_heal = false
				_last_player_hp = player.hp
			hint_label.text = "Đã dùng %s." % item_name
		"tobacco":
			if !progression.consume_tobacco(item_id):
				_show_top_notice(EMPTY_ITEM_NOTICE)
				return
			# Hồi thể lực theo loại thuốc + cấp điếu (dùng thủ công từ ba lô)
			var bag_pipe_tier: int = progression.smoke_tier
			var bag_stamina_gain: float = _get_tobacco_stamina_gain(item_id, bag_pipe_tier)
			if player != null:
				player.recover_stamina(bag_stamina_gain)
			# Áp dụng buff chiến đấu giống dùng điếu cày
			var bag_buff: String = _apply_smoke_combo_buff(item_id, bag_pipe_tier)
			hint_label.text = "Đã dùng %s (+%.0f⚡)." % [item_name, bag_stamina_gain]
			_show_top_notice("💨 %s · T%d | +%.0f⚡ %s" % [
				item_name, bag_pipe_tier, bag_stamina_gain, bag_buff
			], 2.8)
		"chili":
			_use_chili(item_id)
			return  # _use_chili đã gọi _update_hud/_update_bag_panel
		"veggie":
			if player != null and player.stamina >= player.stamina_max - 0.01:
				_show_top_notice("Năng lượng đã đầy, không thể dùng thêm rau.")
				return
			if !progression.consume_veggie(item_id):
				_show_top_notice(EMPTY_ITEM_NOTICE)
				return
			if player != null:
				var recover_amount: float = progression.get_veggie_stamina_recover(item_id)
				player.recover_stamina(recover_amount)
			hint_label.text = "Đã dùng %s." % item_name
		_:
			return

	_update_hud()
	_update_bag_panel()


func _fit_backpack_panel_to_content() -> void:
	if backpack_panel == null:
		return

	var min_pos := Vector2(INF, INF)
	var max_pos := Vector2(-INF, -INF)

	for child in backpack_panel.get_children():
		if !(child is Control):
			continue
		var control := child as Control
		if !control.visible:
			continue
		min_pos.x = minf(min_pos.x, control.position.x)
		min_pos.y = minf(min_pos.y, control.position.y)
		max_pos.x = maxf(max_pos.x, control.position.x + control.size.x)
		max_pos.y = maxf(max_pos.y, control.position.y + control.size.y)

	if !is_finite(min_pos.x) or !is_finite(min_pos.y):
		return

	var panel_width: float = clampf(max_pos.x + 20.0, 560.0, 1180.0)
	var panel_height: float = clampf(max_pos.y + 22.0, 260.0, 650.0)
	var viewport_width: float = get_viewport_rect().size.x

	backpack_panel.position = Vector2((viewport_width - panel_width) * 0.5, 112.0)
	backpack_panel.size = Vector2(panel_width, panel_height)


func _open_butcher_menu() -> void:
	_open_market_menu("butcher")


func _open_veggie_menu() -> void:
	_open_market_menu("veggie")


func _open_tea_menu() -> void:
	_open_market_menu("tea")


func _open_grocery_menu() -> void:
	_open_market_menu("grocery")


func _open_dark_map_selector() -> void:
	if dark_map_select_panel == null:
		return
	if _bag_open:
		_set_bag_open(false)
	if _butcher_menu_open:
		_close_butcher_menu(false)
	_refresh_dark_map_selector()
	_map_select_open = true
	dark_map_select_panel.visible = true
	get_tree().paused = true


func _close_dark_map_selector(restore_pause: bool = true) -> void:
	_map_select_open = false
	if dark_map_select_panel != null:
		dark_map_select_panel.visible = false
	if restore_pause and !_bag_open and !_butcher_menu_open and !_dino_game_open:
		get_tree().paused = false


func _start_selected_dark_map() -> void:
	if _dark_map_ids.is_empty():
		return
	var selected_index: int = clampi(_current_dark_map_index, 0, _dark_map_ids.size() - 1)
	var map_id: String = _dark_map_ids[selected_index]
	if !_is_map_unlocked(map_id, selected_index):
		var prev_name: String = ""
		if selected_index > 0:
			for entry in dark_world.get_map_entries():
				if String(entry.get("id", "")) == _dark_map_ids[selected_index - 1]:
					prev_name = String(entry.get("title", "Lv truoc"))
					break
		_show_top_notice("Khoa", 2.5)
		return
	if !dark_world.set_active_map(map_id):
		return
	_close_dark_map_selector(false)
	_enter_dark_world()

func _open_market_menu(mode: String) -> void:
	if butcher_menu_panel == null:
		return
	if _bag_open:
		_set_bag_open(false)
	_configure_market_menu_for_mode(mode)
	_rebuild_buy_options_for_current_mode()
	_butcher_menu_open = true
	_butcher_close_grace_timer = 0.20
	butcher_menu_panel.visible = true
	if butcher_buy_panel != null:
		butcher_buy_panel.visible = false
	_update_butcher_price_label()
	get_tree().paused = true


func _close_butcher_menu(restore_pause: bool = true) -> void:
	if !_butcher_menu_open and (butcher_menu_panel == null or !butcher_menu_panel.visible):
		return
	_butcher_menu_open = false
	_butcher_close_grace_timer = 0.0
	if butcher_menu_panel != null:
		butcher_menu_panel.visible = false
	if butcher_buy_panel != null:
		butcher_buy_panel.visible = false
	if restore_pause and !_bag_open:
		get_tree().paused = false


func _on_butcher_talk_pressed() -> void:
	_close_butcher_menu()
	if _market_menu_mode == "veggie":
		_show_dialogue("Bạn & Chị Sạp Rau", _get_veggie_fun_chat())
		return
	if _market_menu_mode == "tea":
		_show_dialogue("Bạn & Cô Bán Trà", _get_tea_fun_chat_with_context(run_manager.money))
		return
	if _market_menu_mode == "grocery":
		_show_dialogue("Bạn & Cô Tạp Hóa", _get_grocery_fun_chat())
		return
	_show_dialogue("Bạn & Anh Hàng Thịt", _get_butcher_fun_chat())


func _on_butcher_buy_pressed() -> void:
	if _market_menu_mode == "grocery":
		_open_market_trade_panel("buy")
		return
	if butcher_buy_panel != null:
		butcher_buy_panel.visible = true
	_update_butcher_price_label()


func _on_butcher_steal_pressed() -> void:
	if _market_menu_mode == "tea":
		return
	if _market_menu_mode == "grocery":
		_open_market_trade_panel("upgrade")
		return
	if _market_menu_mode == "veggie":
		_handle_veggie_steal(false)
		return

	_close_butcher_menu()
	var success: bool = randf() < STEAL_MEAT_SUCCESS_RATE
	if success:
		var picked: String = "thit_ga"
		match randi() % 3:
			0:
				picked = "thit_ga"
			1:
				picked = "thit_bo"
			2:
				picked = "thit_lon"
		progression.add_meat(picked, 1)
		var picked_name: String = _get_meat_name_for_key(picked)
		_show_top_notice("🥷 'Luộc' thịt thành công! Vớ được 1 phần %s." % picked_name, 2.0)
		hint_label.text = "Nay tay nhanh hơn điện!"
	else:
		if player != null:
			player.take_true_damage(20.0)
			hint_label.text = "💥 Chủ sạp phang cho một đòn trời giáng!"
		_show_top_notice("💢 Bị phát hiện! Chủ quật cho một trận (-20 HP).", 2.2)
		_show_dialogue("Anh Hàng Thịt", _get_butcher_caught_scold_line())


func _on_butcher_steal_second_pressed() -> void:
	if _market_menu_mode == "grocery":
		_open_market_trade_panel("sell")
		return
	if _market_menu_mode != "veggie":
		return
	_handle_veggie_steal(true)


func _on_butcher_steal_third_pressed() -> void:
	if _market_menu_mode != "grocery":
		return
	_open_dino_game_popup()


func _handle_veggie_steal(is_chili: bool) -> void:
	_close_butcher_menu()
	var success_rate: float = STEAL_CHILI_SUCCESS_RATE if is_chili else STEAL_VEGGIE_SUCCESS_RATE
	var success: bool = randf() < success_rate
	if success:
		if is_chili:
			var chili_types: Array[String] = ["ot_bot", "ot_kho", "ot_ngam", "ot_hiem"]
			var picked_chili: String = chili_types[randi() % chili_types.size()]
			progression.level_up_chili(picked_chili)
			_show_top_notice("🥷 'Băm' ớt thành công! Lấy được 1 phần %s." % _get_chili_name_for_key(picked_chili), 2.0)
		else:
			var veggie_types: Array[String] = ["rau_song", "rau_xanh"]
			var picked_veggie: String = veggie_types[randi() % veggie_types.size()]
			progression.add_veggie(picked_veggie, 1)
			_show_top_notice("🥷 'Băm' rau thành công! Lấy được 1 phần %s." % _get_buy_item_name_for_key(picked_veggie), 2.0)
		hint_label.text = "Tay nhanh như chớp!"
		return

	if player != null:
		player.take_true_damage(5.0)
		hint_label.text = "💥 Bị phát hiện, dính một cú quật!"
	_show_top_notice("💢 Băm trượt! Bị phát hiện (-5 HP).", 2.2)
	_show_dialogue("Chị Sạp Rau", _get_veggie_caught_scold_line())


func _on_butcher_confirm_buy_pressed() -> void:
	if _market_menu_mode == "grocery":
		_handle_grocery_trade_confirm()
		return

	var item_key: String = _get_selected_meat_type_key()
	var amount: int = _get_selected_kg_value()
	var unit_price: int = _get_buy_item_price(item_key)
	var total_cost: int = unit_price * amount
	if item_key.begins_with("tra_da") and player != null and player.stamina >= player.stamina_max - 0.01:
		_show_top_notice("Thể lực đã đầy, không cần uống thêm trà đá.")
		return
	if total_cost <= 0:
		_show_top_notice("Không thể mua gói này.")
		return

	if !run_manager.spend_money(total_cost):
		_show_top_notice("Không đủ tiền để mua.", 1.9)
		return

	if item_key.begins_with("thit_"):
		progression.add_meat(item_key, amount)
	elif item_key.begins_with("rau_"):
		progression.add_veggie(item_key, amount)
	elif item_key.begins_with("ot_"):
		for i in amount:
			progression.level_up_chili(item_key)
	elif item_key.begins_with("tra_da"):
		if player != null:
			var stamina_gain: float = float(TEA_STAMINA_RECOVER.get(item_key, 0.0)) * amount
			player.recover_stamina(stamina_gain)
	elif TOBACCO_PRICE_PER_UNIT.has(item_key):
		progression.add_tobacco(item_key, amount)
	_close_butcher_menu()

	var item_name: String = _get_buy_item_name_for_key(item_key)
	var unit_text: String = _get_buy_item_unit(item_key)
	hint_label.text = "Đã mua %d%s %s (-%dk)." % [amount, unit_text, item_name, total_cost]
	if amount >= 3:
		if _market_menu_mode == "veggie":
			_show_dialogue("Chị Sạp Rau", _get_veggie_bulk_buy_fun_line(amount))
		elif _market_menu_mode == "tea":
			_show_dialogue("Cô Bán Trà", _get_tea_bulk_buy_fun_line(amount, item_key))
		else:
			_show_dialogue("Anh Hàng Thịt", _get_bulk_buy_fun_line(amount))
	else:
		_show_top_notice("🛒 Mua thành công %d%s %s." % [amount, unit_text, item_name], 1.6)


func _open_market_trade_panel(action: String) -> void:
	_market_trade_action = action
	if butcher_buy_panel != null:
		butcher_buy_panel.visible = true

	if butcher_buy_title_label != null:
		if action == "buy":
			butcher_buy_title_label.text = "Mua vật phẩm"
		elif action == "upgrade":
			butcher_buy_title_label.text = "Nâng cấp vật phẩm"
		else:
			butcher_buy_title_label.text = "Bán vật phẩm"

	if butcher_type_label != null:
		butcher_type_label.text = "Loại vật phẩm"
	if butcher_kg_label != null:
		butcher_kg_label.text = "Số cấp"
	if butcher_confirm_buy_button != null:
		if action == "buy":
			butcher_confirm_buy_button.text = "Mua"
		elif action == "upgrade":
			butcher_confirm_buy_button.text = "Nâng"
		else:
			butcher_confirm_buy_button.text = "Bán"
	if butcher_kg_spin != null:
		butcher_kg_spin.min_value = 1.0
		butcher_kg_spin.max_value = 1.0
		butcher_kg_spin.value = 1.0

	_rebuild_buy_options_for_current_mode()
	_update_butcher_price_label()


func _handle_grocery_trade_confirm() -> void:
	var item_key: String = _get_selected_meat_type_key()
	if item_key == "":
		_show_top_notice("Không có vật phẩm để thao tác.")
		return

	var item_name: String = progression.get_gear_display_name(item_key)
	var trade_price: int = _get_grocery_trade_price(item_key, _market_trade_action)
	if trade_price <= 0:
		_show_top_notice("Giá vật phẩm chưa hợp lệ.")
		return

	if _market_trade_action == "sell":
		if !progression.can_decrease_gear(item_key):
			_show_top_notice("%s đang ở mức tối thiểu, không thể bán thêm." % item_name)
			return
		if !progression.decrease_gear_level(item_key):
			_show_top_notice("Bán thất bại, thử lại.")
			return
		run_manager.add_money(trade_price)
		_close_butcher_menu()
		hint_label.text = "Đã bán 1 cấp %s (+%dk)." % [item_name, trade_price]
		_show_top_notice("💸 Bán thành công %s." % item_name, 1.6)
		return

	if _market_trade_action == "upgrade":
		if !progression.can_increase_gear(item_key):
			_show_top_notice("%s đã đạt cấp tối đa." % item_name)
			return
		if !run_manager.spend_money(trade_price):
			_show_top_notice("Không đủ tiền để nâng cấp.")
			return

		var success_rate: float = _get_upgrade_success_rate(item_key)
		var chance_percent: int = int(round(success_rate * 100.0))
		if randf() <= success_rate:
			if !progression.increase_gear_level(item_key):
				run_manager.add_money(trade_price)
				_show_top_notice("Không thể nâng cấp vật phẩm này.")
				return
			hint_label.text = "Nâng %s thành công! (-%dk · %d%%)" % [item_name, trade_price, chance_percent]
			_show_top_notice("⬆️ Nâng cấp thành công %s." % item_name, 1.6)
		else:
			hint_label.text = "Nâng %s thất bại! (-%dk · %d%%)" % [item_name, trade_price, chance_percent]
			_show_top_notice("❌ Nâng cấp thất bại, cấp giữ nguyên.", 1.7)

		_rebuild_buy_options_for_current_mode()
		_update_butcher_price_label()
		return

	if !progression.can_increase_gear(item_key):
		_show_top_notice("%s đã đạt cấp tối đa." % item_name)
		return
	if !run_manager.spend_money(trade_price):
		_show_top_notice("Không đủ tiền để thao tác.")
		return
	if !progression.increase_gear_level(item_key):
		run_manager.add_money(trade_price)
		_show_top_notice("Không thể nâng cấp vật phẩm này.")
		return

	_close_butcher_menu()
	if _market_trade_action == "upgrade":
		hint_label.text = "Đã nâng 1 cấp %s (-%dk)." % [item_name, trade_price]
		_show_top_notice("⬆️ Nâng cấp %s thành công." % item_name, 1.6)
	else:
		hint_label.text = "Đã mua nâng cấp %s (-%dk)." % [item_name, trade_price]
		_show_top_notice("🛒 Mua %s thành công." % item_name, 1.6)


func _on_butcher_back_buy_pressed() -> void:
	if butcher_buy_panel != null:
		butcher_buy_panel.visible = false


func _on_butcher_buy_params_changed(_index: int) -> void:
	_update_butcher_price_label()


func _on_butcher_kg_changed(_value: float) -> void:
	_update_butcher_price_label()


func _update_butcher_price_label() -> void:
	if butcher_price_label == null:
		return
	var item_key: String = _get_selected_meat_type_key()
	if _market_menu_mode == "grocery":
		var trade_price: int = _get_grocery_trade_price(item_key, _market_trade_action)
		var item_name: String = progression.get_gear_display_name(item_key)
		if _market_trade_action == "sell":
			butcher_price_label.text = "Nhận: +%dk  (%s)" % [trade_price, item_name]
		else:
			butcher_price_label.text = "Chi: -%dk  (%s)" % [trade_price, item_name]
		return

	var amount: int = _get_selected_kg_value()
	var unit_price: int = _get_buy_item_price(item_key)
	var total_cost: int = unit_price * amount
	var unit_text: String = _get_buy_item_unit(item_key)
	butcher_price_label.text = "Tổng: %dk  (%d%s)" % [total_cost, amount, unit_text]


func _get_selected_meat_type_key() -> String:
	if butcher_meat_type_option == null:
		return "armor" if _market_menu_mode == "grocery" else "thit_ga"
	if butcher_meat_type_option.selected < 0 or butcher_meat_type_option.selected >= _buy_option_keys.size():
		return "armor" if _market_menu_mode == "grocery" else "thit_ga"
	return _buy_option_keys[butcher_meat_type_option.selected]


func _get_selected_kg_value() -> int:
	if butcher_kg_spin == null:
		return 1
	if _market_menu_mode == "grocery":
		return 1
	return maxi(1, int(round(butcher_kg_spin.value)))


func _get_meat_name_for_key(meat_type: String) -> String:
	match meat_type:
		"thit_ga":
			return "thịt gà"
		"thit_lon":
			return "thịt lợn"
		"thit_bo":
			return "thịt bò"
		"rau_song":
			return "rau sống"
		"rau_xanh":
			return "rau xanh"
		"ot_bot":
			return "ớt bột"
		"ot_kho":
			return "ớt khô"
		"ot_ngam":
			return "ớt ngâm"
		"ot_hiem":
			return "ớt hiểm"
		"tra_da_nho":
			return "trà đá cốc nhỏ"
		"tra_da_to":
			return "trà đá cốc to"
		"tien_lang":
			return "thuốc lào Tiên Lãng"
		"vinh_bao":
			return "thuốc lào Vĩnh Bảo"
		"nghe_an":
			return "thuốc lào Nghệ An"
		"armor":
			return "giáp"
		"helmet":
			return "mũ"
		"cleaver":
			return "dao phay"
		"spear":
			return "phóng lợn"
		"smoke":
			return "điếu cày"
		_:
			return "thịt"


func _get_buy_item_name_for_key(item_key: String) -> String:
	return _get_meat_name_for_key(item_key)


func _get_chili_name_for_key(chili_key: String) -> String:
	return _get_meat_name_for_key(chili_key)


func _get_buy_item_price(item_key: String) -> int:
	if _market_menu_mode == "grocery":
		return _get_grocery_trade_price(item_key, _market_trade_action)
	if item_key.begins_with("thit_"):
		return int(MEAT_PRICE_PER_KG.get(item_key, 0))
	if item_key.begins_with("rau_"):
		return int(VEGGIE_PRICE_PER_UNIT.get(item_key, 0))
	if item_key.begins_with("ot_"):
		return int(CHILI_PRICE_PER_UNIT.get(item_key, 0))
	if item_key.begins_with("tra_da"):
		return int(TEA_PRICE_PER_CUP.get(item_key, 0))
	if TOBACCO_PRICE_PER_UNIT.has(item_key):
		return int(TOBACCO_PRICE_PER_UNIT.get(item_key, 0))
	return 0


func _get_buy_item_unit(item_key: String) -> String:
	if _market_menu_mode == "grocery":
		return " cấp"
	if item_key.begins_with("thit_"):
		return "kg"
	if item_key.begins_with("tra_da"):
		return " cốc"
	if TOBACCO_PRICE_PER_UNIT.has(item_key):
		return " gói"
	return " phần"


func _get_grocery_trade_price(item_key: String, action: String) -> int:
	if action == "sell":
		return int(GROCERY_SELL_PRICE.get(item_key, 0))
	if action == "upgrade":
		return int(GROCERY_UPGRADE_PRICE.get(item_key, 0))
	return int(GROCERY_BUY_PRICE.get(item_key, 0))


func _get_upgrade_success_rate(item_key: String) -> float:
	var current_level: int = progression.get_gear_level(item_key)
	var max_level: int = progression.get_gear_max_level(item_key)
	if current_level < 0 or max_level <= 0:
		return 0.0
	if current_level >= max_level:
		return 0.0

	var next_ratio: float = float(current_level + 1) / float(max_level)
	var success_rate: float = 0.78 - next_ratio * 0.62
	return clampf(success_rate, 0.08, 0.75)


func _get_bulk_buy_fun_line(kg: int) -> String:
	if kg == 2:
		return "Em ăn khoẻ thật nha! 2kg là nồi lẩu mini rồi đó 😆"
	if kg == 3:
		return "3kg luôn á? Nhà em chắc mở tiệc tối nay hả?"
	if kg == 4:
		return "4kg rồi đó nha! Anh tưởng em nuôi cả đội bóng trong nhà luôn chứ."
	if kg == 5:
		return "5kg... trời ơi, em ăn kiểu này anh nhập thêm hàng mất thôi!"
	if kg >= 6:
		return "Mua %dkg luôn? Em không đi chợ, em đi gom kho phải không!" % kg
	return "Ăn ngon nha em!"


func _get_veggie_bulk_buy_fun_line(amount: int) -> String:
	if amount == 3:
		return "Mua 3 phần luôn hả? Hôm nay ăn sạch rau với ớt luôn rồi!"
	if amount == 4:
		return "4 phần nha, nhìn là biết em nấu món gì cũng cay cháy lưỡi!"
	if amount == 5:
		return "5 phần luôn, bữa nay bếp nhà em chắc đỏ lửa tới khuya đó 😆"
	if amount >= 6:
		return "Mua %d phần liền tay, đúng khách ruột của sạp rau!" % amount
	return "Mua vậy là đủ xài ngon lành rồi nè!"


func _get_tea_bulk_buy_fun_line(amount: int, item_key: String) -> String:
	if item_key.begins_with("tra_da"):
		if amount == 3:
			return "Ba cốc trà luôn nha! Uống xong tỉnh táo chạy map cả buổi luôn đó."
		if amount == 4:
			return "Bốn cốc rồi nè, đúng kiểu nạp năng lượng trước giờ combat!"
		if amount >= 5:
			return "Mua %d cốc liền, quán chị vui như trẩy hội luôn 😄" % amount
		return "Uống ngon và mát nha em!"

	if amount == 3:
		return "Lấy 3 gói thuốc lào luôn hả? Hút là phải ra chất đó nha!"
	if amount == 4:
		return "4 gói liền tay, đúng dân chơi điếu cày thứ thiệt!"
	if amount >= 5:
		return "Mua %d gói, chị đóng hàng kỹ cho em mang đi chiến luôn!" % amount
	return "Mua vậy là thơm lắm rồi nha!"


func _get_butcher_fun_chat() -> String:
	var talks: Array[String] = [
		"Bạn: Anh ơi thịt nay tươi không ạ?\nAnh Hàng Thịt: Tươi hơn cả tin nhắn người yêu cũ luôn em ơi 😄\nBạn: Vậy cho em miếng ngon nhất!\nAnh Hàng Thịt: Miếng ngon nhất thì anh để sẵn cho khách đẹp trai rồi!",
		"Bạn: Anh ơi em nhìn em có hợp nghề bán thịt không?\nAnh Hàng Thịt: Hợp chứ, đứng phụ anh 2 hôm là cơ tay to hơn đi gym luôn!\nBạn: Nghe hơi căng anh nhỉ...\nAnh Hàng Thịt: Kệ, mạnh lên để vào Địa bàn băng đảng đấm cho đã!",
		"Bạn: Anh cho em xin bí kíp chọn thịt ngon với!\nAnh Hàng Thịt: Dễ lắm, thấy anh cười là thịt ngon, anh cau mày là thịt siêu ngon!\nBạn: Ủa sao ngược vậy anh?\nAnh Hàng Thịt: Vì anh tiếc hàng ngon bán cho em đó 😆"
	]
	return talks[randi() % talks.size()]


func _get_veggie_fun_chat() -> String:
	var talks: Array[String] = [
		"Bạn: Chị ơi rau hôm nay tươi không ạ?\nChị Sạp Rau: Tươi như mới hái luôn em, về trộn là giòn rụm!\nBạn: Cho em ít rau ăn cho khỏe nha!\nChị Sạp Rau: Khỏe thì khỏe, mà nhớ mua thêm ớt cho bùng vị nhen 😄",
		"Bạn: Chị bán ớt nào cay nhất vậy?\nChị Sạp Rau: Ớt hiểm nha em, cay tới mức boss cũng phải khóc!\nBạn: Nghe đáng sợ vậy chị...\nChị Sạp Rau: Sợ thì lấy ớt ngâm trước, tăng cấp từ từ cho quen!",
		"Bạn: Chị có bí kíp nấu ngon không?\nChị Sạp Rau: Có chứ, rau tươi + ớt đúng liều là món nào cũng lên hương!\nBạn: Em học theo liền!\nChị Sạp Rau: Vậy mới là khách xịn của chị nè!"
	]
	return talks[randi() % talks.size()]


func _get_tea_fun_chat() -> String:
	var talks: Array[String] = [
		"Bạn: Cô ơi trà đá nay có mát không ạ?\nCô Bán Trà: Mát từ cổ xuống bụng luôn em, uống phát tỉnh như vừa ngủ đủ 8 tiếng!",
		"Bạn: Cô pha trà kiểu gì mà thơm vậy?\nCô Bán Trà: Bí kíp là trà ngon với đá sạch, thêm chút tình cảm của cô nữa 😄",
		"Bạn: Trước khi vào Địa bàn băng đảng em nên uống cốc nào?\nCô Bán Trà: Mệt thì làm cốc to, nhẹ nhàng thì cốc nhỏ cho đỡ lạnh bụng.",
		"Bạn: Thuốc lào loại nào nặng đô nhất cô?\nCô Bán Trà: Tiên Lãng nha, kéo một hơi là đầu óc sáng như bật đèn!",
		"Bạn: Em vừa chạy map về, hụt hơi quá...\nCô Bán Trà: Ngồi xuống đây, cô rót cho cốc mát lạnh rồi hẵng đi tiếp.",
		"Bạn: Cô bán từ sáng tới tối có mệt không?\nCô Bán Trà: Mệt chứ, mà thấy khách vui là cô có động lực liền.",
		"Bạn: Uống trà đá có giúp đánh đấm tốt hơn không cô?\nCô Bán Trà: Có chứ, tỉnh táo thì né đòn chuẩn hơn hẳn đó em.",
		"Bạn: Cô cho em hỏi sao quán lúc nào cũng đông?\nCô Bán Trà: Vì ai uống một lần cũng quay lại, đơn giản vậy thôi!",
		"Bạn: Em muốn mua sẵn ít thuốc lào phòng thân.\nCô Bán Trà: Mua luôn đi, để tới lúc cần là có ngay, khỏi chạy ngược chạy xuôi.",
		"Bạn: Cô ơi cho em ly trà thật lực vào!\nCô Bán Trà: Có liền, uống xong nhớ cảm ơn cô bằng một chiến thắng nha!"
	]
	return talks[randi() % talks.size()]


func _get_tea_fun_chat_with_context(current_money: int) -> String:
	if current_money <= 20:
		var low_money_talks: Array[String] = [
			"Bạn: Cô ơi, em còn ít tiền quá...\nCô Bán Trà: Không sao, cứ làm cốc nhỏ cho tỉnh táo rồi kiếm thêm sau nha em.",
			"Bạn: Em sợ mua xong hết sạch ví cô ạ.\nCô Bán Trà: Vậy ưu tiên cốc 3k trước, vừa mát vừa giữ được vốn đi đường.",
			"Bạn: Hôm nay em hơi cháy túi rồi cô...\nCô Bán Trà: Càng lúc này càng phải tỉnh, uống nhẹ một cốc rồi tính tiếp nhen."
		]
		return low_money_talks[randi() % low_money_talks.size()]

	if current_money >= 80 and current_money <= 120:
		var mid_money_talks: Array[String] = [
			"Bạn: Ví em đang vừa vừa, cô tư vấn combo nào ổn ạ?\nCô Bán Trà: Làm cốc to rồi thêm ít thuốc lào, đủ lực mà vẫn giữ vốn đẹp.",
			"Bạn: Tầm tiền này em nên tiêu sao cho hợp lý cô?\nCô Bán Trà: Ưu tiên trà để hồi sức, thuốc thì mua vừa đủ dùng là chuẩn bài.",
			"Bạn: Em đang ổn định rồi, muốn đánh chắc thắng hơn.\nCô Bán Trà: Vậy uống đều, giữ nhịp tỉnh táo, vào map là đỡ hụt hơi liền."
		]
		return mid_money_talks[randi() % mid_money_talks.size()]

	if current_money >= 200:
		var rich_talks: Array[String] = [
			"Bạn: Cô ơi, nay em mang tiền kha khá nè!\nCô Bán Trà: Khách VIP tới rồi, gọi cốc to hay chốt luôn vài gói thuốc lào nào 😄",
			"Bạn: Bữa nay em muốn mua đồ thoải mái luôn cô!\nCô Bán Trà: Quá đã, có tiền mà biết tiêu đúng chỗ là khôn lắm đó em.",
			"Bạn: Cô thấy em lên tay chưa?\nCô Bán Trà: Lên cả tay lẫn ví rồi đó, giờ giữ phong độ là thắng dài dài!"
		]
		return rich_talks[randi() % rich_talks.size()]

	return _get_tea_fun_chat()


func _get_grocery_fun_chat() -> String:
	var talks: Array[String] = [
		"Bạn: Cô ơi tiệm mình có đồ chiến không?\nCô Tạp Hóa: Đủ cả giáp, mũ, dao phay, phóng lợn, điếu cày luôn con ạ.\nBạn: Cho con build cân bằng nhé!\nCô Tạp Hóa: Cứ nâng từng cấp là lực chiến lên đẹp liền.",
		"Bạn: Con nên ưu tiên mua gì trước cô?\nCô Tạp Hóa: Thiếu thủ thì lấy giáp/mũ, thiếu dame thì đẩy dao phay với phóng lợn.\nBạn: Nghe hợp lý quá cô!\nCô Tạp Hóa: Ví dày thì nâng điếu cày nữa, combat đã tay lắm.",
		"Bạn: Cô có thu mua đồ cũ không?\nCô Tạp Hóa: Có chứ, bán cấp cũ lấy vốn xoay build mới.\nBạn: Vậy con test nhiều hướng luôn.\nCô Tạp Hóa: Cứ mạnh dạn, cửa hàng luôn mở cho dân cày map."
	]
	return talks[randi() % talks.size()]


func _open_dino_game_popup() -> void:
	_close_butcher_menu(false)
	if dino_game_popup == null:
		return
	_dino_game_open = true
	get_tree().paused = true
	dino_game_popup.visible = true
	_reset_dino_round(false)


func _close_dino_game_popup() -> void:
	_dino_game_open = false
	_dino_game_running = false
	if dino_game_popup != null:
		dino_game_popup.visible = false
	if !_bag_open and !_butcher_menu_open:
		get_tree().paused = false


func _reset_dino_round(clear_reward: bool = true) -> void:
	_dino_game_running = false
	_dino_score = 0
	_dino_speed = 220.0
	_dino_velocity_y = 0.0
	if dino_actor != null:
		dino_actor.position.y = _dino_ground_y
	if dino_obstacle != null:
		dino_obstacle.position.x = _dino_obstacle_start_x
	if dino_status_label != null:
		dino_status_label.text = "Nhấn SPACE để bắt đầu"
	if clear_reward and dino_reward_label != null:
		dino_reward_label.text = ""


func _on_dino_space_pressed() -> void:
	if !_dino_game_open:
		return
	if !_dino_game_running:
		_reset_dino_round(false)
		_dino_game_running = true
		if dino_status_label != null:
			dino_status_label.text = "Điểm: 0"
		if dino_reward_label != null:
			dino_reward_label.text = ""
		return
	if dino_actor == null:
		return
	if dino_actor.position.y >= _dino_ground_y - 0.1:
		_dino_velocity_y = DINO_JUMP_VELOCITY


func _update_dino_minigame(delta: float) -> void:
	if !_dino_game_open or !_dino_game_running:
		return
	if dino_actor == null or dino_obstacle == null or dino_area == null:
		return

	_dino_velocity_y += DINO_GRAVITY * delta
	dino_actor.position.y += _dino_velocity_y * delta
	if dino_actor.position.y >= _dino_ground_y:
		dino_actor.position.y = _dino_ground_y
		_dino_velocity_y = 0.0

	# Update visual state on dino sprite
	if dino_actor.has_method("set_dino_state"):
		if dino_actor.position.y < _dino_ground_y - 1.0:
			dino_actor.set_dino_state("jump")
		else:
			dino_actor.set_dino_state("run")

	dino_obstacle.position.x -= _dino_speed * delta
	if dino_obstacle.position.x + dino_obstacle.size.x < 0.0:
		dino_obstacle.position.x = dino_area.size.x + randf_range(40.0, 180.0)
		_dino_score += 1
		_dino_speed = minf(560.0, 220.0 + float(_dino_score) * 13.0)

	if dino_status_label != null:
		dino_status_label.text = "Điểm: %d   |   Tốc độ: %.0f" % [_dino_score, _dino_speed]

	var dino_rect := Rect2(dino_actor.position, dino_actor.size).grow(-4)
	var obstacle_rect := Rect2(dino_obstacle.position, dino_obstacle.size).grow(-4)
	if dino_rect.intersects(obstacle_rect):
		_finish_dino_round()


func _finish_dino_round() -> void:
	_dino_game_running = false
	var money_reward: int = 8 + _dino_score * 4
	var exp_reward: int = 5 + _dino_score * 3
	run_manager.add_money(money_reward)
	var leveled_up: int = progression.gain_character_exp(exp_reward)
	if leveled_up > 0:
		_show_top_notice("🌟 Lên cấp! Nhân vật đạt Lv.%d" % progression.character_level, 1.7)
	else:
		_show_top_notice("🎁 Dino thưởng +%dk và +%d EXP" % [money_reward, exp_reward], 1.7)

	if dino_status_label != null:
		dino_status_label.text = "Thua rồi! Nhấn SPACE để chơi lại"
	if dino_reward_label != null:
		dino_reward_label.text = "Thưởng: +%dk · +%d EXP (điểm %d)" % [money_reward, exp_reward, _dino_score]
	_update_hud()


func _get_butcher_caught_scold_line() -> String:
	var lines: Array[String] = [
		"Đồ ranh con, dám 'luộc' thịt của anh à? Ăn một đòn cho nhớ!",
		"Ơ hay! Tay em nhanh mà chân không nhanh bằng cây chổi của anh đâu nha!",
		"Trộm thịt giữa chợ luôn hả? Cút ra kia trước khi anh cho thêm đòn nữa!"
	]
	return lines[randi() % lines.size()]


func _get_veggie_caught_scold_line() -> String:
	var lines: Array[String] = [
		"Này! Dám băm trộm rau của chị hả? Để lại đó cho chị!",
		"Tay nhanh quá ha? Nhanh nữa là ăn chổi rau nha em!",
		"Băm ớt trộm luôn à? Cay mắt chưa, giờ cay thêm vì bị quật nè!"
	]
	return lines[randi() % lines.size()]


func _show_top_notice(text: String, duration: float = 1.2) -> void:
	if top_notice_panel == null or top_notice_label == null:
		return
	top_notice_label.text = text
	_top_notice_timer = maxf(duration, 0.3)
	
	if not top_notice_panel.visible:
		top_notice_panel.visible = true
		top_notice_panel.modulate.a = 0.0
		var target_y = _get_top_notice_target_y()
		top_notice_panel.position.y = target_y - 40.0
		
		var tw = create_tween().set_parallel(true)
		tw.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		tw.tween_property(top_notice_panel, "position:y", target_y, 0.4)
		tw.tween_property(top_notice_panel, "modulate:a", 1.0, 0.3)
	else:
		_layout_top_notice()

func _get_top_notice_target_y() -> float:
	var viewport_size: Vector2 = get_viewport_rect().size
	var target_y: float = 106.0
	if _bag_open and backpack_panel != null and backpack_panel.visible:
		target_y = backpack_panel.position.y + backpack_panel.size.y + 12.0
	return minf(target_y, viewport_size.y - 46.0)

func _setup_top_notice_style() -> void:
	if top_notice_panel == null or top_notice_label == null: return
	
	# Phong cách hiện đại (Premium Dark with Gold Border)
	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.1, 0.08, 0.12, 0.92) # Dark Purple/Grey
	style.border_width_left = 2
	style.border_width_top = 2
	style.border_width_right = 2
	style.border_width_bottom = 2
	style.border_color = Color(1.0, 0.75, 0.2, 0.8) # Gold/Amber
	style.corner_radius_top_left = 19
	style.corner_radius_top_right = 19
	style.corner_radius_bottom_left = 19
	style.corner_radius_bottom_right = 19
	style.shadow_color = Color(0, 0, 0, 0.45)
	style.shadow_size = 12
	style.shadow_offset = Vector2(0, 6)
	
	top_notice_panel.add_theme_stylebox_override("panel", style)
	top_notice_label.add_theme_color_override("font_color", Color(1.0, 0.95, 0.8)) # Soft Cream
	top_notice_label.add_theme_font_size_override("font_size", 18)
	top_notice_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	top_notice_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER


func _layout_top_notice() -> void:
	if top_notice_panel == null or top_notice_label == null:
		return
	var notice_width: float = clampf(top_notice_label.get_minimum_size().x + 34.0, 320.0, 780.0)
	var viewport_size: Vector2 = get_viewport_rect().size
	var notice_y: float = 106.0
	if _bag_open and backpack_panel != null and backpack_panel.visible:
		notice_y = backpack_panel.position.y + backpack_panel.size.y + 12.0
	notice_y = minf(notice_y, viewport_size.y - 46.0)
	top_notice_panel.position = Vector2((viewport_size.x - notice_width) * 0.5, notice_y)
	top_notice_panel.size = Vector2(notice_width, 38.0)
	top_notice_label.position = Vector2(16.0, 8.0)
	top_notice_label.size = Vector2(notice_width - 24.0, 24.0)


func _update_top_notice(delta: float) -> void:
	if top_notice_panel == null or !top_notice_panel.visible:
		return
	
	# Only auto layout if not animating or already shown
	if top_notice_panel.modulate.a > 0.95:
		_layout_top_notice()
		
	_top_notice_timer -= delta
	if _top_notice_timer <= 0.0:
		if top_notice_panel.modulate.a > 0.5: # Prevent multiple hide tweens
			var tw = create_tween().set_parallel(true)
			tw.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
			tw.tween_property(top_notice_panel, "position:y", top_notice_panel.position.y - 20.0, 0.3)
			tw.tween_property(top_notice_panel, "modulate:a", 0.0, 0.3)
			tw.chain().tween_callback(func(): top_notice_panel.visible = false)


func _show_center_warning(text: String, duration: float = 2.0, base_color: Color = Color(1.0, 0.1, 0.1)) -> void:
	if hud_card == null:
		return
	var canvas_layer: Node = hud_card.get_parent()
	if canvas_layer == null:
		return

	if _center_warning_panel != null:
		_center_warning_panel.queue_free()

	_center_warning_panel = Panel.new()
	_center_warning_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_center_warning_panel.size = Vector2(850, 120) # Mở rộng để chứa đủ 1 dòng
	
	var style := StyleBoxFlat.new()
	# Tính toán màu nền tối dựa trên base_color
	var bg_col = base_color * 0.25
	bg_col.a = 0.92
	style.bg_color = bg_col 
	
	style.border_width_left = 4
	style.border_width_top = 4
	style.border_width_right = 4
	style.border_width_bottom = 4
	style.border_color = base_color
	style.corner_radius_top_left = 20
	style.corner_radius_top_right = 20
	style.corner_radius_bottom_right = 20
	style.corner_radius_bottom_left = 20
	style.shadow_color = base_color * 0.4
	style.shadow_size = 30
	_center_warning_panel.add_theme_stylebox_override("panel", style)

	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", 34) # Font nhỏ hơn một chút cho cân đối
	
	# Nếu là màu vàng/sáng thì chữ đen cho dễ đọc, nếu đỏ/tối thì chữ trắng
	if base_color.get_luminance() > 0.5:
		label.add_theme_color_override("font_color", Color(0, 0, 0))
		label.add_theme_color_override("font_outline_color", Color(1, 1, 1, 0.4))
	else:
		label.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0))
		label.add_theme_color_override("font_outline_color", Color(0, 0, 0, 0.8))
		
	label.add_theme_color_override("font_shadow_color", Color(0, 0, 0, 0.6))
	label.add_theme_constant_override("shadow_offset_x", 0)
	label.add_theme_constant_override("shadow_offset_y", 2)
	label.add_theme_constant_override("outline_size", 8) 
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.autowrap_mode = TextServer.AUTOWRAP_OFF # Tắt xuống dòng để đảm bảo nằm trên 1 dòng
	label.size = _center_warning_panel.size
	_center_warning_panel.add_child(label)

	canvas_layer.add_child(_center_warning_panel)
	var vp: Vector2 = get_viewport_rect().size
	_center_warning_panel.position = Vector2((vp.x - _center_warning_panel.size.x) * 0.5, (vp.y - _center_warning_panel.size.y) * 0.5)
	
	# Animation xuất hiện mạnh mẽ
	_center_warning_panel.modulate.a = 0.0
	_center_warning_panel.scale = Vector2(0.3, 0.3) # Bắt đầu nhỏ xíu
	_center_warning_panel.pivot_offset = _center_warning_panel.size * 0.5
	
	var tw := create_tween().set_parallel(true)
	tw.set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tw.tween_property(_center_warning_panel, "modulate:a", 1.0, 0.3)
	tw.tween_property(_center_warning_panel, "scale", Vector2.ONE, 0.4)
	
	# Hiệu ứng nhấp nháy đỏ rực
	var flash_tw := create_tween().set_loops()
	flash_tw.tween_property(_center_warning_panel, "modulate", Color(1.2, 1.2, 1.2, 1.0), 0.2)
	flash_tw.tween_property(_center_warning_panel, "modulate", Color(1.0, 1.0, 1.0, 1.0), 0.2)

	await get_tree().create_timer(duration).timeout
	
	if _center_warning_panel != null:
		var fade_tw := create_tween().set_parallel(true)
		fade_tw.set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_IN)
		fade_tw.tween_property(_center_warning_panel, "modulate:a", 0.0, 0.3)
		fade_tw.tween_property(_center_warning_panel, "scale", Vector2(1.5, 1.5), 0.3)
		fade_tw.chain().tween_callback(func(): 
			if _center_warning_panel != null:
				_center_warning_panel.queue_free()
				_center_warning_panel = null
		)


func _is_near(a: Vector2, b: Vector2, radius: float) -> bool:
	return a.distance_to(b) <= radius


func _show_victory_banner() -> void:
	var map_id: String = ""
	var map_name: String = "Địa bàn băng đảng"
	if dark_world != null:
		map_id = dark_world.get_active_map_id()
		map_name = dark_world.get_active_map_name()
	var newly_unlocked: String = ""
	if !map_id.is_empty() and progression != null and !progression.maps_cleared.has(map_id):
		progression.maps_cleared.append(map_id)
		var entries: Array[Dictionary] = dark_world.get_map_entries() if dark_world != null else []
		for i in entries.size():
			if String(entries[i].get("id", "")) == map_id and i + 1 < entries.size():
				var next_tier: int = int(entries[i + 1].get("tier", i + 2))
				var next_title: String = String(entries[i + 1].get("title", ""))
				newly_unlocked = "Lv.%d · %s" % [next_tier, next_title]
				break
		_save_game(false)
	_build_victory_overlay_if_needed()
	if _victory_overlay == null:
		return
	var title_label := _victory_overlay.get_node_or_null("TitleLabel") as Label
	var sub_label := _victory_overlay.get_node_or_null("SubLabel") as Label
	if title_label != null:
		title_label.text = "🏆 CHIẾN THẮNG!"
	if sub_label != null:
		var sub_text: String = "Đã dọn sạch: %s\nNhấn [R] để quay về Chợ Chiều" % map_name
		if !newly_unlocked.is_empty():
			sub_text += "\n🔓 Mở khoá: %s" % newly_unlocked
		sub_label.text = sub_text
	_victory_overlay.visible = true
	var vp := get_viewport_rect().size
	_victory_overlay.position = Vector2((vp.x - _victory_overlay.size.x) * 0.5, (vp.y - _victory_overlay.size.y) * 0.5)
	var notice_text: String = "🏆 Dọn sạch %s! Nhấn [R] để rút về Chợ Chiều." % map_name
	if !newly_unlocked.is_empty():
		notice_text += "  🔓 Mở khoá: %s" % newly_unlocked
	_show_top_notice(notice_text, 6.0)


func _hide_victory_banner() -> void:
	if _victory_overlay != null:
		_victory_overlay.visible = false


func _is_map_unlocked(map_id: String, index: int) -> bool:
	if index <= 0:
		return true
	if progression == null or index >= _dark_map_ids.size():
		return index == 0
	var prev_id: String = _dark_map_ids[index - 1]
	return prev_id != "" and progression.maps_cleared.has(prev_id)


func _show_darkworld_defeat_notice(lost_money: int) -> void:
	if hud_card == null:
		return
	var canvas_layer: Node = hud_card.get_parent()
	if canvas_layer == null:
		return

	if _darkworld_defeat_overlay != null:
		_darkworld_defeat_overlay.queue_free()
		_darkworld_defeat_overlay = null

	var panel := Panel.new()
	panel.name = "DarkworldDefeatOverlay"
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.size = Vector2(580, 228)

	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.07, 0.03, 0.03, 0.93)
	style.border_width_left = 3
	style.border_width_top = 3
	style.border_width_right = 3
	style.border_width_bottom = 3
	style.border_color = Color(0.9, 0.25, 0.25, 0.85)
	style.corner_radius_top_left = 16
	style.corner_radius_top_right = 16
	style.corner_radius_bottom_right = 16
	style.corner_radius_bottom_left = 16
	style.shadow_color = Color(0.7, 0.1, 0.1, 0.45)
	style.shadow_size = 24
	panel.add_theme_stylebox_override("panel", style)

	var title := Label.new()
	title.text = "☠️ YẾU QUÁ, LUYỆN THÊM ĐI!"
	title.add_theme_font_size_override("font_size", 32)
	title.add_theme_color_override("font_color", Color(1.0, 0.3, 0.3, 1.0))
	title.add_theme_color_override("font_shadow_color", Color(0.4, 0.0, 0.0, 0.85))
	title.add_theme_constant_override("shadow_offset_x", 0)
	title.add_theme_constant_override("shadow_offset_y", 3)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	title.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	title.position = Vector2(18, 20)
	title.size = Vector2(544, 72)
	panel.add_child(title)

	var sep := ColorRect.new()
	sep.color = Color(0.9, 0.25, 0.25, 0.28)
	sep.position = Vector2(40, 96)
	sep.size = Vector2(500, 2)
	panel.add_child(sep)

	var sub := Label.new()
	var loss_text: String = "Mất %dk tiền" % lost_money if lost_money > 0 else "Không mất tiền"
	sub.text = "%s — Đã rút lui về Chợ Chiều." % loss_text
	sub.add_theme_font_size_override("font_size", 19)
	sub.add_theme_color_override("font_color", Color(0.95, 0.75, 0.75, 1.0))
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.position = Vector2(22, 112)
	sub.size = Vector2(536, 92)
	panel.add_child(sub)

	var vp: Vector2 = get_viewport_rect().size
	canvas_layer.add_child(panel)
	panel.position = Vector2((vp.x - panel.size.x) * 0.5, (vp.y - panel.size.y) * 0.5)
	_darkworld_defeat_overlay = panel

	var t := create_tween()
	t.tween_interval(2.5)
	t.tween_callback(func() -> void:
		if _darkworld_defeat_overlay != null:
			_darkworld_defeat_overlay.queue_free()
			_darkworld_defeat_overlay = null
	)


func _show_hub_death_and_restart() -> void:
	get_tree().paused = true
	if hud_card == null:
		get_tree().paused = false
		get_tree().change_scene_to_file(START_MENU_SCENE_PATH)
		return
	var canvas_layer: Node = hud_card.get_parent()
	if canvas_layer == null:
		get_tree().paused = false
		get_tree().change_scene_to_file(START_MENU_SCENE_PATH)
		return

	if _hub_death_overlay != null:
		_hub_death_overlay.queue_free()
		_hub_death_overlay = null

	var panel := Panel.new()
	panel.name = "HubDeathOverlay"
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.process_mode = Node.PROCESS_MODE_ALWAYS

	var vp: Vector2 = get_viewport_rect().size
	panel.size = Vector2(600, 260)

	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.06, 0.02, 0.02, 0.96)
	style.border_width_left = 3
	style.border_width_top = 3
	style.border_width_right = 3
	style.border_width_bottom = 3
	style.border_color = Color(0.95, 0.2, 0.2, 0.9)
	style.corner_radius_top_left = 18
	style.corner_radius_top_right = 18
	style.corner_radius_bottom_right = 18
	style.corner_radius_bottom_left = 18
	style.shadow_color = Color(0.8, 0.1, 0.1, 0.5)
	style.shadow_size = 32
	panel.add_theme_stylebox_override("panel", style)

	var title := Label.new()
	title.text = "☠️ BẠN ĐÃ CHẾT"
	title.add_theme_font_size_override("font_size", 42)
	title.add_theme_color_override("font_color", Color(1.0, 0.22, 0.22, 1.0))
	title.add_theme_color_override("font_shadow_color", Color(0.5, 0.0, 0.0, 0.9))
	title.add_theme_constant_override("shadow_offset_x", 0)
	title.add_theme_constant_override("shadow_offset_y", 3)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position = Vector2(0, 30)
	title.size = Vector2(600, 56)
	panel.add_child(title)

	var sep := ColorRect.new()
	sep.color = Color(0.95, 0.2, 0.2, 0.3)
	sep.position = Vector2(40, 98)
	sep.size = Vector2(520, 2)
	panel.add_child(sep)

	var sub := Label.new()
	sub.name = "SubLabel"
	sub.text = "Toàn bộ dữ liệu đã bị xóa.\nTrò chơi sẽ khởi động lại sau 3 giây..."
	sub.add_theme_font_size_override("font_size", 20)
	sub.add_theme_color_override("font_color", Color(0.95, 0.78, 0.78, 1.0))
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	sub.position = Vector2(20, 114)
	sub.size = Vector2(560, 60)
	panel.add_child(sub)

	canvas_layer.add_child(panel)
	panel.position = Vector2((vp.x - panel.size.x) * 0.5, (vp.y - panel.size.y) * 0.5)
	_hub_death_overlay = panel

	var t := create_tween()
	t.tween_interval(1.0)
	t.tween_callback(func() -> void:
		sub.text = "Toàn bộ dữ liệu đã bị xóa.\nTrò chơi sẽ khởi động lại sau 2 giây..."
	)
	t.tween_interval(1.0)
	t.tween_callback(func() -> void:
		sub.text = "Toàn bộ dữ liệu đã bị xóa.\nTrò chơi sẽ khởi động lại sau 1 giây..."
	)
	t.tween_interval(1.0)
	t.tween_callback(func() -> void:
		get_tree().paused = false
		get_tree().change_scene_to_file(START_MENU_SCENE_PATH)
	)


func _build_victory_overlay_if_needed() -> void:
	if _victory_overlay != null:
		return
	if hud_card == null:
		return
	var canvas_layer: Node = hud_card.get_parent()
	if canvas_layer == null:
		return

	var panel := Panel.new()
	panel.name = "VictoryOverlay"
	panel.visible = false
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.size = Vector2(520, 240)

	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.04, 0.07, 0.03, 0.94)
	style.border_width_left = 3
	style.border_width_top = 3
	style.border_width_right = 3
	style.border_width_bottom = 3
	style.border_color = Color(0.95, 0.82, 0.2, 0.9)
	style.corner_radius_top_left = 18
	style.corner_radius_top_right = 18
	style.corner_radius_bottom_right = 18
	style.corner_radius_bottom_left = 18
	style.shadow_color = Color(0.7, 0.6, 0.1, 0.55)
	style.shadow_size = 28
	panel.add_theme_stylebox_override("panel", style)

	var title := Label.new()
	title.name = "TitleLabel"
	title.text = "🏆 CHIẾN THẮNG!"
	title.add_theme_font_size_override("font_size", 38)
	title.add_theme_color_override("font_color", Color(1.0, 0.92, 0.18, 1.0))
	title.add_theme_color_override("font_shadow_color", Color(0.6, 0.45, 0.0, 0.85))
	title.add_theme_constant_override("shadow_offset_x", 0)
	title.add_theme_constant_override("shadow_offset_y", 3)
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position = Vector2(0, 28)
	title.size = Vector2(520, 52)
	panel.add_child(title)

	var separator := ColorRect.new()
	separator.color = Color(0.95, 0.82, 0.2, 0.35)
	separator.position = Vector2(40, 90)
	separator.size = Vector2(440, 2)
	panel.add_child(separator)

	var sub := Label.new()
	sub.name = "SubLabel"
	sub.text = "Đã dọn sạch map!\nNhấn [R] để quay về Chợ Chiều"
	sub.add_theme_font_size_override("font_size", 18)
	sub.add_theme_color_override("font_color", Color(0.95, 0.98, 0.88, 1.0))
	sub.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sub.position = Vector2(0, 104)
	sub.size = Vector2(520, 96)
	sub.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	panel.add_child(sub)

	canvas_layer.add_child(panel)
	_victory_overlay = panel


func _show_dialogue(speaker: String, text: String) -> void:
	dialogue_panel.visible = true
	speaker_label.text = speaker
	_dialogue_full_text = text
	_dialogue_char_index = 0
	_dialogue_char_timer = 0.0
	_dialogue_linger_timer = 2.4
	dialogue_label.text = ""
	continue_label.text = "Đang nói..."


func _hide_dialogue() -> void:
	dialogue_panel.visible = false
	_dialogue_full_text = ""
	_dialogue_char_index = 0
	_dialogue_char_timer = 0.0
	_dialogue_linger_timer = 0.0


func _update_dialogue(delta: float) -> void:
	if !dialogue_panel.visible:
		return

	if _dialogue_char_index < _dialogue_full_text.length():
		_dialogue_char_timer += delta
		while _dialogue_char_timer >= DIALOGUE_CHAR_INTERVAL and _dialogue_char_index < _dialogue_full_text.length():
			_dialogue_char_timer -= DIALOGUE_CHAR_INTERVAL
			_dialogue_char_index += 1
			dialogue_label.text = _dialogue_full_text.substr(0, _dialogue_char_index)

		continue_label.text = "Đang nói..."
		return

	continue_label.text = "Nhấn E để tiếp"
	_dialogue_linger_timer -= delta
	if _dialogue_linger_timer <= 0.0:
		_hide_dialogue()


func _consume_dialogue_interaction() -> bool:
	if !dialogue_panel.visible:
		return false

	if !Input.is_action_just_pressed("interact"):
		return true

	if _dialogue_char_index < _dialogue_full_text.length():
		_dialogue_char_index = _dialogue_full_text.length()
		dialogue_label.text = _dialogue_full_text
		continue_label.text = "Nhấn E để đóng"
		_dialogue_linger_timer = 2.4
		return true

	_hide_dialogue()
	return true


func _redesign_dark_map_panel() -> void:
	if dark_map_select_panel == null: return
	
	for child in dark_map_select_panel.get_children():
		if child is Panel and child.name not in ["DarkMapList"]:
			child.queue_free()
		elif child is Label and child != dark_map_info_label:
			child.queue_free()
			
	dark_map_select_panel.self_modulate = Color(1,1,1,1)
	dark_map_select_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	dark_map_select_panel.offset_left = 180
	dark_map_select_panel.offset_right = -180
	dark_map_select_panel.offset_top = 160
	dark_map_select_panel.offset_bottom = -160
	
	# --- THEME PHIÊN CHỢ CHIỀU (WARM SUNSET/WOOD RUSTIC) ---
	var main_style = StyleBoxFlat.new()
	main_style.bg_color = Color(0.25, 0.12, 0.06, 0.95)
	main_style.border_width_left = 4
	main_style.border_width_top = 4
	main_style.border_width_right = 4
	main_style.border_width_bottom = 4
	main_style.border_color = Color(0.8, 0.45, 0.15, 0.9)
	main_style.corner_radius_top_left = 12
	main_style.corner_radius_top_right = 12
	main_style.corner_radius_bottom_left = 12
	main_style.corner_radius_bottom_right = 12
	main_style.shadow_color = Color(0.1, 0.04, 0.0, 0.6)
	main_style.shadow_size = 25
	
	dark_map_select_panel.add_theme_stylebox_override("panel", main_style)
		
	var header = Label.new()
	header.text = "Địa Bàn Băng Đảng"
	header.show()
	header.add_theme_font_size_override("font_size", 24)
	header.add_theme_color_override("font_color", Color(1.0, 0.8, 0.3, 1.0))
	header.set_anchors_preset(Control.PRESET_TOP_WIDE)
	header.offset_left = 0
	header.offset_top = 20
	header.offset_right = 0
	header.offset_bottom = 60
	header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	dark_map_select_panel.add_child(header)
	
	# LINE SEPARATOR
	var line = ColorRect.new()
	line.color = Color(0.8, 0.45, 0.2, 0.6)
	line.set_anchors_preset(Control.PRESET_TOP_WIDE)
	line.offset_left = 50
	line.offset_top = 60
	line.offset_right = -50
	line.offset_bottom = 62
	dark_map_select_panel.add_child(line)
	
	if dark_map_list != null:
		dark_map_list.hide()
	
	var nav_vbox = VBoxContainer.new()
	nav_vbox.name = "CustomMapNavBox"
	nav_vbox.set_anchors_preset(Control.PRESET_FULL_RECT)
	nav_vbox.anchor_right = 0.45
	nav_vbox.offset_left = 30
	nav_vbox.offset_top = 80
	nav_vbox.offset_right = -10
	nav_vbox.offset_bottom = -90
	nav_vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	dark_map_select_panel.add_child(nav_vbox)
	
	var btn_up = Button.new()
	btn_up.name = "MapNavUp"
	btn_up.text = "▲"
	btn_up.custom_minimum_size = Vector2(0, 50)
	btn_up.add_theme_font_size_override("font_size", 28)
	var btn_style = StyleBoxFlat.new()
	btn_style.bg_color = Color(0.2, 0.1, 0.05, 0.8)
	btn_style.border_width_left = 2
	btn_style.border_width_top = 2
	btn_style.border_width_right = 2
	btn_style.border_width_bottom = 2
	btn_style.border_color = Color(0.8, 0.5, 0.2, 0.8)
	btn_style.corner_radius_top_left = 8
	btn_style.corner_radius_top_right = 8
	btn_style.corner_radius_bottom_left = 0
	btn_style.corner_radius_bottom_right = 0
	btn_up.add_theme_stylebox_override("normal", btn_style)
	btn_up.add_theme_stylebox_override("hover", btn_style)
	btn_up.add_theme_stylebox_override("pressed", btn_style)
	nav_vbox.add_child(btn_up)
	
	var map_card = VBoxContainer.new()
	map_card.custom_minimum_size = Vector2(0, 100)
	map_card.alignment = BoxContainer.ALIGNMENT_CENTER
	var card_style = StyleBoxFlat.new()
	card_style.bg_color = Color(0.15, 0.06, 0.02, 0.8)
	card_style.border_width_left = 2
	card_style.border_width_right = 2
	card_style.border_color = Color(0.8, 0.5, 0.2, 0.8)
	var map_panel = PanelContainer.new()
	map_panel.name = "PanelContainer"
	map_panel.name = "PanelContainer"
	map_panel.add_theme_stylebox_override("panel", card_style)
	map_panel.size_flags_vertical = Control.SIZE_EXPAND_FILL
	
	var map_lbl = Label.new()
	map_lbl.name = "MapNavLabel"
	map_lbl.text = "Loading..."
	map_lbl.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	map_lbl.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	map_lbl.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	map_lbl.add_theme_font_size_override("font_size", 22)
	map_lbl.add_theme_color_override("font_color", Color(1.0, 0.9, 0.7))
	map_panel.add_child(map_lbl)
	nav_vbox.add_child(map_panel)
	
	var btn_down = Button.new()
	btn_down.name = "MapNavDown"
	btn_down.text = "▼"
	btn_down.custom_minimum_size = Vector2(0, 50)
	btn_down.add_theme_font_size_override("font_size", 28)
	var btn_style2 = btn_style.duplicate()
	btn_style2.corner_radius_top_left = 0
	btn_style2.corner_radius_top_right = 0
	btn_style2.corner_radius_bottom_left = 8
	btn_style2.corner_radius_bottom_right = 8
	btn_down.add_theme_stylebox_override("normal", btn_style2)
	btn_down.add_theme_stylebox_override("hover", btn_style2)
	btn_down.add_theme_stylebox_override("pressed", btn_style2)
	nav_vbox.add_child(btn_down)
	
	if !btn_up.pressed.is_connected(_on_map_nav_up):
		btn_up.pressed.connect(_on_map_nav_up)
	if !btn_down.pressed.is_connected(_on_map_nav_down):
		btn_down.pressed.connect(_on_map_nav_down)

	var info_bg = Panel.new()
	var info_style = StyleBoxFlat.new()
	info_style.bg_color = Color(0.12, 0.05, 0.02, 0.8)
	info_style.border_width_left = 2
	info_style.border_width_top = 2
	info_style.border_width_right = 2
	info_style.border_width_bottom = 2
	info_style.border_color = Color(0.6, 0.3, 0.1, 0.5)
	info_style.corner_radius_top_left = 6
	info_style.corner_radius_top_right = 6
	info_style.corner_radius_bottom_left = 6
	info_style.corner_radius_bottom_right = 6
	info_bg.add_theme_stylebox_override("panel", info_style)
	
	info_bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	info_bg.anchor_left = 0.45
	info_bg.offset_left = 10
	info_bg.offset_top = 80
	info_bg.offset_right = -30
	info_bg.offset_bottom = -90
	dark_map_select_panel.add_child(info_bg)
	
	if dark_map_info_label != null:
		if dark_map_info_label.get_parent() != null:
			dark_map_info_label.get_parent().remove_child(dark_map_info_label)
		
		# --- TẠO THANH CUỘN (SCROLL) ĐỂ KHÔNG TRÀN CHỮ ---
		var scroll = ScrollContainer.new()
		scroll.set_anchors_preset(Control.PRESET_FULL_RECT)
		scroll.offset_left = 25
		scroll.offset_top = 20
		scroll.offset_right = -15
		scroll.offset_bottom = -20
		scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
		info_bg.add_child(scroll)
		
		var vbox = VBoxContainer.new()
		vbox.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		vbox.size_flags_vertical = Control.SIZE_EXPAND_FILL
		scroll.add_child(vbox)
		
		vbox.add_child(dark_map_info_label)
		dark_map_info_label.set_anchors_preset(Control.PRESET_TOP_WIDE)
		dark_map_info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		dark_map_info_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		dark_map_info_label.size_flags_vertical = Control.SIZE_EXPAND_FILL
		dark_map_info_label.custom_minimum_size = Vector2(0, 0)
		dark_map_info_label.add_theme_font_size_override("font_size", 18)
		dark_map_info_label.add_theme_color_override("font_color", Color(0.95, 0.85, 0.75))
		dark_map_info_label.add_theme_constant_override("line_spacing", 14)
	
	if dark_map_enter_button != null:
		dark_map_enter_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		dark_map_enter_button.offset_left = -210
		dark_map_enter_button.offset_top = -70
		dark_map_enter_button.offset_right = -30
		dark_map_enter_button.offset_bottom = -25
		dark_map_enter_button.text = "LÊN ĐƯỜNG"
		dark_map_enter_button.add_theme_font_size_override("font_size", 18)
		
		var btn_enter = StyleBoxFlat.new()
		btn_enter.bg_color = Color(0.7, 0.25, 0.1, 0.9)
		btn_enter.corner_radius_top_left = 6
		btn_enter.corner_radius_top_right = 6
		btn_enter.corner_radius_bottom_left = 6
		btn_enter.corner_radius_bottom_right = 6
		btn_enter.border_width_bottom = 3
		btn_enter.border_color = Color(0.4, 0.1, 0.0, 1.0)
		dark_map_enter_button.add_theme_stylebox_override("normal", btn_enter)
		dark_map_enter_button.add_theme_color_override("font_color", Color(1.0, 0.9, 0.8))
		
	if dark_map_back_button != null:
		dark_map_back_button.set_anchors_preset(Control.PRESET_BOTTOM_RIGHT)
		dark_map_back_button.offset_left = -340
		dark_map_back_button.offset_top = -70
		dark_map_back_button.offset_right = -225
		dark_map_back_button.offset_bottom = -25
		dark_map_back_button.text = "Rời đi"
		dark_map_back_button.add_theme_font_size_override("font_size", 18)
		
		var btn_back = StyleBoxFlat.new()
		btn_back.bg_color = Color(0.3, 0.18, 0.12, 0.9)
		btn_back.corner_radius_top_left = 6
		btn_back.corner_radius_top_right = 6
		btn_back.corner_radius_bottom_left = 6
		btn_back.corner_radius_bottom_right = 6
		btn_back.border_width_bottom = 3
		btn_back.border_color = Color(0.15, 0.08, 0.04, 1.0)
		dark_map_back_button.add_theme_stylebox_override("normal", btn_back)
		dark_map_back_button.add_theme_color_override("font_color", Color(0.8, 0.7, 0.6))

func _update_custom_map_nav_ui() -> void:
	if dark_map_select_panel == null: return
	var nav_box = dark_map_select_panel.get_node_or_null("CustomMapNavBox")
	if nav_box == null: return
	
	var map_lbl = nav_box.get_node_or_null("PanelContainer/MapNavLabel")
	if map_lbl != null and _dark_map_ids.size() > 0:
		var cur_id = _dark_map_ids[_current_dark_map_index]
		var entries = dark_world.get_map_entries()
		var title = "Unknown"
		var tier = 1
		for e in entries:
			if String(e.get("id", "")) == cur_id:
				title = String(e.get("title", ""))
				tier = int(e.get("tier", 1))
				break
		
		var unlocked = _is_map_unlocked(cur_id, _current_dark_map_index)
		var lock_mark = "" if unlocked else "🔒 "
		map_lbl.text = "%sLv.%d\n\n%s" % [lock_mark, tier, title]
func _on_map_nav_up() -> void:
	if _dark_map_ids.is_empty(): return
	_current_dark_map_index -= 1
	if _current_dark_map_index < 0:
		_current_dark_map_index = _dark_map_ids.size() - 1
	_update_custom_map_nav_ui()
	_update_dark_map_info(_current_dark_map_index)

func _on_map_nav_down() -> void:
	if _dark_map_ids.is_empty(): return
	_current_dark_map_index += 1
	if _current_dark_map_index >= _dark_map_ids.size():
		_current_dark_map_index = 0
	_update_custom_map_nav_ui()
	_update_dark_map_info(_current_dark_map_index)

func _setup_settings_popup() -> void:
	if save_game_button != null:
		save_game_button.text = "⚙ Cài đặt"
		if save_game_button.pressed.is_connected(_on_save_game_button_pressed):
			save_game_button.pressed.disconnect(_on_save_game_button_pressed)
		if not save_game_button.pressed.is_connected(_show_settings):
			save_game_button.pressed.connect(_show_settings)

	if music_toggle_button != null: music_toggle_button.visible = false
	if back_to_menu_button != null: back_to_menu_button.visible = false

	_settings_popup = Panel.new()
	_settings_popup.custom_minimum_size = Vector2(400, 650)
	_settings_popup.process_mode = Node.PROCESS_MODE_ALWAYS

	var style = StyleBoxFlat.new()
	style.bg_color = Color(0.14, 0.17, 0.22, 0.95)
	style.border_width_left = 3
	style.border_width_right = 3
	style.border_width_top = 3
	style.border_width_bottom = 3
	style.border_color = Color(1.0, 0.82, 0.30, 1.0)
	style.corner_radius_top_left = 12
	style.corner_radius_top_right = 12
	style.corner_radius_bottom_left = 12
	style.corner_radius_bottom_right = 12
	_settings_popup.add_theme_stylebox_override("panel", style)

	var margin = MarginContainer.new()
	margin.set_anchors_preset(Control.PRESET_FULL_RECT)
	margin.add_theme_constant_override("margin_left", 24)
	margin.add_theme_constant_override("margin_right", 24)
	margin.add_theme_constant_override("margin_top", 25)
	margin.add_theme_constant_override("margin_bottom", 25)
	_settings_popup.add_child(margin)

	var vbox = VBoxContainer.new()
	vbox.add_theme_constant_override("separation", 18)
	margin.add_child(vbox)

	var title = Label.new()
	title.text = "CÀI ĐẶT"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 28)
	title.add_theme_color_override("font_color", Color(1, 0.85, 0.2))
	vbox.add_child(title)

	var btn_save = Button.new()
	btn_save.text = "Lưu Game"
	btn_save.pressed.connect(func(): _on_save_game_button_pressed(); _hide_settings())
	vbox.add_child(btn_save)

	# --- Sound Section ---
	var separator = HSeparator.new()
	separator.add_theme_constant_override("separation", 5)
	vbox.add_child(separator)

	var sound_card = PanelContainer.new()
	var sound_style = StyleBoxFlat.new()
	sound_style.bg_color = Color(0.20, 0.24, 0.30, 0.92)
	sound_style.border_width_left = 1
	sound_style.border_width_right = 1
	sound_style.border_width_top = 1
	sound_style.border_width_bottom = 1
	sound_style.border_color = Color(0.58, 0.67, 0.78, 0.9)
	sound_style.corner_radius_top_left = 10
	sound_style.corner_radius_top_right = 10
	sound_style.corner_radius_bottom_left = 10
	sound_style.corner_radius_bottom_right = 10
	sound_card.add_theme_stylebox_override("panel", sound_style)
	vbox.add_child(sound_card)

	var sound_margin = MarginContainer.new()
	sound_margin.add_theme_constant_override("margin_left", 14)
	sound_margin.add_theme_constant_override("margin_right", 14)
	sound_margin.add_theme_constant_override("margin_top", 12)
	sound_margin.add_theme_constant_override("margin_bottom", 12)
	sound_card.add_child(sound_margin)

	var sound_box = VBoxContainer.new()
	sound_box.add_theme_constant_override("separation", 10)
	sound_margin.add_child(sound_box)

	var sound_title = Label.new()
	sound_title.text = "ÂM THANH"
	sound_title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sound_title.add_theme_font_size_override("font_size", 16)
	sound_title.add_theme_color_override("font_color", Color(1.0, 0.91, 0.45, 1.0))
	sound_box.add_child(sound_title)

	var row_bgm = HBoxContainer.new()
	row_bgm.add_theme_constant_override("separation", 8)
	sound_box.add_child(row_bgm)

	var lbl_bgm = Label.new()
	lbl_bgm.text = "Nhạc nền"
	lbl_bgm.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lbl_bgm.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row_bgm.add_child(lbl_bgm)

	var state_bgm = Label.new()
	state_bgm.text = "Bật" if AudioManager.bgm_enabled else "Tắt"
	state_bgm.custom_minimum_size = Vector2(42, 0)
	state_bgm.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	row_bgm.add_child(state_bgm)

	var btn_bgm = CheckButton.new()
	btn_bgm.text = ""
	btn_bgm.button_pressed = AudioManager.bgm_enabled
	btn_bgm.focus_mode = Control.FOCUS_NONE
	btn_bgm.toggled.connect(func(toggled_on: bool):
		if AudioManager.bgm_enabled != toggled_on:
			AudioManager.toggle_bgm()
		state_bgm.text = "Bật" if toggled_on else "Tắt"
	)
	row_bgm.add_child(btn_bgm)

	var row_sfx = HBoxContainer.new()
	row_sfx.add_theme_constant_override("separation", 8)
	sound_box.add_child(row_sfx)

	var lbl_sfx = Label.new()
	lbl_sfx.text = "Hiệu ứng"
	lbl_sfx.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	lbl_sfx.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	row_sfx.add_child(lbl_sfx)

	var state_sfx = Label.new()
	state_sfx.text = "Bật" if AudioManager.sfx_enabled else "Tắt"
	state_sfx.custom_minimum_size = Vector2(42, 0)
	state_sfx.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	row_sfx.add_child(state_sfx)

	var btn_sfx = CheckButton.new()
	btn_sfx.text = ""
	btn_sfx.button_pressed = AudioManager.sfx_enabled
	btn_sfx.focus_mode = Control.FOCUS_NONE
	btn_sfx.toggled.connect(func(toggled_on: bool):
		AudioManager.sfx_enabled = toggled_on
		state_sfx.text = "Bật" if toggled_on else "Tắt"
	)
	row_sfx.add_child(btn_sfx)

	var vol_label = Label.new()
	vol_label.text = "Âm lượng tổng:"
	vol_label.add_theme_font_size_override("font_size", 16)
	vol_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
	sound_box.add_child(vol_label)

	var vol_slider = HSlider.new()
	vol_slider.min_value = 0.001
	vol_slider.max_value = 1.0
	vol_slider.step = 0.05
	vol_slider.value = db_to_linear(AudioServer.get_bus_volume_db(0))
	vol_slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	sound_box.add_child(vol_slider)

	var vol_value = Label.new()
	vol_value.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	vol_value.text = str(int(round(vol_slider.value * 100.0))) + "%"
	vol_value.add_theme_color_override("font_color", Color(0.84, 0.88, 0.95, 1.0))
	sound_box.add_child(vol_value)

	vol_slider.value_changed.connect(func(v: float):
		AudioServer.set_bus_volume_db(0, linear_to_db(v))
		vol_value.text = str(int(round(v * 100.0))) + "%"
	)

	var separator2 = HSeparator.new()
	separator2.add_theme_constant_override("separation", 5)
	vbox.add_child(separator2)
	# --- End Sound ---

	var btn_menu = Button.new()
	btn_menu.text = "Về Menu Chính"
	btn_menu.pressed.connect(func(): get_tree().paused=false; _on_back_to_menu_button_pressed())
	vbox.add_child(btn_menu)

	var btn_quit = Button.new()
	btn_quit.text = "Thoát Game"
	btn_quit.pressed.connect(func(): get_tree().quit())
	vbox.add_child(btn_quit)

	var btn_close = Button.new()
	btn_close.text = "Đóng"
	btn_close.pressed.connect(_hide_settings)
	vbox.add_child(btn_close)

	var base_buttons = [btn_save, btn_menu, btn_quit, btn_close]
	for btn in base_buttons:
		btn.add_theme_font_size_override("font_size", 18)
		btn.custom_minimum_size.y = 40
		btn.focus_mode = Control.FOCUS_NONE

	var btn_style = StyleBoxFlat.new()
	btn_style.bg_color = Color(0.27, 0.32, 0.40, 0.96)
	btn_style.corner_radius_top_left = 7
	btn_style.corner_radius_top_right = 7
	btn_style.corner_radius_bottom_left = 7
	btn_style.corner_radius_bottom_right = 7

	var btn_style_hover = btn_style.duplicate()
	btn_style_hover.bg_color = Color(0.35, 0.41, 0.51, 0.98)

	for btn in base_buttons:
		btn.add_theme_stylebox_override("normal", btn_style)
		btn.add_theme_stylebox_override("hover", btn_style_hover)
		btn.add_theme_stylebox_override("pressed", btn_style_hover)

	btn_bgm.add_theme_font_size_override("font_size", 18)
	btn_bgm.custom_minimum_size.y = 40
	btn_sfx.add_theme_font_size_override("font_size", 18)
	btn_sfx.custom_minimum_size.y = 40

	_settings_popup.visible = false

	var ui_node = get_node_or_null("UI")
	if ui_node: ui_node.add_child(_settings_popup)


func _setup_stall_repair_confirm_dialog() -> void:
	if _stall_repair_confirm_dialog != null:
		return
	
	var ui_node := get_node_or_null("UI")
	if ui_node == null: return

	# Lớp nền mờ (Background Dim) để làm nổi bật popup và chặn tương tác bên dưới
	_stall_repair_bg_dim = ColorRect.new()
	_stall_repair_bg_dim.name = "StallRepairDimBackground"
	_stall_repair_bg_dim.color = Color(0, 0, 0, 0.45)
	_stall_repair_bg_dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_stall_repair_bg_dim.visible = false
	_stall_repair_bg_dim.process_mode = Node.PROCESS_MODE_ALWAYS
	ui_node.add_child(_stall_repair_bg_dim)

	# Panel chính
	_stall_repair_confirm_dialog = Panel.new()
	_stall_repair_confirm_dialog.name = "StallRepairCustomPopup"
	_stall_repair_confirm_dialog.custom_minimum_size = Vector2(500, 220)
	_stall_repair_confirm_dialog.size = _stall_repair_confirm_dialog.custom_minimum_size
	_stall_repair_confirm_dialog.pivot_offset = _stall_repair_confirm_dialog.size / 2.0
	_stall_repair_confirm_dialog.visible = false
	_stall_repair_confirm_dialog.process_mode = Node.PROCESS_MODE_ALWAYS
	ui_node.add_child(_stall_repair_confirm_dialog)

	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.08, 0.1, 0.14, 0.98) # Màu tối sâu cực đẹp
	panel_style.border_width_left = 2
	panel_style.border_width_top = 2
	panel_style.border_width_right = 2
	panel_style.border_width_bottom = 2
	panel_style.border_color = Color(0.2, 0.6, 1.0, 0.4) # Viền xanh neon mờ
	panel_style.corner_radius_top_left = 24
	panel_style.corner_radius_top_right = 24
	panel_style.corner_radius_bottom_right = 24
	panel_style.corner_radius_bottom_left = 24
	panel_style.shadow_color = Color(0, 0, 0, 0.7)
	panel_style.shadow_size = 40
	panel_style.shadow_offset = Vector2(0, 10)
	_stall_repair_confirm_dialog.add_theme_stylebox_override("panel", panel_style)

	# VBox chứa nội dung
	var vbox := VBoxContainer.new()
	vbox.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	vbox.add_theme_constant_override("separation", 25) # Tăng khoảng cách để bù cho việc bỏ tiêu đề
	vbox.alignment = BoxContainer.ALIGNMENT_CENTER
	_stall_repair_confirm_dialog.add_child(vbox)

	# Body text
	_stall_repair_body_label = Label.new()
	_stall_repair_body_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_stall_repair_body_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_stall_repair_body_label.add_theme_font_size_override("font_size", 20) # Tăng size chữ một chút cho nổi bật
	_stall_repair_body_label.add_theme_color_override("font_color", Color(0.95, 0.96, 0.98))
	_stall_repair_body_label.custom_minimum_size.x = 440
	vbox.add_child(_stall_repair_body_label)

	# HBox chứa nút
	var hbox := HBoxContainer.new()
	hbox.alignment = BoxContainer.ALIGNMENT_CENTER
	hbox.add_theme_constant_override("separation", 30)
	vbox.add_child(hbox)

	# Nút xác nhận
	_stall_repair_ok_btn = Button.new()
	_stall_repair_ok_btn.custom_minimum_size = Vector2(160, 45)
	_stall_repair_ok_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_stall_repair_ok_btn.pressed.connect(_on_stall_repair_confirmed)
	hbox.add_child(_stall_repair_ok_btn)
	
	var ok_style := StyleBoxFlat.new()
	ok_style.bg_color = Color(0.1, 0.5, 0.25, 0.9) # Xanh lá chuyên nghiệp
	ok_style.corner_radius_top_left = 12
	ok_style.corner_radius_top_right = 12
	ok_style.corner_radius_bottom_right = 12
	ok_style.corner_radius_bottom_left = 12
	_stall_repair_ok_btn.add_theme_stylebox_override("normal", ok_style)
	
	var ok_hover := ok_style.duplicate()
	ok_hover.bg_color = Color(0.15, 0.65, 0.3, 1.0)
	_stall_repair_ok_btn.add_theme_stylebox_override("hover", ok_hover)

	# Nút hủy
	_stall_repair_cancel_btn = Button.new()
	_stall_repair_cancel_btn.text = "Để sau"
	_stall_repair_cancel_btn.custom_minimum_size = Vector2(120, 45)
	_stall_repair_cancel_btn.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	_stall_repair_cancel_btn.pressed.connect(_on_stall_repair_canceled)
	hbox.add_child(_stall_repair_cancel_btn)
	
	var cancel_style := StyleBoxFlat.new()
	cancel_style.bg_color = Color(0.3, 0.35, 0.4, 0.8)
	cancel_style.corner_radius_top_left = 12
	cancel_style.corner_radius_top_right = 12
	cancel_style.corner_radius_bottom_right = 12
	cancel_style.corner_radius_bottom_left = 12
	_stall_repair_cancel_btn.add_theme_stylebox_override("normal", cancel_style)
	
	var cancel_hover := cancel_style.duplicate()
	cancel_hover.bg_color = Color(0.4, 0.45, 0.5, 1.0)
	_stall_repair_cancel_btn.add_theme_stylebox_override("hover", cancel_hover)

func _show_settings() -> void:
	if _settings_popup:
		_settings_popup.visible = true
		var screen_size = get_viewport_rect().size
		_settings_popup.position = (screen_size - _settings_popup.custom_minimum_size) / 2.0
		get_tree().paused = true

func _hide_settings() -> void:
	if _settings_popup:
		var is_inventory_open = _bag_open if "_bag_open" in self else false
		_settings_popup.visible = false
		if not is_inventory_open:
			get_tree().paused = false

func _process_chili_hotkeys() -> void:
	if _bag_open or _butcher_menu_open or _map_select_open or _dino_game_open:
		return
	if _chili_auto_use_timer > 0.0:
		_chili_auto_use_timer -= get_process_delta_time()
		if _chili_auto_use_timer <= 0.0:
			_use_chili(_chili_types_list[_current_chili_index])

func _process_smoke_hotkeys() -> void:
	if _bag_open or _butcher_menu_open or _map_select_open or _dino_game_open:
		return
	if _tobacco_auto_use_timer > 0.0:
		_tobacco_auto_use_timer -= get_process_delta_time()
		if _tobacco_auto_use_timer <= 0.0:
			_execute_smoke_action(_tobacco_types_list[_current_tobacco_index])

func _process_food_hotkeys() -> void:
	if _bag_open or _butcher_menu_open or _map_select_open or _dino_game_open:
		return
	if _meat_auto_use_timer > 0.0:
		_meat_auto_use_timer -= get_process_delta_time()
		if _meat_auto_use_timer <= 0.0:
			_execute_meat_action(_meat_types_list[_current_meat_index])
	if _veggie_auto_use_timer > 0.0:
		_veggie_auto_use_timer -= get_process_delta_time()
		if _veggie_auto_use_timer <= 0.0:
			_execute_veggie_action(_veggie_types_list[_current_veggie_index])

func _execute_smoke_action(tobacco_type: String) -> void:
	if player == null or progression == null:
		return
	if player.stamina < 5.0:
		_show_top_notice("❌ Không đủ thể lực!", 2.0)
		return
	if !progression.consume_tobacco(tobacco_type):
		_show_top_notice(EMPTY_ITEM_NOTICE)
		return
	player.stamina -= 5.0
	player.stamina_changed.emit(player.stamina, player.stamina_max)
	AudioManager.play_sfx("smoke")
	var position: Vector2 = player.global_position
	var pipe_tier: int = progression.smoke_tier
	var stamina_gain: float = _get_tobacco_stamina_gain(tobacco_type, pipe_tier)
	player.recover_stamina(stamina_gain)
	var stun_time := progression.get_smoke_stun_time() * progression.get_tobacco_power_multiplier(tobacco_type)
	for node in get_tree().get_nodes_in_group("enemy"):
		if node is GangEnemy:
			var enemy := node as GangEnemy
			if enemy.global_position.distance_to(position) <= 180.0:
				enemy.apply_stun(stun_time)
	var buff_summary: String = _apply_smoke_combo_buff(tobacco_type, pipe_tier)
	if hint_label:
		hint_label.text = "Hút %s (Điếu T%d) | còn %d điếu" % [
			progression.get_tobacco_display_name(tobacco_type),
			pipe_tier,
			progression.get_tobacco_count(tobacco_type)
		]
	_show_top_notice("🚬 Đã hút %s | %s" % [progression.get_tobacco_display_name(tobacco_type), buff_summary], 2.5)
	_update_bag_panel()
	_update_hud()

func _execute_meat_action(type_name: String) -> void:
	if player == null or progression == null: return
	if !progression.consume_meat(type_name):
		_show_top_notice(EMPTY_ITEM_NOTICE)
		return
	var heal_amt = progression.get_meat_heal_amount(type_name)
	player.heal(heal_amt)
	if hint_label:
		hint_label.text = "🥩 Đã ăn %s (+%.0f HP) | còn %d miếng" % [MEAT_DISPLAY_NAME[type_name], heal_amt, progression.get_meat_count(type_name)]
	_show_top_notice("🥩 Đã ăn %s (+%.0f HP)" % [MEAT_DISPLAY_NAME[type_name], heal_amt], 2.0)
	_update_bag_panel()
	_update_hud()

func _execute_veggie_action(type_name: String) -> void:
	if player == null or progression == null: return
	if !progression.consume_veggie(type_name):
		_show_top_notice(EMPTY_ITEM_NOTICE)
		return
	var sta_amt = progression.get_veggie_stamina_recover(type_name)
	player.recover_stamina(sta_amt)
	if hint_label:
		hint_label.text = "🥬 Đã ăn %s (+%.0f Thể lực) | còn %d món" % [VEGGIE_DISPLAY_NAME[type_name], sta_amt, progression.get_veggie_count(type_name)]
	_show_top_notice("🥬 Đã ăn %s (+%.0f Thể Lực)" % [VEGGIE_DISPLAY_NAME[type_name], sta_amt], 2.0)
	_update_bag_panel()
	_update_hud()
