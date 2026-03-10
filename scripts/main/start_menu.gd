extends Control

const GAME_SCENE_PATH := "res://scenes/main/DeskverseMain.tscn"
const SAVE_FILE_PATH := "user://deskverse_save.json"
const MENU_BGM := preload("res://assets/audio/music/idoberg-relaxing-guitar-loop-v5-245859.mp3")
const INTRO_TEXT: String = "[b][color=#ffd700]Chợ Chiều Bình Yên[/color][/b]\n[i][color=#cccccc]\"Có những khu chợ nuôi người bằng mồ hôi. Có những khu chợ bị nuốt chửng bởi máu, lửa và lòng tham. Chợ Chiều đang đứng giữa ranh giới đó.\"[/color][/i]\n\n[b]Bối cảnh[/b]\nChợ Chiều từng là một khu chợ nhỏ bình yên, nơi người ta sống nhờ sạp hàng, gánh rau, quán nước và những đồng tiền kiếm được bằng lao động thật thà. Nhưng rồi các băng đảng tràn tới, bảo kê, cướp bóc, đập phá và biến nơi này thành mảnh đất của sợ hãi.\n\n[b]Nhân vật chính[/b]\nBạn vào vai [b][color=#ffe08a]Anh[/color][/b] — một thanh niên của khu chợ, mang theo [color=#ffe08a]điếu cày[/color], [color=#ffe08a]phóng lợn[/color] và cơn giận không còn chỗ để nhẫn nhịn. Khi những người dân vô tội bị chà đạp, Anh quyết định đứng lên chiến đấu thay vì cúi đầu bỏ chạy.\n\n[b]Cậu Vàng[/b]\nĐồng hành cùng Anh là [b][color=#ffd700]Cậu Vàng[/color][/b] — người bạn bốn chân trung thành, sẵn sàng lao vào giữa vòng vây, cắn xé kẻ địch và giải cứu chủ nhân trong lúc nguy cấp. Tình bạn ấy là phần ấm áp cuối cùng còn sót lại giữa một khu chợ đang bị xé nát.\n\n[b]Dị Giới và cuộc phản công[/b]\nTừ giữa cảnh tàn phá, những [color=#c97dff]khe nứt Dị giới[/color] bắt đầu mở ra. Quái vật tràn tới, còn bọn băng đảng thì lợi dụng hỗn loạn để thâu tóm cả khu chợ. Muốn bảo vệ Chợ Chiều, Anh không còn cách nào khác ngoài việc bước vào Dị giới, quét sạch từng ổ quái, hạ từng tên cầm đầu và giành lại công bằng cho những con người vốn chẳng có ai đứng ra bênh vực.\n\n[b]Mục tiêu của bạn[/b]\n• [color=#9ad1ff]Bảo vệ Chợ Chiều[/color]: giữ lại nơi sinh sống của người dân\n• [color=#c97dff]Đánh sập các thế lực đứng sau[/color]: truy đuổi băng đảng và boss Dị giới\n• [color=#ffe08a]Trở nên đủ mạnh để phản kháng[/color]: kiếm tiền, nâng đồ, sống sót và đánh trả đến cùng\n\n[b][color=#ff9898]Lời thề[/color][/b]\nĐây không chỉ là một cuộc đi săn quái. Đây là cuộc phản công của một người con khu chợ, vì những sạp hàng bị đập nát, vì những người yếu thế bị cướp mất miếng cơm, và vì một Chợ Chiều xứng đáng được yên bình trở lại."
const GUIDE_TEXT: String = "[b]Điều khiển cơ bản[/b]\n• Di chuyển: [color=#ffe08a]W / A / S / D[/color]\n• Chém (cận chiến): [color=#ffe08a]Chuột trái[/color]\n• Phóng lợn (tầm xa): [color=#ffe08a]Chuột phải[/color] — tốn thể lực\n• Dùng điếu cày (thuốc lào): [color=#ffe08a]F[/color] — tốn [color=#ff9898]5 thể lực[/color]; choáng AoE + buff tấn công có thời hạn\n• Né/lăn: [color=#ffe08a]Space[/color] — tốn thể lực, né đòn thoát giao tranh\n• Tương tác / Chọn map: [color=#ffe08a]E[/color]\n• Rút khỏi Dị giới: [color=#ffe08a]R[/color]\n• Mở ba lô: [color=#ffe08a]Tab[/color]\n• [color=#ffd700]⚡ Cậu Vàng — Tổng tấn công:[/color] [color=#ffe08a]Z[/color] — phát vòng ánh vàng lan rộng, gây choáng + sát thương toàn bộ địch trong vùng\n• [color=#ff7f50]Tung ớt chứa (phím số):[/color]\n  [color=#ffe08a][1] Ờt bột[/color] — AoE rộng (220px), choáng 1.2s, buff +0.6⚔️ / 6s\n  [color=#ffe08a][2] Ờt khô[/color] — tầm 160px, choáng 2s, buff +1.6⚔️ / 8s\n  [color=#ffe08a][3] Ờt ngâm[/color] — tầm 130px, choáng 3s, buff +0.5⚔️ +5%💥 / 10s\n  [color=#ffe08a][4] Ờt hiểm[/color] — tầm 90px, choáng 4.5s, buff +3⚔️ +4%💥 / 12s\n\n[b]Kỹ năng Cậu Vàng tự động[/b]\n• [color=#9ad1ff]Bark Stun[/color]: tự động sủa làm choáng địch gần nhất mỗi 3 giây\n• [color=#9ad1ff]Cắn[/color]: lao vào cắn địch trong tầm 165px mỗi ~2.4 giây\n• [color=#9ad1ff]Tru hỗ trợ[/color]: khi HP/thể lực player thấp, hú lên hồi máu + hồi thể lực\n• [color=#ffd700]Thunder Bark (Z)[/color]: vòng sóng ánh vàng lan rộng 260px — hồi chiêu 7 giây\n\n[b]Luồng chơi tối ưu cho người mới[/b]\n1) Ở Hub: mua đồ cơ bản + kiểm tra chỉ số trước khi xuất phát\n2) Vào map [color=#9ad1ff]Hẻm Neon[/color] hoặc [color=#9ad1ff]Kho Hàng[/color] để làm quen + farm tiền/EXP\n3) Ưu tiên nâng [b]Giáp[/b] và [b]Mũ[/b] trước khi all-in vũ khí\n4) Dùng [color=#ffe08a]Z[/color] khi đang bị bao vây hoặc trước khi đánh boss\n5) Save thủ công trước khi vào map khó hoặc trước mỗi lần nâng cấp\n\n[b]Mẹo cân bằng tài nguyên[/b]\n• [color=#ff9898]Thể lực rất quan trọng[/color] — đừng spam phóng lợn liên tục, sẽ không né được\n• Không nâng cấp dàn trải; tập trung 1-2 món chủ lực để đẩy lực chiến hiệu quả\n• Cậu Vàng tự hồi máu cho bạn khi HP thấp — đừng dùng item trước khi chờ Cậu Vàng hỗ trợ\n• [color=#ff9898]Nguy cơ mất tiền khi chết[/color] — nâng ba lô để giảm tỉ lệ mất; không mang quá nhiều tiền vào map khó\n• Boss map sau mạnh hơn hẳn — làm đủ gear trước khi thử Sòng Bài, Bến Cảng Đen hoặc Thánh Địa Yakuza"

@onready var start_button: Button = $Panel/VBox/StartButton
@onready var new_game_button: Button = $Panel/VBox/NewGameButton
@onready var quit_button: Button = $Panel/VBox/QuitButton
@onready var intro_button: Button = $Panel/VBox/BottomActions/IntroButton
@onready var guide_button: Button = $Panel/VBox/BottomActions/GuideButton
@onready var music_toggle_button: Button = $Panel/VBox/BottomActions/MusicToggleButton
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
		var has_save: bool = FileAccess.file_exists(SAVE_FILE_PATH)
		start_button.visible = has_save
	_setup_menu_bgm()



func _on_start_pressed() -> void:
	if _menu_bgm_player != null:
		_menu_bgm_player.stop()
	get_tree().change_scene_to_file(GAME_SCENE_PATH)


func _on_new_game_pressed() -> void:
	if FileAccess.file_exists(SAVE_FILE_PATH):
		DirAccess.remove_absolute(SAVE_FILE_PATH)
	if _menu_bgm_player != null:
		_menu_bgm_player.stop()
	get_tree().change_scene_to_file(GAME_SCENE_PATH)


func _on_quit_pressed() -> void:
	if _menu_bgm_player != null:
		_menu_bgm_player.stop()
	get_tree().quit()


func _on_intro_pressed() -> void:
	_show_info_panel("Giới thiệu game", INTRO_TEXT)


func _on_guide_pressed() -> void:
	_show_info_panel("Hướng dẫn chơi", GUIDE_TEXT)


func _on_music_toggle_pressed() -> void:
	var is_on: bool
	if _menu_bgm_player != null:
		if _menu_bgm_player.playing:
			_menu_bgm_player.stop()
			is_on = false
		else:
			_menu_bgm_player.play()
			is_on = true
	if music_toggle_button != null:
		music_toggle_button.text = "🎵" if is_on else "🔇"
		music_toggle_button.tooltip_text = "Tắt nhạc nền" if is_on else "Bật nhạc nền"


func _on_info_close_pressed() -> void:
	if info_panel != null:
		info_panel.visible = false


func _setup_menu_bgm() -> void:
	# Dừng bất kỳ nhạc nền nào đang phát từ AudioManager (ví dụ: BGM chợ chiều)
	AudioManager.stop_bgm(0.0)
	_menu_bgm_player = AudioStreamPlayer.new()
	var stream := MENU_BGM as AudioStreamMP3
	stream.loop = true
	_menu_bgm_player.stream = stream
	_menu_bgm_player.volume_db = -6.0
	_menu_bgm_player.bus = "Master"
	add_child(_menu_bgm_player)
	_menu_bgm_player.play()


func _show_info_panel(title: String, content: String) -> void:
	if info_panel == null:
		return
	if info_title != null:
		info_title.text = title
	if info_text != null:
		info_text.text = content
		info_text.scroll_to_line(0)
	info_panel.visible = true
