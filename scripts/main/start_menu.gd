extends Control

const GAME_SCENE_PATH := "res://scenes/main/DeskverseMain.tscn"
const SAVE_FILE_PATH := "user://deskverse_save.json"
const MENU_BGM_MIX_RATE: int = 44100
const MENU_BGM_BASE_GAIN: float = 0.14
const MENU_BGM_NOTE_SECONDS: float = 2.2
const MENU_BGM_NOTES: Array[float] = [196.0, 220.0, 246.94, 174.61, 220.0, 261.63]
const INTRO_TEXT: String = "[b]Deskverse: Chợ Chiều Nổi Loạn[/b] là game hành động top-down pha quản lý tài nguyên, nơi bạn đi từ một tay giang hồ vô danh thành trùm khu chợ.\n\n[b]Trải nghiệm cốt lõi[/b]\n• [color=#9ad1ff]Hub Chợ chiều[/color]: mua bán, nâng cấp, tối ưu build\n• [color=#9ad1ff]Dị giới nhiều bản đồ[/color]: mỗi map có theme, quái và boss riêng\n• [color=#9ad1ff]Tiến trình dài hơi[/color]: level, gear, hút thuốc lào combo, farm tiền/EXP\n\n[b]Điểm nhấn hiện tại[/b]\n• Combat nhịp nhanh: chém gần + phóng lợn tầm xa\n• Boss có hành vi và chỉ số theo cấp map\n• Cậu Vàng hỗ trợ giao tranh bằng skill riêng\n• Save/Load xuyên phiên, chơi tiếp đúng tiến độ\n\n[b]Mục tiêu của bạn[/b]\nSống sót ở Dị giới, tích lũy tài nguyên, nâng đồ đúng thời điểm và đẩy lực chiến để chinh phục toàn bộ tuyến map."
const GUIDE_TEXT: String = "[b]Điều khiển cơ bản[/b]\n• Di chuyển: [color=#ffe08a]W / A / S / D[/color]\n• Chém (cận chiến): [color=#ffe08a]Chuột trái[/color]\n• Phóng lợn (tầm xa): [color=#ffe08a]Chuột phải[/color] — tốn thể lực\n• Dùng thuốc lào: [color=#ffe08a]F[/color] — tạo buff + hiệu ứng khống chế AoE\n• Né/lăn: [color=#ffe08a]Space[/color] — né đòn thoát giao tranh\n• Tương tác / Chọn map: [color=#ffe08a]E[/color]\n• Rút khỏi Dị giới: [color=#ffe08a]R[/color]\n• Mở ba lô: [color=#ffe08a]Tab[/color]\n• [color=#ffd700]⚡ Cậu Vàng — Tổng tấn công:[/color] [color=#ffe08a]Z[/color] — phát vòng ánh vàng lan rộng, gây choáng + sát thương toàn bộ địch trong vùng\n\n[b]Kỹ năng Cậu Vàng tự động[/b]\n• [color=#9ad1ff]Bark Stun[/color]: tự động sủa làm choáng địch gần nhất mỗi 3 giây\n• [color=#9ad1ff]Cắn[/color]: lao vào cắn địch trong tầm 165px mỗi ~2.4 giây\n• [color=#9ad1ff]Tru hỗ trợ[/color]: khi HP/thể lực player thấp, hú lên hồi máu + hồi thể lực\n• [color=#ffd700]Thunder Bark (Z)[/color]: vòng sóng ánh vàng lan rộng 260px — hồi chiêu 7 giây\n\n[b]Luồng chơi tối ưu cho người mới[/b]\n1) Ở Hub: mua đồ cơ bản + kiểm tra chỉ số trước khi xuất phát\n2) Vào map [color=#9ad1ff]Hẻm Neon[/color] hoặc [color=#9ad1ff]Kho Hàng[/color] để làm quen + farm tiền/EXP\n3) Ưu tiên nâng [b]Giáp[/b] và [b]Mũ[/b] trước khi all-in vũ khí\n4) Dùng [color=#ffe08a]Z[/color] khi đang bị bao vây hoặc trước khi đánh boss\n5) Save thủ công trước khi vào map khó hoặc trước mỗi lần nâng cấp\n\n[b]Mẹo cân bằng tài nguyên[/b]\n• [color=#ff9898]Thể lực rất quan trọng[/color] — đừng spam phóng lợn liên tục, sẽ không né được\n• Không nâng cấp dàn trải; tập trung 1-2 món chủ lực để đẩy lực chiến hiệu quả\n• Cậu Vàng tự hồi máu cho bạn khi HP thấp — đừng dùng item trước khi chờ Cậu Vàng hỗ trợ\n• [color=#ff9898]Nguy cơ mất tiền khi chết[/color] — nâng ba lô để giảm tỉ lệ mất; không mang quá nhiều tiền vào map khó\n• Boss map sau mạnh hơn hẳn — làm đủ gear trước khi thử Sòng Bài, Bến Cảng Đen hoặc Thánh Địa Yakuza

[b]Cheat Codes[/b] [color=#aaaaaa](chỉ hoạt động trong gameplay)[/color]
• [color=#ff6b6b]Ctrl+M[/color] — +5000k tiền
• [color=#ff6b6b]Ctrl+H[/color] — Hồi đầy HP và thể lực
• [color=#ff6b6b]Ctrl+G[/color] — Bật/tắt God Mode (bất tử)
• [color=#ff6b6b]Ctrl+L[/color] — Lên tối đa Lv.30
• [color=#ff6b6b]Ctrl+E[/color] — +500 EXP
• [color=#ff6b6b]Ctrl+U[/color] — Max toàn bộ gear
• [color=#ff6b6b]Ctrl+K[/color] — Tiêu diệt tất cả quái trên màn hình
• [color=#ff6b6b]Ctrl+J[/color] — Reset mọi cooldown Cậu Vàng"

@onready var start_button: Button = $Panel/VBox/StartButton
@onready var new_game_button: Button = $Panel/VBox/NewGameButton
@onready var quit_button: Button = $Panel/VBox/QuitButton
@onready var intro_button: Button = $Panel/VBox/BottomActions/IntroButton
@onready var guide_button: Button = $Panel/VBox/BottomActions/GuideButton
@onready var info_panel: Panel = $InfoPanel
@onready var info_title: Label = $InfoPanel/TitleBar/InfoTitle
@onready var info_text: RichTextLabel = $InfoPanel/InfoText
@onready var info_close_button: Button = $InfoPanel/CloseButton

var _menu_bgm_player: AudioStreamPlayer
var _menu_bgm_playback: AudioStreamGeneratorPlayback
var _phase_main: float = 0.0
var _phase_harmony: float = 0.0
var _phase_pad: float = 0.0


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
	if info_close_button != null and !info_close_button.pressed.is_connected(_on_info_close_pressed):
		info_close_button.pressed.connect(_on_info_close_pressed)
	if info_panel != null:
		info_panel.visible = false
	_setup_menu_bgm()


func _process(_delta: float) -> void:
	_fill_menu_bgm_buffer()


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


func _on_info_close_pressed() -> void:
	if info_panel != null:
		info_panel.visible = false


func _setup_menu_bgm() -> void:
	_menu_bgm_player = AudioStreamPlayer.new()
	var generator := AudioStreamGenerator.new()
	generator.mix_rate = MENU_BGM_MIX_RATE
	generator.buffer_length = 0.45
	_menu_bgm_player.stream = generator
	_menu_bgm_player.volume_db = -18.0
	add_child(_menu_bgm_player)
	_menu_bgm_player.play()
	_menu_bgm_playback = _menu_bgm_player.get_stream_playback() as AudioStreamGeneratorPlayback


func _fill_menu_bgm_buffer() -> void:
	if _menu_bgm_playback == null:
		return

	var frames: int = _menu_bgm_playback.get_frames_available()
	if frames <= 0:
		return

	var mix_rate: float = float(MENU_BGM_MIX_RATE)
	var note_index: int = int(Time.get_ticks_msec() / int(MENU_BGM_NOTE_SECONDS * 1000.0)) % MENU_BGM_NOTES.size()
	var base_freq: float = MENU_BGM_NOTES[note_index]
	var harmony_freq: float = base_freq * 1.25
	var pad_freq: float = base_freq * 0.5

	for i in frames:
		_phase_main += TAU * base_freq / mix_rate
		_phase_harmony += TAU * harmony_freq / mix_rate
		_phase_pad += TAU * pad_freq / mix_rate
		if _phase_main >= TAU:
			_phase_main -= TAU
		if _phase_harmony >= TAU:
			_phase_harmony -= TAU
		if _phase_pad >= TAU:
			_phase_pad -= TAU

		var melody: float = sin(_phase_main) * 0.52
		var harmony: float = sin(_phase_harmony) * 0.3
		var pad: float = sin(_phase_pad) * 0.18
		var sample: float = (melody + harmony + pad) * MENU_BGM_BASE_GAIN
		_menu_bgm_playback.push_frame(Vector2(sample, sample))


func _show_info_panel(title: String, content: String) -> void:
	if info_panel == null:
		return
	if info_title != null:
		info_title.text = title
	if info_text != null:
		info_text.text = content
		info_text.scroll_to_line(0)
	info_panel.visible = true
