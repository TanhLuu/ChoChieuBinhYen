## AudioManager — autoload singleton
## Quản lý nhạc nền và âm thanh hiệu ứng toàn game.
## Sử dụng:
##   AudioManager.play_bgm("dark")      # phát nhạc nền
##   AudioManager.play_map_bgm(map_id)  # phát nhạc theo map
##   AudioManager.play_sfx("attack")    # phát SFX
extends Node

# --- preload âm nhạc ---
const BGM_DARK         := preload("res://assets/audio/music/bgm_dark.wav")
const BGM_HUB          := preload("res://assets/audio/music/bgm_hub.wav")
const BGM_GUITAR       := preload("res://assets/audio/music/idoberg-relaxing-guitar-loop-v5-245859.mp3")
const BGM_HUB_GUITAR   := preload("res://assets/audio/music/grand_project-kids-guitar-logo-470219.mp3")
const BGM_HEM_NEON     := preload("res://assets/audio/music/bgm_hem_neon.wav")
const BGM_KHO_HANG     := preload("res://assets/audio/music/bgm_kho_hang.wav")
const BGM_DOJO_NGAM    := preload("res://assets/audio/music/bgm_dojo_ngam.wav")
const BGM_SONG_BAI     := preload("res://assets/audio/music/bgm_song_bai.wav")
const BGM_BEN_CANG_DEN := preload("res://assets/audio/music/bgm_ben_cang_den.wav")
const BGM_PHO_BAO_KE   := preload("res://assets/audio/music/bgm_pho_bao_ke.wav")
const BGM_CHO_DEM      := preload("res://assets/audio/music/bgm_cho_dem_mafia.wav")

# --- preload SFX ---
const SFX_ATTACK    := preload("res://assets/audio/sfx/sfx_attack.wav")
const SFX_DODGE     := preload("res://assets/audio/sfx/sfx_dodge.wav")
const SFX_SMOKE     := preload("res://assets/audio/sfx/sfx_smoke.wav")
const SFX_SPEAR     := preload("res://assets/audio/sfx/sfx_spear.wav")
# Cậu Vàng SFX
const SFX_CV_BARK    := preload("res://assets/audio/sfx/sfx_cv_bark.wav")
const SFX_CV_BITE    := preload("res://assets/audio/sfx/sfx_cv_bite.wav")
const SFX_CV_HOWL    := preload("res://assets/audio/sfx/sfx_cv_howl.wav")
const SFX_CV_THUNDER := preload("res://assets/audio/sfx/sfx_cv_thunder.wav")
# Enemy / Boss SFX
const SFX_ENEMY_HIT   := preload("res://assets/audio/sfx/sfx_enemy_hit.wav")
const SFX_ENEMY_DEATH := preload("res://assets/audio/sfx/sfx_enemy_death.wav")
const SFX_BOSS_HIT    := preload("res://assets/audio/sfx/sfx_boss_hit.wav")
const SFX_BOSS_DEATH  := preload("res://assets/audio/sfx/sfx_boss_death.wav")
const SFX_BOSS_SKILL  := preload("res://assets/audio/sfx/sfx_boss_skill.wav")

# Map ID → tên BGM key
const MAP_BGM: Dictionary = {
	"hem_neon":      "hem_neon",
	"kho_hang":      "kho_hang",
	"dojo_ngam":     "dojo_ngam",
	"song_bai":      "song_bai",
	"ben_cang_den":  "ben_cang_den",
	"pho_bao_ke":    "pho_bao_ke",
	"cho_dem_mafia": "cho_dem_mafia",
}

# Map tên → stream
const BGM_MAP: Dictionary = {
	"dark":          BGM_DARK,
	"hub":           BGM_HUB,
	"guitar":        BGM_GUITAR,
	"hub_guitar":    BGM_HUB_GUITAR,
	"hem_neon":      BGM_HEM_NEON,
	"kho_hang":      BGM_KHO_HANG,
	"dojo_ngam":     BGM_DOJO_NGAM,
	"song_bai":      BGM_SONG_BAI,
	"ben_cang_den":  BGM_BEN_CANG_DEN,
	"pho_bao_ke":    BGM_PHO_BAO_KE,
	"cho_dem_mafia": BGM_CHO_DEM,
}

const SFX_MAP: Dictionary = {
	"attack":       SFX_ATTACK,
	"dodge":        SFX_DODGE,
	"smoke":        SFX_SMOKE,
	"spear":        SFX_SPEAR,
	"cv_bark":      SFX_CV_BARK,
	"cv_bite":      SFX_CV_BITE,
	"cv_howl":      SFX_CV_HOWL,
	"cv_thunder":   SFX_CV_THUNDER,
	"enemy_hit":    SFX_ENEMY_HIT,
	"enemy_death":  SFX_ENEMY_DEATH,
	"boss_hit":     SFX_BOSS_HIT,
	"boss_death":   SFX_BOSS_DEATH,
	"boss_skill":   SFX_BOSS_SKILL,
}

# Volume override theo từng track (dB) — dùng khi track quá to/nhỏ so với default.
const BGM_VOLUME_OVERRIDE: Dictionary = {
	"hub_guitar": -18.0,
}

## Phát nhạc nền cho một map_id cụ thể (fallback về "dark" nếu không có).
func play_map_bgm(map_id: String) -> void:
	var key: String = MAP_BGM.get(map_id, "dark")
	play_bgm(key)

@export var music_volume_db: float = 3.0
@export var sfx_volume_db: float = 0.0

var bgm_enabled: bool = true
var _music_player: AudioStreamPlayer
var _sfx_players: Array[AudioStreamPlayer] = []
var _sfx_pool_size: int = 6
var _sfx_idx: int = 0
var _current_bgm: String = ""


func _ready() -> void:
	# Nhạc nền — một player dùng chung, loop
	_music_player = AudioStreamPlayer.new()
	_music_player.bus = "Master"
	_music_player.volume_db = music_volume_db
	add_child(_music_player)

	# Pool SFX — nhiều player để phát đồng thời
	for i in _sfx_pool_size:
		var p := AudioStreamPlayer.new()
		p.bus = "Master"
		p.volume_db = sfx_volume_db
		add_child(p)
		_sfx_players.append(p)


## Phát nhạc nền theo tên ("dark" | "hub" | "hub_guitar" ...).
## Nếu đang phát cùng track thì bỏ qua. Tự động tắt nếu bgm_enabled = false.
func play_bgm(track_name: String) -> void:
	if track_name == _current_bgm and _music_player.playing:
		return
	if not BGM_MAP.has(track_name):
		push_warning("AudioManager: không tìm thấy BGM '%s'" % track_name)
		return
	_current_bgm = track_name
	if not bgm_enabled:
		_music_player.stop()
		return
	var stream: AudioStream = BGM_MAP[track_name]
	_music_player.stream = stream
	# Bật loop cho WAV
	if stream is AudioStreamWAV:
		(stream as AudioStreamWAV).loop_mode = AudioStreamWAV.LOOP_FORWARD
	# Bật loop cho MP3
	elif stream is AudioStreamMP3:
		(stream as AudioStreamMP3).loop = true
	_music_player.volume_db = BGM_VOLUME_OVERRIDE.get(track_name, music_volume_db)
	_music_player.play()


## Dừng nhạc nền có fade-out tuỳ chọn.
func stop_bgm(fade_time: float = 0.4) -> void:
	_current_bgm = ""
	if not _music_player.playing:
		return
	if fade_time <= 0.0:
		_music_player.stop()
		return
	var tween := create_tween()
	tween.tween_property(_music_player, "volume_db", -80.0, fade_time)
	tween.tween_callback(_music_player.stop)
	tween.tween_callback(func() -> void: _music_player.volume_db = music_volume_db)


## Bật/tắt nhạc nền. Trả về trạng thái mới (true = đang bật).
## Gọi: AudioManager.toggle_bgm()
func toggle_bgm() -> bool:
	bgm_enabled = not bgm_enabled
	if bgm_enabled:
		# Phát lại track đang nhớ
		if _current_bgm != "":
			var remembered := _current_bgm
			_current_bgm = ""          # reset để play_bgm không bỏ qua
			play_bgm(remembered)
	else:
		_music_player.stop()
	return bgm_enabled


## Phát SFX theo tên ("attack" | "dodge" | "smoke" | "spear").
func play_sfx(sfx_name: String) -> void:
	if not SFX_MAP.has(sfx_name):
		push_warning("AudioManager: không tìm thấy SFX '%s'" % sfx_name)
		return
	var player := _sfx_players[_sfx_idx]
	_sfx_idx = (_sfx_idx + 1) % _sfx_pool_size
	player.stream = SFX_MAP[sfx_name]
	player.volume_db = sfx_volume_db
	player.play()


## Điều chỉnh âm lượng nhạc nền (dB).
func set_music_volume(db: float) -> void:
	music_volume_db = db
	_music_player.volume_db = db


## Điều chỉnh âm lượng SFX (dB).
func set_sfx_volume(db: float) -> void:
	sfx_volume_db = db
	for p in _sfx_players:
		p.volume_db = db
