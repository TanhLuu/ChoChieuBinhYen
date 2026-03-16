extends Control

const GAME_SCENE_PATH := "res://scenes/main/DeskverseMain.tscn"
const SAVE_FILE_PATH := "user://deskverse_save.json"
const MENU_BGM := preload("res://assets/audio/music/idoberg-relaxing-guitar-loop-v5-245859.mp3")
const INTRO_TEXT := "[b][color=#ffd700]Chợ Chiều Bình Yên[/color][/b]\n[i][color=#d9c7b0]\"Có những khu chợ nuôi người bằng mồ hôi. Có những khu chợ bị nuốt chửng bởi máu, lửa và lòng tham. Chợ Chiều đang đứng giữa ranh giới đó.\"[/color][/i]\n\n[b]Bối cảnh[/b]\nChợ Chiều từng là một khu chợ nhỏ bình yên, nơi người ta sống nhờ sạp hàng, gánh rau, quán nước và những đồng tiền kiếm được bằng lao động thật thà. Nhưng rồi các băng đảng tràn tới, bảo kê, cướp bóc, đập phá và biến nơi này thành mảnh đất của sợ hãi.\n\n[b]Nhân vật chính[/b]\nBạn vào vai [b][color=#ffe08a]Anh[/color][/b] - một thanh niên của khu chợ, mang theo [color=#ffe08a]điếu cày[/color], [color=#ffe08a]phóng lợn[/color] và cơn giận không còn chỗ để nhẫn nhịn. Khi những người dân vô tội bị chà đạp, Anh quyết định đứng lên chiến đấu thay vì cúi đầu bỏ chạy.\n\n[b]Cậu Vàng[/b]\nĐồng hành cùng Anh là [b][color=#ffd700]Cậu Vàng[/color][/b] - người bạn bốn chân trung thành, sẵn sàng lao vào giữa vòng vây, cắn xé kẻ địch và giải cứu chủ nhân trong lúc nguy cấp. Tình bạn ấy là phần ấm áp cuối cùng còn sót lại giữa một khu chợ đang bị xé nát.\n\n[b]Địa bàn băng đảng và cuộc phản công[/b]\nTừ giữa cảnh tàn phá, những [color=#c97dff]khe nứt Địa bàn băng đảng[/color] bắt đầu mở ra. Quái vật tràn tới, còn bọn băng đảng thì lợi dụng hỗn loạn để thâu tóm cả khu chợ. Muốn bảo vệ Chợ Chiều, Anh không còn cách nào khác ngoài việc bước vào Địa bàn băng đảng, quét sạch từng ổ quái, hạ từng tên cầm đầu và giành lại công bằng cho những con người vốn chẳng có ai đứng ra bênh vực."
const GUIDE_TEXT := "[b]Điều khiển cơ bản[/b]\n• Di chuyển: [color=#ffe08a]W / A / S / D[/color]\n• Chém: [color=#ffe08a]Chuột trái[/color]  |  Phóng lợn: [color=#ffe08a]Chuột phải[/color]\n• Né/lăn: [color=#ffe08a]Space[/color]  |  Ba lô: [color=#ffe08a]Tab[/color]\n• Tương tác (Hub): [color=#ffe08a]E[/color]  |  Rút khỏi Map: [color=#ffe08a]R[/color]\n• [b]Vật phẩm (Giữ phím + Cuộn chuột):[/b]\n   - [color=#ffe08a]Q[/color]: Chọn Ớt (thả ra sau 0.2s để dùng)\n   - [color=#ffe08a]E[/color]: Chọn Thịt hồi máu\n   - [color=#ffe08a]R[/color]: Chọn Rau hồi máu\n   - [color=#ffe08a]F[/color]: Chọn Thuốc lào\n• Tổng tấn công (Cậu Vàng): [color=#ffe08a]Z[/color]\n\n[b]Gợi ý nhanh[/b]\n• Vào các map dễ trước để kiếm tiền và làm quen nhịp đánh.\n• Ưu tiên giáp và mũ nếu bạn còn yếu.\n• Save trước khi vào map khó hoặc trước khi nâng cấp.\n• Dùng kỹ năng của Cậu Vàng khi đang bị bao vây."

@onready var start_button: Button = $MenuButtons/StartButton
@onready var new_game_button: Button = $MenuButtons/NewGameButton
@onready var quit_button: Button = $MenuButtons/QuitButton
@onready var intro_button: Button = $FloatingActions/IntroButton
@onready var guide_button: Button = $FloatingActions/GuideButton
@onready var music_toggle_button: Button = $FloatingActions/MusicToggleButton
@onready var info_panel: Panel = $InfoPanel
@onready var info_title: Label = $InfoPanel/TitleBar/InfoTitle
@onready var info_text: RichTextLabel = $InfoPanel/InfoText
@onready var info_close_button: Button = $InfoPanel/CloseButton

var _menu_bgm_player: AudioStreamPlayer


func _ready() -> void:
	if start_button != null and !start_button.pressed.is_connected(_on_start_pressed):
		start_button.pressed.connect(_on_start_pressed)
	if new_game_button != null and !new_game_button.pressed.is_connected(_on_new_game_pressed):
		new_game_button.pressed.connect(_on_new_game_pressed)
	if quit_button != null and !quit_button.pressed.is_connected(_on_quit_pressed):
		quit_button.pressed.connect(_on_quit_pressed)
	if intro_button != null and !intro_button.pressed.is_connected(_on_intro_pressed):
		intro_button.pressed.connect(_on_intro_pressed)
	if guide_button != null and !guide_button.pressed.is_connected(_on_guide_pressed):
		guide_button.pressed.connect(_on_guide_pressed)
	if music_toggle_button != null and !music_toggle_button.pressed.is_connected(_on_music_toggle_pressed):
		music_toggle_button.pressed.connect(_on_music_toggle_pressed)
	if info_close_button != null and !info_close_button.pressed.is_connected(_on_info_close_pressed):
		info_close_button.pressed.connect(_on_info_close_pressed)
	if info_panel != null:
		info_panel.visible = false
	if start_button != null:
		start_button.visible = FileAccess.file_exists(SAVE_FILE_PATH)
	_setup_menu_bgm()
	_refresh_music_toggle_button(AudioManager.bgm_enabled)


func _on_start_pressed() -> void:
	if _menu_bgm_player != null:
		_menu_bgm_player.stop()
	get_tree().change_scene_to_file(GAME_SCENE_PATH)


func _on_new_game_pressed() -> void:
	if FileAccess.file_exists(SAVE_FILE_PATH):
		DirAccess.remove_absolute(SAVE_FILE_PATH)
	if _menu_bgm_player != null:
		_menu_bgm_player.stop()
	get_tree().change_scene_to_file("res://scenes/main/IntroVideoScene.tscn")


func _on_quit_pressed() -> void:
	if _menu_bgm_player != null:
		_menu_bgm_player.stop()
	get_tree().quit()


func _on_intro_pressed() -> void:
	_show_info_panel("Giới thiệu", INTRO_TEXT)


func _on_guide_pressed() -> void:
	_show_info_panel("Hướng dẫn", GUIDE_TEXT)


func _on_music_toggle_pressed() -> void:
	var is_on := AudioManager.toggle_bgm()
	if _menu_bgm_player != null:
		if is_on:
			if not _menu_bgm_player.playing:
				_menu_bgm_player.play()
		else:
			_menu_bgm_player.stop()
	_refresh_music_toggle_button(is_on)


func _on_info_close_pressed() -> void:
	if info_panel != null:
		info_panel.visible = false


func _setup_menu_bgm() -> void:
	AudioManager.stop_bgm(0.0)
	_menu_bgm_player = AudioStreamPlayer.new()
	var stream := MENU_BGM as AudioStreamMP3
	stream.loop = true
	_menu_bgm_player.stream = stream
	_menu_bgm_player.volume_db = -6.0
	_menu_bgm_player.bus = "Master"
	add_child(_menu_bgm_player)
	if AudioManager.bgm_enabled:
		_menu_bgm_player.play()


func _refresh_music_toggle_button(is_on: bool) -> void:
	if music_toggle_button == null:
		return
	music_toggle_button.text = "Âm thanh: Bật" if is_on else "Âm thanh: Tắt"
	music_toggle_button.tooltip_text = "Tắt nhạc nền" if is_on else "Bật nhạc nền"


func _show_info_panel(title: String, content: String) -> void:
	if info_panel == null:
		return
	if info_title != null:
		info_title.text = title
	if info_text != null:
		info_text.text = content
		info_text.scroll_to_line(0)
	info_panel.visible = true
