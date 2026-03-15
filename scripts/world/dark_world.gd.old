class_name DarkWorld
extends Node2D

@export var world_size: Vector2 = Vector2(2400, 1400)
@export var entry_point: Vector2 = Vector2(250, 700)
@export var return_gate_point: Vector2 = Vector2(2220, 700)

const DEFAULT_ZONE_RECTS: Array[Rect2] = [
	Rect2(640, 250, 220, 220),
	Rect2(1040, 820, 280, 220),
	Rect2(1510, 260, 260, 230),
	Rect2(1800, 920, 260, 230)
]

const MAP_ZONE_LAYOUTS := {
	# Hẻm Neon: 2 khối nhà hai bên tạo hẻm hẹp + 2 chướng ngại cuối
	"hem_neon": [
		Rect2(440, 60, 280, 480),
		Rect2(860, 880, 300, 400),
		Rect2(1300, 60, 300, 460),
		Rect2(1840, 880, 300, 400)
	],
	# Kho Hàng: container xếp thành hàng ngang
	"kho_hang": [
		Rect2(460, 100, 400, 240),
		Rect2(940, 900, 440, 360),
		Rect2(1460, 100, 380, 220),
		Rect2(1880, 880, 320, 400)
	],
	# Dojo Ngầm: phòng tập đối xứng hai bên
	"dojo_ngam": [
		Rect2(500, 120, 320, 360),
		Rect2(980, 860, 320, 400),
		Rect2(1460, 120, 320, 360),
		Rect2(1900, 840, 280, 420)
	],
	# Sòng Bài: sảnh casino + phòng VIP
	"song_bai": [
		Rect2(500, 140, 360, 320),
		Rect2(960, 840, 380, 320),
		Rect2(1480, 140, 340, 300),
		Rect2(1860, 840, 320, 360)
	],
	# Bến Cảng Đen: bến + nhà kho, nước phía bắc
	"ben_cang_den": [
		Rect2(440, 60, 440, 220),
		Rect2(900, 880, 460, 360),
		Rect2(1440, 60, 400, 240),
		Rect2(1880, 860, 320, 400)
	],
	# Phố Bảo Kê: nhà phố dày đặc tạo ngõ hẹp
	"pho_bao_ke": [
		Rect2(480, 160, 380, 260),
		Rect2(920, 900, 400, 360),
		Rect2(1420, 180, 360, 260),
		Rect2(1880, 900, 300, 360)
	],
	# Chợ Đêm: quầy chợ xếp thành mê cung
	"cho_dem_mafia": [
		Rect2(460, 100, 320, 400),
		Rect2(880, 900, 360, 360),
		Rect2(1360, 100, 320, 380),
		Rect2(1860, 880, 300, 400)
	],
	# Thánh Địa Yakuza: điện thờ + vườn đá, phức tạp nhất
	"thanh_dia_yakuza": [
		Rect2(420, 80, 340, 420),
		Rect2(880, 860, 360, 440),
		Rect2(1400, 80, 380, 420),
		Rect2(1860, 840, 340, 460)
	]
}

const MAP_ZONE_COLORS := {
	"hem_neon": {"bg": Color(0.1, 0.08, 0.14), "fill": Color(0.26, 0.12, 0.34), "border": Color(0.89, 0.34, 0.95), "grid": Color(0.19, 0.14, 0.24)},
	"kho_hang": {"bg": Color(0.11, 0.11, 0.14), "fill": Color(0.22, 0.2, 0.28), "border": Color(0.72, 0.7, 0.86), "grid": Color(0.17, 0.16, 0.2)},
	"dojo_ngam": {"bg": Color(0.11, 0.08, 0.11), "fill": Color(0.23, 0.14, 0.22), "border": Color(0.82, 0.52, 0.72), "grid": Color(0.17, 0.11, 0.19)},
	"song_bai": {"bg": Color(0.08, 0.08, 0.13), "fill": Color(0.2, 0.12, 0.3), "border": Color(0.9, 0.68, 0.36), "grid": Color(0.16, 0.12, 0.22)},
	"ben_cang_den": {"bg": Color(0.08, 0.1, 0.13), "fill": Color(0.15, 0.18, 0.24), "border": Color(0.57, 0.81, 0.98), "grid": Color(0.14, 0.16, 0.2)},
	"pho_bao_ke": {"bg": Color(0.12, 0.08, 0.09), "fill": Color(0.24, 0.15, 0.19), "border": Color(0.96, 0.49, 0.45), "grid": Color(0.19, 0.13, 0.17)},
	"cho_dem_mafia": {"bg": Color(0.1, 0.08, 0.12), "fill": Color(0.2, 0.16, 0.25), "border": Color(0.83, 0.56, 0.96), "grid": Color(0.16, 0.13, 0.2)},
	"thanh_dia_yakuza": {"bg": Color(0.08, 0.07, 0.1), "fill": Color(0.16, 0.13, 0.2), "border": Color(0.98, 0.7, 0.45), "grid": Color(0.14, 0.11, 0.18)}
}

const MAP_SPAWN_POINTS := {
	# Hẻm Neon: dọc theo hẻm zigzag, canh chốt 2 bên
	"hem_neon": [
		Vector2(370, 700), Vector2(580, 560), Vector2(650, 860),
		Vector2(800, 700), Vector2(1020, 560), Vector2(1100, 840),
		Vector2(1200, 690), Vector2(1440, 570), Vector2(1540, 860),
		Vector2(1680, 700), Vector2(1900, 540), Vector2(2000, 860)
	],
	# Kho Hàng: phân tán theo làn container
	"kho_hang": [
		Vector2(360, 700), Vector2(560, 540), Vector2(640, 880),
		Vector2(820, 680), Vector2(1040, 520), Vector2(1120, 860),
		Vector2(1280, 700), Vector2(1500, 560), Vector2(1600, 860),
		Vector2(1760, 700), Vector2(1920, 520), Vector2(2080, 880)
	],
	# Dojo: đối xứng 2 bên sân tập
	"dojo_ngam": [
		Vector2(380, 700), Vector2(600, 560), Vector2(660, 860),
		Vector2(820, 610), Vector2(1040, 700), Vector2(1100, 860),
		Vector2(1260, 560), Vector2(1380, 700), Vector2(1560, 580),
		Vector2(1700, 840), Vector2(1920, 700), Vector2(2060, 560)
	],
	# Sòng Bài: canh các bàn và lối vào
	"song_bai": [
		Vector2(380, 700), Vector2(580, 560), Vector2(640, 880),
		Vector2(840, 700), Vector2(1060, 560), Vector2(1140, 840),
		Vector2(1300, 700), Vector2(1520, 580), Vector2(1600, 860),
		Vector2(1800, 700), Vector2(1980, 560), Vector2(2100, 860)
	],
	# Bến Cảng: dọc bến, canh cần cẩu và kho
	"ben_cang_den": [
		Vector2(360, 700), Vector2(580, 340), Vector2(640, 840),
		Vector2(820, 680), Vector2(1060, 320), Vector2(1120, 860),
		Vector2(1280, 700), Vector2(1520, 340), Vector2(1600, 840),
		Vector2(1780, 700), Vector2(1940, 360), Vector2(2100, 860)
	],
	# Phố Bảo Kê: các điểm chặn ngõ, nóc nhà, v.v.
	"pho_bao_ke": [
		Vector2(380, 700), Vector2(580, 540), Vector2(660, 880),
		Vector2(820, 700), Vector2(1040, 540), Vector2(1140, 880),
		Vector2(1280, 700), Vector2(1500, 540), Vector2(1600, 880),
		Vector2(1760, 700), Vector2(1980, 540), Vector2(2080, 880)
	],
	# Chợ Đêm: giữa các quầy hàng, lối đi mê cung
	"cho_dem_mafia": [
		Vector2(380, 700), Vector2(580, 560), Vector2(660, 840),
		Vector2(800, 700), Vector2(1020, 560), Vector2(1120, 840),
		Vector2(1260, 700), Vector2(1480, 580), Vector2(1580, 840),
		Vector2(1760, 700), Vector2(1940, 560), Vector2(2080, 840)
	],
	# Thánh Địa: canh cổng torii, vườn đá, điện trung tâm
	"thanh_dia_yakuza": [
		Vector2(380, 700), Vector2(560, 560), Vector2(640, 840),
		Vector2(800, 620), Vector2(1040, 700), Vector2(1100, 840),
		Vector2(1260, 560), Vector2(1400, 700), Vector2(1560, 840),
		Vector2(1760, 700), Vector2(1960, 560), Vector2(2100, 840)
	]
}

const MAP_ROLE_POOLS := {
	"hem_neon": [
		{"role_id": "knife_runner", "skill": "dash", "color": Color(0.95, 0.55, 0.5)},
		{"role_id": "street_brawler", "skill": "heavy_hit", "color": Color(0.95, 0.78, 0.5)},
		{"role_id": "gunner", "skill": "burst", "color": Color(0.84, 0.87, 0.96)},
		{"role_id": "captain", "skill": "frenzy", "color": Color(0.98, 0.52, 0.78)}
	],
	"kho_hang": [
		{"role_id": "forklift_guard", "skill": "guard", "color": Color(0.58, 0.76, 0.96)},
		{"role_id": "crate_runner", "skill": "dash", "color": Color(0.92, 0.65, 0.48)},
		{"role_id": "dock_gunner", "skill": "burst", "color": Color(0.82, 0.9, 0.97)},
		{"role_id": "hazmat_chemist", "skill": "poison", "color": Color(0.6, 0.91, 0.7)},
		{"role_id": "container_enforcer", "skill": "stomp", "color": Color(0.93, 0.62, 0.62)}
	],
	"dojo_ngam": [
		{"role_id": "dojo_blade", "skill": "blink", "color": Color(0.79, 0.66, 0.96)},
		{"role_id": "dojo_guard", "skill": "guard", "color": Color(0.64, 0.74, 0.95)},
		{"role_id": "dojo_striker", "skill": "heavy_hit", "color": Color(0.95, 0.77, 0.52)},
		{"role_id": "dojo_shadow", "skill": "dash", "color": Color(0.95, 0.58, 0.53)},
		{"role_id": "dojo_captain", "skill": "frenzy", "color": Color(0.97, 0.48, 0.74)}
	],
	"song_bai": [
		{"role_id": "pit_brawler", "skill": "stomp", "color": Color(0.94, 0.63, 0.58)},
		{"role_id": "chip_guard", "skill": "guard", "color": Color(0.56, 0.74, 0.95)},
		{"role_id": "vip_gunner", "skill": "burst", "color": Color(0.86, 0.89, 0.96)},
		{"role_id": "cheater_assassin", "skill": "blink", "color": Color(0.8, 0.64, 0.95)},
		{"role_id": "pit_captain", "skill": "frenzy", "color": Color(0.98, 0.54, 0.76)}
	],
	"ben_cang_den": [
		{"role_id": "harbor_sniper", "skill": "burst", "color": Color(0.77, 0.89, 0.98)},
		{"role_id": "dock_brute", "skill": "stomp", "color": Color(0.93, 0.6, 0.55)},
		{"role_id": "smuggler_dash", "skill": "dash", "color": Color(0.95, 0.66, 0.5)},
		{"role_id": "cargo_guard", "skill": "guard", "color": Color(0.57, 0.78, 0.97)},
		{"role_id": "toxic_loader", "skill": "poison", "color": Color(0.59, 0.91, 0.71)},
		{"role_id": "port_captain", "skill": "frenzy", "color": Color(0.99, 0.53, 0.72)}
	],
	"pho_bao_ke": [
		{"role_id": "street_taxer", "skill": "heavy_hit", "color": Color(0.96, 0.75, 0.5)},
		{"role_id": "alley_runner", "skill": "dash", "color": Color(0.95, 0.56, 0.5)},
		{"role_id": "block_guard", "skill": "guard", "color": Color(0.58, 0.75, 0.96)},
		{"role_id": "roof_shooter", "skill": "burst", "color": Color(0.83, 0.9, 0.97)},
		{"role_id": "night_assassin", "skill": "blink", "color": Color(0.77, 0.63, 0.95)},
		{"role_id": "gang_captain", "skill": "frenzy", "color": Color(0.99, 0.52, 0.72)}
	],
	"cho_dem_mafia": [
		{"role_id": "auction_guard", "skill": "guard", "color": Color(0.61, 0.77, 0.96)},
		{"role_id": "black_vendor", "skill": "poison", "color": Color(0.58, 0.91, 0.7)},
		{"role_id": "shadow_buyer", "skill": "blink", "color": Color(0.78, 0.66, 0.96)},
		{"role_id": "price_enforcer", "skill": "stomp", "color": Color(0.95, 0.61, 0.56)},
		{"role_id": "market_gunner", "skill": "burst", "color": Color(0.84, 0.9, 0.97)},
		{"role_id": "market_captain", "skill": "frenzy", "color": Color(0.98, 0.5, 0.74)}
	],
	"thanh_dia_yakuza": [
		{"role_id": "katana_guard", "skill": "guard", "color": Color(0.62, 0.74, 0.95)},
		{"role_id": "silent_killer", "skill": "blink", "color": Color(0.79, 0.64, 0.96)},
		{"role_id": "temple_enforcer", "skill": "stomp", "color": Color(0.95, 0.61, 0.56)},
		{"role_id": "ceremony_gunner", "skill": "burst", "color": Color(0.84, 0.9, 0.98)},
		{"role_id": "venom_blade", "skill": "poison", "color": Color(0.59, 0.91, 0.7)},
		{"role_id": "ronin_dash", "skill": "dash", "color": Color(0.95, 0.57, 0.52)},
		{"role_id": "yakuza_captain", "skill": "frenzy", "color": Color(0.99, 0.52, 0.74)}
	]
}

const MAP_CHARACTER_TEXTURES := {
	"hem_neon": [
		"res://assets/art/darkworld_chars/hem_neon_street.svg",
		"res://assets/art/darkworld_chars/hem_neon_blade.svg"
	],
	"kho_hang": [
		"res://assets/art/darkworld_chars/kho_hang_guard.svg",
		"res://assets/art/darkworld_chars/kho_hang_loader.svg"
	],
	"dojo_ngam": [
		"res://assets/art/darkworld_chars/dojo_ngam_swordsman.svg",
		"res://assets/art/darkworld_chars/dojo_ngam_shadow.svg"
	],
	"song_bai": [
		"res://assets/art/darkworld_chars/song_bai_suit.svg",
		"res://assets/art/darkworld_chars/song_bai_roulette.svg"
	],
	"ben_cang_den": [
		"res://assets/art/darkworld_chars/ben_cang_docker.svg",
		"res://assets/art/darkworld_chars/ben_cang_sniper.svg"
	],
	"pho_bao_ke": [
		"res://assets/art/darkworld_chars/pho_bao_ke_collector.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_runner.svg"
	],
	"cho_dem_mafia": [
		"res://assets/art/darkworld_chars/cho_dem_vendor.svg",
		"res://assets/art/darkworld_chars/cho_dem_mask.svg"
	],
	"thanh_dia_yakuza": [
		"res://assets/art/darkworld_chars/thanh_dia_ronin.svg",
		"res://assets/art/darkworld_chars/thanh_dia_kunoichi.svg"
	]
}

const MAP_BOSS_TEXTURES := {
	"hem_neon": [
		"res://assets/art/darkworld_chars/boss_neon_overlord.svg",
		"res://assets/art/darkworld_chars/boss_pho_bao_ke.svg"
	],
	"kho_hang": [
		"res://assets/art/darkworld_chars/boss_kho_hang.svg",
		"res://assets/art/darkworld_chars/kho_hang_guard.svg"
	],
	"dojo_ngam": [
		"res://assets/art/darkworld_chars/boss_dojo_master.svg",
		"res://assets/art/darkworld_chars/dojo_ngam_shadow.svg"
	],
	"song_bai": [
		"res://assets/art/darkworld_chars/boss_song_bai.svg",
		"res://assets/art/darkworld_chars/song_bai_suit.svg"
	],
	"ben_cang_den": [
		"res://assets/art/darkworld_chars/boss_ben_cang.svg",
		"res://assets/art/darkworld_chars/ben_cang_sniper.svg"
	],
	"pho_bao_ke": [
		"res://assets/art/darkworld_chars/boss_pho_bao_ke.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_collector.svg"
	],
	"cho_dem_mafia": [
		"res://assets/art/darkworld_chars/boss_cho_dem.svg",
		"res://assets/art/darkworld_chars/cho_dem_mask.svg"
	],
	"thanh_dia_yakuza": [
		"res://assets/art/darkworld_chars/thanh_dia_ronin.svg",
		"res://assets/art/darkworld_chars/boss_yakuza_oyabun.svg"
	]
}

# Định nghĩa cá tính riêng cho từng boss theo map: role_id, skill, màu, kiểu animation, đánh xa/gần
const MAP_BOSS_OVERRIDES := {
	# Map 1 — Hẻm Neon
	"hem_neon": [
		{"role_id": "boss_overlord",    "skill": "frenzy",   "color": Color(0.98, 0.22, 0.14), "anim_style": "lean",   "is_ranged": false},
		{"role_id": "boss_shadow",      "skill": "shadow",   "color": Color(0.46, 0.18, 0.94), "anim_style": "glitch", "is_ranged": false},
	],
	# Map 2 — Kho Hàng: trùm tank canh kho + kẻ bắn độc từ xa
	"kho_hang": [
		{"role_id": "boss_smuggler",    "skill": "guard",    "color": Color(0.55, 0.78, 0.98), "anim_style": "charge", "is_ranged": false},
		{"role_id": "boss_foreman",     "skill": "burst",    "color": Color(0.58, 0.92, 0.70), "anim_style": "pulse",  "is_ranged": true},
	],
	# Map 3 — Dojo Ngầm: võ sư kiếm đạo + sát thủ tàng hình
	"dojo_ngam": [
		{"role_id": "boss_dojo_master", "skill": "warlord",  "color": Color(0.92, 0.58, 0.36), "anim_style": "spin",   "is_ranged": false},
		{"role_id": "boss_dojo_blade",  "skill": "shadow",   "color": Color(0.82, 0.55, 0.98), "anim_style": "float",  "is_ranged": false},
	],
	# Map 4 — Sòng Bài: ông trùm sòng bài bắn xa + tên đòi nợ cận chiến
	"song_bai": [
		{"role_id": "boss_casino_king", "skill": "overlord", "color": Color(0.98, 0.82, 0.34), "anim_style": "sway",   "is_ranged": true},
		{"role_id": "boss_debt_enforce","skill": "stomp",    "color": Color(0.96, 0.38, 0.34), "anim_style": "charge", "is_ranged": false},
	],
	# Map 5 — Bến Cảng Đen: thuyền trưởng bắn xa + đội trưởng cần cẩu cận chiến
	"ben_cang_den": [
		{"role_id": "boss_harbor_capt", "skill": "burst",    "color": Color(0.52, 0.76, 0.98), "anim_style": "orbit",  "is_ranged": true},
		{"role_id": "boss_crane_chief", "skill": "stomp",    "color": Color(0.74, 0.92, 0.54), "anim_style": "lean",   "is_ranged": false},
	],
	# Map 6 — Phố Bảo Kê: trùm cận chiến tank + sát thủ đêm bắn xa blink
	"pho_bao_ke": [
		{"role_id": "boss_protector",   "skill": "overlord", "color": Color(0.98, 0.50, 0.34), "anim_style": "charge", "is_ranged": false},
		{"role_id": "boss_night_blade", "skill": "shadow",   "color": Color(0.70, 0.40, 0.98), "anim_style": "float",  "is_ranged": true},
	],
	# Map 7 — Chợ Đêm Mafia: chủ chợ bắn xa + trưởng sát thủ cận chiến
	"cho_dem_mafia": [
		{"role_id": "boss_market_lord", "skill": "burst",    "color": Color(0.86, 0.54, 0.98), "anim_style": "pulse",  "is_ranged": true},
		{"role_id": "boss_shadow_chief","skill": "warlord",  "color": Color(0.30, 0.26, 0.98), "anim_style": "glitch", "is_ranged": false},
	],
	# Map 8 — Thánh Địa Yakuza: phó trưởng kiếm đạo + ông trùm oyabun (boss cuối)
	"thanh_dia_yakuza": [
		{"role_id": "boss_yakuza_sub",  "skill": "warlord",  "color": Color(0.96, 0.58, 0.36), "anim_style": "spin",   "is_ranged": false},
		{"role_id": "boss_oyabun",      "skill": "overlord", "color": Color(0.99, 0.82, 0.38), "anim_style": "sway",   "is_ranged": false},
	],
}

const MAP_BACKGROUND_TEXTURES := {
	"hem_neon": "res://assets/art/darkworld_maps/hem_neon_bg.svg",
	"kho_hang": "res://assets/art/darkworld_maps/kho_hang_bg.svg",
	"dojo_ngam": "res://assets/art/darkworld_maps/dojo_ngam_bg.svg",
	"song_bai": "res://assets/art/darkworld_maps/song_bai_bg.svg",
	"ben_cang_den": "res://assets/art/darkworld_maps/ben_cang_den_bg.svg",
	"pho_bao_ke": "res://assets/art/darkworld_maps/pho_bao_ke_bg.svg",
	"cho_dem_mafia": "res://assets/art/darkworld_maps/cho_dem_mafia_bg.svg",
	"thanh_dia_yakuza": "res://assets/art/darkworld_maps/thanh_dia_yakuza_bg.svg"
}

const MAP_GRID_STYLES := {
	"hem_neon": {"cell": 88, "thickness": 1.0, "color": Color(0.33, 0.2, 0.45, 0.4)},
	"kho_hang": {"cell": 120, "thickness": 1.0, "color": Color(0.35, 0.38, 0.42, 0.24)},
	"dojo_ngam": {"cell": 104, "thickness": 1.0, "color": Color(0.45, 0.3, 0.32, 0.24)},
	"song_bai": {"cell": 96, "thickness": 1.0, "color": Color(0.42, 0.36, 0.24, 0.28)},
	"ben_cang_den": {"cell": 128, "thickness": 1.0, "color": Color(0.22, 0.37, 0.48, 0.22)},
	"pho_bao_ke": {"cell": 108, "thickness": 1.0, "color": Color(0.5, 0.29, 0.26, 0.24)},
	"cho_dem_mafia": {"cell": 100, "thickness": 1.0, "color": Color(0.46, 0.34, 0.56, 0.26)},
	"thanh_dia_yakuza": {"cell": 116, "thickness": 1.0, "color": Color(0.46, 0.36, 0.28, 0.24)}
}

var _collision_root: Node2D
var _enemy_spawns: Array[Vector2] = []
var _spawn_profiles: Array[Dictionary] = []
var _map_catalog: Dictionary = {}
var _map_background_cache: Dictionary = {}
var _prop_tex_cache: Dictionary = {}

const _PROP_TEXTURES := {
	"hem_neon":         "res://assets/art/world/props/building_neon_club.svg",
	"kho_hang":         "res://assets/art/world/props/building_warehouse.svg",
	"dojo_ngam":        "res://assets/art/world/props/building_dojo.svg",
	"song_bai":         "res://assets/art/world/props/building_casino.svg",
	"ben_cang_den":     "res://assets/art/world/props/building_dock_house.svg",
	"pho_bao_ke":       "res://assets/art/world/props/building_slum.svg",
	"cho_dem_mafia":    "res://assets/art/world/props/building_market.svg",
	"thanh_dia_yakuza": "res://assets/art/world/props/building_shrine.svg"
}

# Ảnh riêng cho từng ô vùng (4 vùng / map) – dùng tài nguyên có sẵn trong project
const _ZONE_PROP_TEXTURES := {
	"hem_neon": [
		"res://assets/art/world/props/building_neon_club.svg",
		"res://assets/art/world/props/building_slum.svg",
		"res://assets/art/world/props/building_neon_club.svg",
		"res://assets/art/world/props/building_slum.svg"
	],
	"kho_hang": [
		"res://assets/art/world/props/building_warehouse.svg",
		"res://assets/art/world/props/building_warehouse.svg",
		"res://assets/art/world/props/building_warehouse.svg",
		"res://assets/art/world/props/building_warehouse.svg"
	],
	"dojo_ngam": [
		"res://assets/art/world/props/building_dojo.svg",
		"res://assets/art/world/props/building_dojo.svg",
		"res://assets/art/world/props/building_dojo.svg",
		"res://assets/art/world/props/building_dojo.svg"
	],
	"song_bai": [
		"res://assets/art/world/props/building_casino.svg",
		"res://assets/art/world/props/building_casino.svg",
		"res://assets/art/world/props/building_casino.svg",
		"res://assets/art/world/props/building_casino.svg"
	],
	"ben_cang_den": [
		"res://assets/art/world/props/building_dock_house.svg",
		"res://assets/art/world/props/building_dock_house.svg",
		"res://assets/art/world/props/building_dock_house.svg",
		"res://assets/art/world/props/building_dock_house.svg"
	],
	"pho_bao_ke": [
		"res://assets/art/world/props/building_slum.svg",
		"res://assets/art/world/props/building_market.svg",
		"res://assets/art/world/props/building_slum.svg",
		"res://assets/art/world/props/building_market.svg"
	],
	"cho_dem_mafia": [
		"res://assets/art/world/props/building_market.svg",
		"res://assets/art/world/props/building_market.svg",
		"res://assets/art/world/props/building_market.svg",
		"res://assets/art/world/props/building_market.svg"
	],
	"thanh_dia_yakuza": [
		"res://assets/art/world/props/building_shrine.svg",
		"res://assets/art/world/props/building_shrine.svg",
		"res://assets/art/world/props/building_shrine.svg",
		"res://assets/art/world/props/building_shrine.svg"
	]
}
var _map_order: Array[String] = [
	"hem_neon",
	"kho_hang",
	"dojo_ngam",
	"song_bai",
	"ben_cang_den",
	"pho_bao_ke",
	"cho_dem_mafia",
	"thanh_dia_yakuza"
]
var _active_map_id: String = "hem_neon"


func _ready() -> void:
	_build_map_catalog()
	_set_active_map_internal(_active_map_id)
	_build_colliders()
	queue_redraw()


func get_entry_point() -> Vector2:
	return entry_point


func get_return_gate_point() -> Vector2:
	return return_gate_point


func get_enemy_spawns() -> Array[Vector2]:
	return _enemy_spawns.duplicate()


func get_spawn_profiles() -> Array[Dictionary]:
	return _spawn_profiles.duplicate(true)


func get_active_zone_rects() -> Array[Rect2]:
	var source_layout: Array = DEFAULT_ZONE_RECTS
	if MAP_ZONE_LAYOUTS.has(_active_map_id):
		source_layout = MAP_ZONE_LAYOUTS[_active_map_id] as Array

	var typed_layout: Array[Rect2] = []
	for rect_value in source_layout:
		if rect_value is Rect2:
			typed_layout.append(rect_value as Rect2)

	if typed_layout.is_empty():
		typed_layout = DEFAULT_ZONE_RECTS.duplicate()

	return typed_layout


func get_map_entries() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for map_id in _map_order:
		if !_map_catalog.has(map_id):
			continue
		var map_data: Dictionary = _map_catalog[map_id]
		result.append({
			"id": map_id,
			"title": String(map_data.get("title", map_id)),
			"theme": String(map_data.get("theme", "")),
			"tier": int(map_data.get("tier", 1)),
			"npc_count": (map_data.get("archetypes", []) as Array).size(),
			"boss_count": (map_data.get("bosses", []) as Array).size()
		})
	return result


func get_active_map_id() -> String:
	return _active_map_id


func get_active_map_name() -> String:
	if !_map_catalog.has(_active_map_id):
		return "Dị Giới"
	return String((_map_catalog[_active_map_id] as Dictionary).get("title", "Dị Giới"))


func get_active_map_detail_text() -> String:
	if !_map_catalog.has(_active_map_id):
		return ""
	var map_data: Dictionary = _map_catalog[_active_map_id]
	var npcs: Array = map_data.get("archetypes", []) as Array
	var bosses: Array = map_data.get("bosses", []) as Array
	return "%s\nNPC: %s\nBoss: %s" % [
		String(map_data.get("theme", "")),
		", ".join(npcs),
		", ".join(bosses)
	]


func set_active_map(map_id: String) -> bool:
	if !_map_catalog.has(map_id):
		return false
	_set_active_map_internal(map_id)
	_build_colliders()
	queue_redraw()
	return true


func set_collision_enabled(enabled: bool) -> void:
	if _collision_root == null:
		return
	for body in _collision_root.get_children():
		for shape_node in body.get_children():
			if shape_node is CollisionShape2D:
				(shape_node as CollisionShape2D).disabled = !enabled


func _build_map_catalog() -> void:
	_map_catalog = {
		"hem_neon": {
			"title": "Hẻm Neon",
			"theme": "Giang ho pho dem, dan anh chiem ngo hem.",
			"tier": 1,
			"zones": ["Ngo vao", "Khu ve si", "Khu thu phi", "San thu linh"],
			"archetypes": ["Tay canh dao", "Trom xe", "Bao ke quan bar", "Canh gioi hem"],
			"bosses": ["Dai ca Neon", "Sat thu den duong"]
		},
		"kho_hang": {
			"title": "Kho Hàng",
			"theme": "Tong kho buôn lậu có xe nâng, bãi container và đội gác vũ trang.",
			"tier": 2,
			"zones": ["Cổng quét thẻ", "Bãi container", "Kho lạnh số 9", "Tháp điều phối"],
			"archetypes": ["Gác kho xe nâng", "Vác thuê buôn lậu", "Canh camera", "Tay súng bến", "Đội dỡ hàng", "Lính tuần ray"],
			"bosses": ["Chu kho den", "Ke buon lau so 2"]
		},
		"dojo_ngam": {
			"title": "Dojo Ngầm",
			"theme": "Võ đường ngầm tuyển sát thủ, nội quy thép và đòn kết liễu nhanh.",
			"tier": 3,
			"zones": ["Sân nhập môn", "Phòng mộc nhân", "Hành lang huyết lộ", "Võ đài trưởng môn"],
			"archetypes": ["Đệ tử dao ngắn", "Kẻ ám tập", "Kiếm thủ đen", "Tông đồ phản đòn", "Lính canh dojo", "Trợ giáo tàn nhẫn"],
			"bosses": ["Su phu bong dem", "Song sat tay kiem"]
		},
		"song_bai": {
			"title": "Sòng Bài",
			"theme": "Sòng bài tội phạm, khu VIP đầy vệ sĩ và sát thủ áo vest.",
			"tier": 4,
			"zones": ["Sảnh đổi chip", "Bàn cược cao", "Kho két tầng hầm", "Phòng VIP đỏ"],
			"archetypes": ["Bảo kê bàn bạc", "Con bạc gian", "Vệ sĩ vest", "Thủ quỹ đen", "Tay đòi nợ", "Nội gián sảnh"],
			"bosses": ["Ong trum con bac", "Chu no nha cai", "Ke don no"]
		},
		"ben_cang_den": {
			"title": "Bến Cảng Đen",
			"theme": "Bến cảng đen nơi mafia giao dịch vũ khí và hàng cấm theo tàu.",
			"tier": 5,
			"zones": ["Bãi xe bọc thép", "Cầu cảng số 3", "Trạm cần cẩu", "Kho kiểm hàng cấm"],
			"archetypes": ["Lính radar", "Xạ thủ cẩu hàng", "Đội nổ mìn", "Tay lái container", "Bảo kê bến", "Gác hải quan đen", "Đao phủ cầu cảng"],
			"bosses": ["Thuyen truong den", "Doi truong can cau", "Mafia ben cang"]
		},
		"pho_bao_ke": {
			"title": "Phố Bảo Kê",
			"theme": "Phố bảo kê chia địa bàn, thu phí theo ngõ và phục kích ban đêm.",
			"tier": 6,
			"zones": ["Đầu phố đỏ", "Ngã tư thu phí", "Xóm nhà trọ", "Sân tập kết"],
			"archetypes": ["Đầu gấu thu tô", "Đàn em gác ngõ", "Đội chặn xe", "Tay súng mái nhà", "Kẻ cận chiến", "Trinh sát hẻm", "Kẻ xiết nợ"],
			"bosses": ["Trum bao ke", "Ke thu tien", "Sat thu pho dem"]
		},
		"cho_dem_mafia": {
			"title": "Chợ Đêm Mafia",
			"theme": "Chợ đêm mafia: buôn đồ cấm, đấu giá máu và thuê sát thủ.",
			"tier": 7,
			"zones": ["Cổng chợ đen", "Lô hàng cấm", "Hành lang đổi mạng", "Sàn đấu giá ngầm"],
			"archetypes": ["Gác chợ đen", "Buôn tin mật", "Sát thủ thuê", "Bảo kê sàn đấu", "Thợ độc dược", "Lính áp tải", "Đao thủ hóa trang", "Canh lối thoát"],
			"bosses": ["Chu cho den", "Truong sat thu", "Ke dau gia den"]
		},
		"thanh_dia_yakuza": {
			"title": "Thánh Địa Yakuza",
			"theme": "Thánh địa yakuza có nghi lễ kiếm đạo và lớp phòng thủ nhiều tầng.",
			"tier": 8,
			"zones": ["Cổng thần đạo", "Vườn kiếm máu", "Đường sắt nghi lễ", "Điện thủ lĩnh"],
			"archetypes": ["Ronin canh cổng", "Kiếm sĩ hắc y", "Vệ sĩ thần đạo", "Phi dao gia tộc", "Cung thủ điện", "Đội giáp thép", "Pháp sư độc", "Đao trưởng yakuza"],
			"bosses": ["Pho truong yakuza", "Nhi sat thu gia toc", "Ong trum yakuza"]
		}
	}


func _set_active_map_internal(map_id: String) -> void:
	_active_map_id = map_id
	_generate_spawn_profiles()


func _generate_spawn_profiles() -> void:
	_spawn_profiles.clear()
	_enemy_spawns.clear()
	if !_map_catalog.has(_active_map_id):
		return

	var map_data: Dictionary = _map_catalog[_active_map_id]
	var archetypes: Array = map_data.get("archetypes", []) as Array
	var bosses: Array = map_data.get("bosses", []) as Array
	var tier: int = int(map_data.get("tier", 1))

	var base_positions: Array[Vector2] = []
	var raw_spawn_points: Array = MAP_SPAWN_POINTS.get(_active_map_id, MAP_SPAWN_POINTS.get("hem_neon", [])) as Array
	for spawn_value in raw_spawn_points:
		if spawn_value is Vector2:
			base_positions.append(spawn_value as Vector2)
	if base_positions.is_empty():
		var fallback_spawns: Array = MAP_SPAWN_POINTS.get("hem_neon", []) as Array
		for spawn_value in fallback_spawns:
			if spawn_value is Vector2:
				base_positions.append(spawn_value as Vector2)

	var role_templates: Array[Dictionary] = []
	var raw_role_pool: Array = MAP_ROLE_POOLS.get(_active_map_id, MAP_ROLE_POOLS.get("hem_neon", [])) as Array
	for role_value in raw_role_pool:
		if role_value is Dictionary:
			role_templates.append(role_value as Dictionary)
	if role_templates.is_empty():
		var fallback_roles: Array = MAP_ROLE_POOLS.get("hem_neon", []) as Array
		for role_value in fallback_roles:
			if role_value is Dictionary:
				role_templates.append(role_value as Dictionary)

	var map_texture_pool: Array[String] = []
	var raw_map_textures: Array = MAP_CHARACTER_TEXTURES.get(_active_map_id, MAP_CHARACTER_TEXTURES.get("hem_neon", [])) as Array
	for texture_value in raw_map_textures:
		map_texture_pool.append(String(texture_value))

	if base_positions.is_empty() or role_templates.is_empty():
		return

	var normal_count: int = clampi(8 + tier, 9, base_positions.size())
	for i in normal_count:
		var spawn_pos: Vector2 = base_positions[i]
		var depth_ratio: float = clampf((spawn_pos.x - 560.0) / 1500.0, 0.0, 1.0)
		var archetype_name: String = "Dan em"
		if archetypes.size() > 0:
			archetype_name = String(archetypes[(i + int(randi() % archetypes.size())) % archetypes.size()])
		var role_data: Dictionary = role_templates[(i + tier + (randi() % 3)) % role_templates.size()]
		var texture_path: String = String(role_data.get("texture_path", ""))
		if texture_path.is_empty() and !map_texture_pool.is_empty():
			texture_path = map_texture_pool[(i + tier) % map_texture_pool.size()]

		var profile := {
			"position": spawn_pos,
			"name": archetype_name,
			"role_id": String(role_data.get("role_id", "street_brawler")),
			"skill": String(role_data.get("skill", "heavy_hit")),
			"color": role_data.get("color", Color(0.95, 0.35, 0.3)),
			"texture_path": texture_path,
			"is_boss": false,
			"depth": depth_ratio,
			"hp_mult": 1.0 + depth_ratio * 1.33 + float(tier - 1) * 0.27,
			"speed_mult": 1.0 + depth_ratio * 0.45 + float(tier - 1) * 0.08,
			"damage_mult": 1.0 + depth_ratio * 0.5 + float(tier - 1) * 0.07,
			"money_mult": 1.0 + depth_ratio * 0.7 + float(tier - 1) * 0.1,
			"exp_drop": 14 + int(round(depth_ratio * 12.0)) + tier * 2
		}
		_spawn_profiles.append(profile)
		_enemy_spawns.append(spawn_pos)

	var boss_count: int = clampi((map_data.get("bosses", []) as Array).size(), 1, 2)
	var boss_positions: Array[Vector2] = [Vector2(1940, 680), Vector2(2060, 1040), Vector2(2140, 430)]
	var boss_templates: Array[Dictionary] = [
		{"role_id": "boss_overlord", "skill": "overlord", "color": Color(1.0, 0.52, 0.42)},
		{"role_id": "boss_warlord", "skill": "warlord", "color": Color(0.96, 0.67, 0.44)},
		{"role_id": "boss_shadow", "skill": "shadow", "color": Color(0.9, 0.56, 0.98)}
	]
	var map_boss_overrides: Array = MAP_BOSS_OVERRIDES.get(_active_map_id, []) as Array
	var boss_texture_pool: Array[String] = []
	var raw_boss_textures: Array = MAP_BOSS_TEXTURES.get(_active_map_id, MAP_BOSS_TEXTURES.get("hem_neon", [])) as Array
	for boss_texture_value in raw_boss_textures:
		boss_texture_pool.append(String(boss_texture_value))
	for boss_index in boss_count:
		var boss_name: String = "Boss"
		if bosses.size() > 0:
			boss_name = String(bosses[boss_index % bosses.size()])
		var boss_pos: Vector2 = boss_positions[boss_index]
		var boss_role: Dictionary = (map_boss_overrides[boss_index] as Dictionary) if boss_index < map_boss_overrides.size() else boss_templates[boss_index % boss_templates.size()]
		var boss_texture_path: String = ""
		if !boss_texture_pool.is_empty():
			boss_texture_path = boss_texture_pool[boss_index % boss_texture_pool.size()]
		var boss_damage_min: float = clampf(6.0 + float(tier - 1) * 1.0 + float(boss_index) * 1.3, 6.0, 18.0)
		var boss_damage_max: float = clampf(10.0 + float(tier - 1) * 1.67 + float(boss_index) * 2.33, 10.0, 27.0)
		var boss_profile := {
			"position": boss_pos,
			"name": boss_name,
			"role_id": String(boss_role.get("role_id", "boss_overlord")),
			"skill": String(boss_role.get("skill", "overlord")),
			"color": boss_role.get("color", Color(1.0, 0.52, 0.3)),
			"texture_path": boss_texture_path,
			"is_boss": true,
			"boss_damage_min": boss_damage_min,
			"boss_damage_max": maxf(boss_damage_min + 1.0, boss_damage_max),
			"boss_keep_distance": 22.0 + float(boss_index) * 5.0,
			"boss_chase_distance": 400.0 + float(tier) * 20.0 + float(boss_index) * 10.0,
			"depth": 1.0,
			"hp_mult": 0.5 + float(tier) * 0.83 + float(boss_index) * 0.5,
			"speed_mult": 1.05 + float(tier) * 0.05,
			"damage_mult": 1.33 + float(tier) * 0.18 + float(boss_index) * 0.1,
			"money_mult": 2.0 + float(tier) * 0.2,
			"exp_drop": 34 + tier * 8 + boss_index * 6
		}
		_spawn_profiles.append(boss_profile)
		_enemy_spawns.append(boss_pos)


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

	for zone_rect in get_active_zone_rects():
		_add_wall(zone_rect)


func _add_wall(rect: Rect2) -> void:
	var body := StaticBody2D.new()
	body.position = rect.position + rect.size * 0.5
	_collision_root.add_child(body)

	var shape := RectangleShape2D.new()
	shape.size = rect.size
	var collision := CollisionShape2D.new()
	collision.shape = shape
	body.add_child(collision)


# ────────────────────────────────────────────────────────────
# Hàm vẽ phụ trợ MỚI
# ────────────────────────────────────────────────────────────

## Vẽ tường hẻm với ô cửa sổ và vết graffiti
func _draw_alley_wall(rect: Rect2, wall_color: Color, accent: Color) -> void:
	# Đổ bóng của tòa nhà ra nền
	draw_rect(Rect2(rect.position + Vector2(10, 10), rect.size), Color(0, 0, 0, 0.55), true)
	# Thân tường gradient
	draw_rect(rect, wall_color, true)
	draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, rect.size.y * 0.4), wall_color.darkened(0.15), true)
	
	# Viền dưới và trên
	draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, 14), wall_color.darkened(0.3), true)
	draw_rect(Rect2(rect.position.x, rect.end.y - 12, rect.size.x, 12), wall_color.darkened(0.4), true)
	
	# Kẻ các rãnh gạch/tôn xước
	var lines_cnt: int = int(rect.size.x / 50.0)
	for i in range(1, lines_cnt):
		var lx: float = rect.position.x + i * 50.0
		draw_line(Vector2(lx, rect.position.y), Vector2(lx, rect.end.y), wall_color.darkened(0.2), 2.0)

	# Đường ống nước gỉ sét
	var pipe_x: float = rect.position.x + rect.size.x * 0.15
	draw_rect(Rect2(pipe_x, rect.position.y, 8, rect.size.y), Color(0.25, 0.28, 0.3), true)
	# Các đai nẹp đường ống gắn vào tường
	var pipe_segs: int = int(rect.size.y / 60)
	for i in range(1, pipe_segs):
		draw_rect(Rect2(pipe_x - 3, rect.position.y + i * 60, 14, 5), Color(0.12, 0.12, 0.12), true)
		
	# Cáp điện treo loằng ngoằng
	draw_line(Vector2(rect.position.x, rect.position.y + rect.size.y * 0.10), Vector2(rect.end.x, rect.position.y + rect.size.y * 0.16), Color(0.08, 0.08, 0.08), 3.0)
	draw_line(Vector2(rect.position.x, rect.position.y + rect.size.y * 0.13), Vector2(rect.end.x, rect.position.y + rect.size.y * 0.11), Color(0.08, 0.08, 0.08), 2.0)
	
	# Cục nóng điều hoà (AC units) giả lập cyberpunk
	var ac_x: float = rect.position.x + rect.size.x * 0.70
	var ac_y: float = rect.position.y + rect.size.y * 0.40
	# Đổ bóng cục AC
	draw_rect(Rect2(ac_x + 6, ac_y + 6, 44, 34), Color(0, 0, 0, 0.6), true)
	draw_rect(Rect2(ac_x, ac_y, 44, 34), Color(0.7, 0.75, 0.8), true)
	draw_rect(Rect2(ac_x, ac_y, 44, 34), Color(0.15, 0.15, 0.15), false, 2.0)
	draw_circle(Vector2(ac_x + 15, ac_y + 17), 11.0, Color(0.2, 0.2, 0.2)) # quạt
	draw_line(Vector2(ac_x + 30, ac_y + 8), Vector2(ac_x + 40, ac_y + 8), Color(0.2, 0.2, 0.2), 2.0)
	draw_line(Vector2(ac_x + 30, ac_y + 15), Vector2(ac_x + 40, ac_y + 15), Color(0.2, 0.2, 0.2), 2.0)
	draw_line(Vector2(ac_x + 30, ac_y + 22), Vector2(ac_x + 40, ac_y + 22), Color(0.2, 0.2, 0.2), 2.0)
	draw_circle(Vector2(ac_x + 35, ac_y + 30), 2.0, Color(0.9, 0.2, 0.2)) # đèn báo nhỏ
	
	# Cửa sổ ngẫu nhiên (sáng lên)
	var cols: int = maxi(2, int(rect.size.x / 90))
	for c in cols:
		var wx: float = rect.position.x + 40.0 + float(c) * ((rect.size.x - 50.0) / float(cols))
		var wy: float = rect.position.y + rect.size.y * 0.22
		# Khung cửa
		draw_rect(Rect2(wx - 4, wy - 4, 32, 40), wall_color.darkened(0.4), true)
		# Halo sáng mờ phát ra
		draw_rect(Rect2(wx - 10, wy - 10, 44, 52), Color(0.1, 0.9, 0.8, 0.08), true)
		# Kính
		draw_rect(Rect2(wx, wy, 10, 14), Color(0.85, 0.98, 0.92, 0.9), true)
		draw_rect(Rect2(wx + 14, wy, 10, 14), Color(0.85, 0.98, 0.92, 0.9), true)
		draw_rect(Rect2(wx, wy + 18, 10, 14), accent.lightened(0.4), true)
		draw_rect(Rect2(wx + 14, wy + 18, 10, 14), Color(0.4, 0.95, 0.8, 0.9), true)
		# Phản chiếu chéo trên kính
		draw_line(Vector2(wx + 2, wy + 2), Vector2(wx + 8, wy + 8), Color(1,1,1,0.5), 2.0)
		draw_line(Vector2(wx + 2, wy + 20), Vector2(wx + 8, wy + 26), Color(1,1,1,0.5), 2.0)
		# Viền ngoài cửa 
		draw_rect(Rect2(wx - 4, wy - 4, 32, 40), Color(0.1, 0.1, 0.1), false, 2.0)

	# Graffiti rực rỡ (mô phỏng chữ xịt sơn neon phát sáng)
	var gx: float = rect.position.x + rect.size.x * 0.45
	var gy: float = rect.position.y + rect.size.y * 0.75
	# Vòng sáng hào quang
	draw_circle(Vector2(gx + 15, gy + 5), 28.0, Color(accent.r, accent.g, accent.b, 0.15))
	# Nét graffiti
	draw_line(Vector2(gx, gy), Vector2(gx + 25, gy - 12), accent, 4.5)
	draw_line(Vector2(gx + 5, gy - 10), Vector2(gx + 20, gy + 15), accent.lightened(0.3), 3.5)
	draw_line(Vector2(gx + 12, gy + 2), Vector2(gx + 40, gy + 6), accent.lightened(0.5), 2.5)
	draw_line(Vector2(gx + 22, gy - 6), Vector2(gx + 32, gy - 16), accent, 3.5)
	draw_circle(Vector2(gx + 45, gy - 2), 4.0, accent.lightened(0.2))

## Vẽ cổng neon vòm trên cao
func _draw_neon_arch(center_x: float, y_top: float, width: float, text: String, col: Color) -> void:
	var half := width * 0.5
	# Bóng đổ vòm
	draw_rect(Rect2(center_x - half + 8, y_top + 8, width, 16), Color(0, 0, 0, 0.5), true)
	
	# Cột trái (dày và chi tiết hơn)
	draw_rect(Rect2(center_x - half - 10, y_top, 20, 100), Color(0.15, 0.15, 0.18), true)
	draw_rect(Rect2(center_x - half - 8, y_top, 16, 100), col.darkened(0.5), true)
	draw_rect(Rect2(center_x - half - 15, y_top + 80, 30, 20), Color(0.12, 0.12, 0.15), true)
	
	# Cột phải
	draw_rect(Rect2(center_x + half - 10, y_top, 20, 100), Color(0.15, 0.15, 0.18), true)
	draw_rect(Rect2(center_x + half - 8, y_top, 16, 100), col.darkened(0.5), true)
	draw_rect(Rect2(center_x + half - 15, y_top + 80, 30, 20), Color(0.12, 0.12, 0.15), true)
	
	# Xà ngang khung sắt
	draw_rect(Rect2(center_x - half, y_top - 6, width, 24), Color(0.1, 0.1, 0.1), true)
	draw_rect(Rect2(center_x - half, y_top, width, 12), col.darkened(0.3), true)
	
	# Ống neon phát sáng rực rỡ
	# Halo glow
	draw_rect(Rect2(center_x - half - 10, y_top - 10, width + 20, 44), Color(col.r, col.g, col.b, 0.15), true)
	draw_rect(Rect2(center_x - half - 4, y_top - 2, width + 8, 16), Color(col.r, col.g, col.b, 0.3), true)
	# Neon core lõi trắng sáng
	draw_rect(Rect2(center_x - half, y_top + 2, width, 6), col.lightened(0.6), true)
	draw_rect(Rect2(center_x - half + 2, y_top + 3, width - 4, 4), Color(1, 1, 1, 0.8), true)
	
	# Bảng Tên Neon
	# Nền bảng mờ
	var text_w := 140.0
	var text_h := 36.0
	var bg_rect := Rect2(center_x - text_w*0.5, y_top + 22, text_w, text_h)
	draw_rect(bg_rect, Color(0.05, 0.05, 0.05, 0.8), true)
	draw_rect(bg_rect, col, false, 2.0)
	
	# Halo chữ
	draw_string(ThemeDB.fallback_font, Vector2(center_x - text_w*0.5 + 24, y_top + 48), text,
			HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(col.r, col.g, col.b, 0.4))
	# Chữ chính
	draw_string(ThemeDB.fallback_font, Vector2(center_x - text_w*0.5 + 24, y_top + 48), text,
			HORIZONTAL_ALIGNMENT_LEFT, -1, 22, col.lightened(0.5))

## Vẽ hàng rào điện/kẽm gai
func _draw_electric_fence(from_x: float, to_x: float, y: float, col: Color) -> void:
	draw_line(Vector2(from_x, y), Vector2(to_x, y), col, 2.5)
	draw_line(Vector2(from_x, y + 10), Vector2(to_x, y + 10), col.darkened(0.2), 1.5)
	var step := 56.0
	var x := from_x
	while x < to_x:
		draw_rect(Rect2(x - 4, y - 22, 8, 32), col.darkened(0.15), true)
		# tia điện
		draw_line(Vector2(x - 6, y - 4), Vector2(x + 2, y + 8), Color(0.9, 0.96, 0.5, 0.7), 1.0)
		draw_line(Vector2(x + 2, y + 8), Vector2(x + 8, y - 2), Color(0.9, 0.96, 0.5, 0.5), 1.0)
		x += step

## Vẽ nhiều quầy chợ liên tiếp theo hàng ngang
func _draw_market_row(start_x: float, y: float, count: int, body_col: Color, canopy_col: Color) -> void:
	for i in count:
		var sx := start_x + float(i) * 180
		_draw_market_stall(Rect2(sx, y, 160, 110), body_col, canopy_col)
		# đèn lồng treo trước quầy
		draw_circle(Vector2(sx + 80, y - 20), 7.0, Color(0.96, 0.68, 0.28))
		draw_circle(Vector2(sx + 80, y - 20), 12.0, Color(0.96, 0.68, 0.28, 0.25))

## Vẽ đèn lồng đỏ dây treo
func _draw_lantern_string(from_x: float, to_x: float, y: float, col: Color) -> void:
	# dây điện chùng võng xuống (tạo đường cong giả bằng line segments)
	var segments := 10
	var last_pt := Vector2(from_x, y)
	var step_w := (to_x - from_x) / segments
	for i in range(1, segments + 1):
		var nx := from_x + i * step_w
		# đường võng parabola
		var t := float(i) / segments
		var ny := y + sin(t * PI) * 18.0
		var npt := Vector2(nx, ny)
		draw_line(last_pt, npt, Color(0.1, 0.1, 0.1), 2.0)
		last_pt = npt

	var spacing := 90.0
	var x := from_x + 45.0
	while x < to_x - 40:
		# Tính toạ độ y trên dây độ chùng
		var t := (x - from_x) / (to_x - from_x)
		var ly := y + sin(t * PI) * 18.0
		
		# Hào quang đèn lồng
		draw_circle(Vector2(x, ly + 14), 22.0, Color(col.r, col.g, col.b, 0.12))
		draw_circle(Vector2(x, ly + 14), 14.0, Color(col.r, col.g, col.b, 0.25))
		
		# Lõi đèn lồng oval (chấm sáng giữa)
		draw_circle(Vector2(x, ly + 14), 8.0, col)
		draw_circle(Vector2(x, ly + 14), 4.0, col.lightened(0.5))
		
		# Cuống và tua rua
		draw_rect(Rect2(x - 2, ly, 4, 6), Color(0.15, 0.12, 0.1), true)
		draw_line(Vector2(x, ly + 22), Vector2(x, ly + 28), col.darkened(0.3), 1.5)
		
		x += spacing

## Vẽ tàu hàng đơn giản ở vùng nước
func _draw_cargo_ship(rect: Rect2, hull_col: Color) -> void:
	# thân tàu
	draw_rect(rect, hull_col, true)
	# cabin
	var cab := Rect2(rect.position.x + rect.size.x * 0.55, rect.position.y - 30, rect.size.x * 0.3, 30)
	draw_rect(cab, hull_col.lightened(0.18), true)
	# ống khói
	draw_rect(Rect2(cab.position.x + 12, cab.position.y - 22, 12, 22), hull_col.darkened(0.1), true)
	# cửa sổ cabin
	draw_rect(Rect2(cab.position.x + 6, cab.position.y + 6, 12, 10), Color(0.84, 0.9, 0.95, 0.7), true)
	# mặt nước gợn quanh tàu
	draw_line(Vector2(rect.position.x - 30, rect.end.y - 4), Vector2(rect.end.x + 30, rect.end.y - 4),
			Color(0.24, 0.42, 0.58, 0.5), 2.0)

## Vẽ đường phố với lòng đường, vỉa hè và đèn đường 2 bên
func _draw_street_with_sidewalk(y_road: float, road_h: float, road_col: Color, lane_col: Color, lamp_col: Color) -> void:
	var sw_h: float = 30.0
	# --- Vỉa hè trên ---
	var top_sw_rect := Rect2(0, y_road - sw_h, world_size.x, sw_h)
	draw_rect(top_sw_rect, road_col.darkened(0.15), true)
	draw_rect(Rect2(0, y_road - 4, world_size.x, 4), Color(0.2, 0.2, 0.22), true) # Viền bê tông/curb
	# Grid chỉ gạch trên vỉa hè
	for x in range(0, int(world_size.x), 24):
		draw_line(Vector2(x, y_road - sw_h), Vector2(x, y_road), road_col.darkened(0.3), 1.5)
	draw_line(Vector2(0, y_road - sw_h * 0.5), Vector2(world_size.x, y_road - sw_h * 0.5), road_col.darkened(0.3), 1.5)

	# --- Lòng đường ---
	_draw_road(Rect2(0, y_road, world_size.x, road_h), road_col, lane_col)
	
	# --- Vỉa hè dưới ---
	var bottom_sw_rect := Rect2(0, y_road + road_h, world_size.x, sw_h)
	draw_rect(bottom_sw_rect, road_col.darkened(0.15), true)
	draw_rect(Rect2(0, y_road + road_h, world_size.x, 4), Color(0.2, 0.2, 0.22), true) # Viền bê tông/curb 2
	for x in range(0, int(world_size.x), 24):
		draw_line(Vector2(x, y_road + road_h), Vector2(x, y_road + road_h + sw_h), road_col.darkened(0.3), 1.5)
	draw_line(Vector2(0, y_road + road_h + sw_h * 0.5), Vector2(world_size.x, y_road + road_h + sw_h * 0.5), road_col.darkened(0.3), 1.5)

	# Nắp cống ngẫu nhiên gần lề (Sewer grates)
	var sw_holes := [200, 560, 920, 1400, 1900, 2300]
	for tx in sw_holes:
		# Vẽ dưới
		draw_circle(Vector2(tx, y_road + road_h + 16), 10.0, Color(0.15, 0.15, 0.15))
		draw_circle(Vector2(tx, y_road + road_h + 16), 10.0, road_col.darkened(0.4), false, 2.0)
		draw_line(Vector2(tx - 6, y_road + road_h + 12), Vector2(tx + 6, y_road + road_h + 12), road_col.darkened(0.4), 1.5)
		draw_line(Vector2(tx - 8, y_road + road_h + 16), Vector2(tx + 8, y_road + road_h + 16), road_col.darkened(0.4), 1.5)
		draw_line(Vector2(tx - 6, y_road + road_h + 20), Vector2(tx + 6, y_road + road_h + 20), road_col.darkened(0.4), 1.5)

	# --- Đèn đường mỗi 340px ---
	var lx := 180.0
	while lx < world_size.x - 100:
		_draw_lamp(Vector2(lx, y_road), lamp_col)
		lx += 340

## Vẽ cột trụ đền (dọc cao)
func _draw_shrine_column(x: float, y_top: float, height: float, col: Color) -> void:
	draw_rect(Rect2(x - 8, y_top, 16, height), col, true)
	draw_rect(Rect2(x - 12, y_top - 10, 24, 12), col.lightened(0.2), true)
	draw_rect(Rect2(x - 12, y_top + height, 24, 14), col.darkened(0.1), true)

## Vẽ spotlight (cone ánh sáng chiếu từ trần xuống)
func _draw_spotlight(pos: Vector2, col: Color) -> void:
	# Lõi sáng trắng nhỏ
	var core_pts := PackedVector2Array([
		pos, pos + Vector2(-15, 90), pos + Vector2(15, 90)
	])
	draw_colored_polygon(core_pts, Color(1, 1, 1, 0.4))
	
	# Vòng lan toả trung bình
	var med_pts := PackedVector2Array([
		pos, pos + Vector2(-35, 140), pos + Vector2(35, 140)
	])
	draw_colored_polygon(med_pts, Color(col.r, col.g, col.b, 0.2))

	# Vòng lan xa mờ nhất
	var out_pts := PackedVector2Array([
		pos, pos + Vector2(-65, 180), pos + Vector2(65, 180)
	])
	draw_colored_polygon(out_pts, Color(col.r, col.g, col.b, 0.08))
	
	# Bóng đèn
	draw_circle(pos, 5.0, col.lightened(0.6))
	draw_arc(pos, 8.0, 0, PI, 10, Color(0.1, 0.1, 0.1), 3.0)

## Vẽ khu container với viền sắt và số thùng
func _draw_container_block(rect: Rect2, col: Color) -> void:
	_draw_container_stack(rect, col)
	# số thùng (ID nhãn)
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(8, 24), "CTR-%02d" % (int(rect.position.x) % 99),
			HORIZONTAL_ALIGNMENT_LEFT, -1, 13, Color(0.88, 0.88, 0.88, 0.6))
	# đèn báo hiệu đỏ góc
	draw_circle(rect.position + Vector2(rect.size.x - 10, 10), 5.0, Color(0.9, 0.25, 0.25))

## Vẽ ô cờ bạc / nền casino
func _draw_casino_floor(rect: Rect2, col_a: Color, col_b: Color) -> void:
	var cell := 52.0
	var row := 0
	var ry := rect.position.y
	while ry < rect.end.y:
		var col_flag := row % 2
		var cx := rect.position.x
		while cx < rect.end.x:
			var c := col_a if col_flag % 2 == 0 else col_b
			draw_rect(Rect2(cx, ry, minf(cell, rect.end.x - cx), minf(cell, rect.end.y - ry)), c, true)
			cx += cell
			col_flag += 1
		row += 1
		ry += cell

# ────────────────────────────────────────────────────────────
# Hàm vẽ môi trường cho từng map DỊ GIỚI
# ────────────────────────────────────────────────────────────
func _draw_map_environment(palette: Dictionary) -> void:
	match _active_map_id:

		# ══════════════════════════════════════════════════════
		# HẺM NEON — hẻm hẹp tối, đèn neon sặc sỡ, xe cộ nhếch nhác
		# ══════════════════════════════════════════════════════
		"hem_neon":
			# ── nền tối âm u ──
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.06, 0.05, 0.06), true)

			# ── mặt đường ướt, vũng nước phản sáng ──
			_draw_street_with_sidewalk(608, 138, Color(0.12, 0.10, 0.11), Color(0.52, 0.26, 0.58), Color(0.97, 0.70, 0.28))
			for _px in [300, 560, 820, 1140, 1480, 1780, 2060]:
				draw_rect(Rect2(float(_px), 632.0, 88.0, 14.0), Color(0.97, 0.70, 0.28, 0.13), true)
				draw_rect(Rect2(float(_px) + 8, 642.0, 68.0, 6.0), Color(0.96, 0.42, 0.78, 0.07), true)

			# ── tường / nhà hai bên hẻm — gạch đỏ nâu ──
			_draw_alley_wall(Rect2(0,    0, 380, 520), Color(0.23, 0.12, 0.10), Color(0.96, 0.44, 0.22))
			_draw_alley_wall(Rect2(620,  0, 480, 490), Color(0.21, 0.11, 0.13), Color(0.90, 0.26, 0.36))
			_draw_alley_wall(Rect2(1360, 0, 440, 505), Color(0.22, 0.12, 0.10), Color(0.94, 0.60, 0.22))
			_draw_alley_wall(Rect2(1960, 0, 440, 510), Color(0.20, 0.11, 0.12), Color(0.88, 0.30, 0.30))
			_draw_alley_wall(Rect2(0,    878, 380, 522), Color(0.24, 0.13, 0.10), Color(0.94, 0.42, 0.20))
			_draw_alley_wall(Rect2(578,  896, 500, 504), Color(0.21, 0.12, 0.13), Color(0.88, 0.28, 0.36))
			_draw_alley_wall(Rect2(1340, 878, 440, 522), Color(0.22, 0.12, 0.10), Color(0.92, 0.58, 0.22))
			_draw_alley_wall(Rect2(1920, 896, 480, 504), Color(0.21, 0.12, 0.12), Color(0.88, 0.32, 0.28))

			# ── cổng neon đầu hẻm ──
			_draw_neon_arch(740,  528, 220, "HEM 22",   Color(0.98, 0.48, 0.22))
			_draw_neon_arch(1200, 528, 240, "CANH BAO", Color(0.22, 0.88, 0.94))
			_draw_neon_arch(1740, 528, 220, "BOSS",     Color(0.98, 0.18, 0.28))

			# ── bảng hiệu ──
			_draw_neon_sign(Rect2(80,   376, 162, 46), "QUAN AN",  Color(0.98, 0.56, 0.22))
			_draw_neon_sign(Rect2(740,  358, 174, 46), "KAR4OKE",  Color(0.22, 0.88, 0.96))
			_draw_neon_sign(Rect2(1260, 378, 152, 46), "POOL BAR", Color(0.96, 0.22, 0.46))
			_draw_neon_sign(Rect2(1840, 378, 164, 46), "VIP ONLY", Color(0.90, 0.76, 0.22))

			# ── thùng phuy lửa — ánh cam đỏ ──
			for _bx in [460.0, 730.0, 1050.0, 1390.0, 1690.0, 1990.0]:
				draw_rect(Rect2(_bx, 696.0, 28.0, 36.0), Color(0.24, 0.20, 0.16), true)
				draw_rect(Rect2(_bx, 694.0, 28.0,  6.0), Color(0.38, 0.28, 0.20), true)
				draw_rect(Rect2(_bx + 4, 672.0, 20.0, 28.0), Color(0.98, 0.46, 0.12, 0.76), true)
				draw_rect(Rect2(_bx + 7, 660.0, 14.0, 18.0), Color(0.98, 0.84, 0.24, 0.68), true)
				draw_rect(Rect2(_bx + 10, 654.0, 8.0, 12.0), Color(1.0, 0.97, 0.74, 0.55), true)
				draw_rect(Rect2(_bx - 10, 638.0, 48.0, 76.0), Color(0.98, 0.52, 0.14, 0.09), true)

			# ── thùng rác góc tường ──
			for _rx in [170.0, 490.0, 940.0, 1420.0, 1760.0, 2090.0]:
				draw_rect(Rect2(_rx, 746.0, 32.0, 38.0), Color(0.28, 0.22, 0.18), true)
				draw_rect(Rect2(_rx - 2, 742.0, 36.0, 8.0), Color(0.38, 0.30, 0.22), true)
				draw_rect(Rect2(_rx - 10, 778.0, 52.0, 8.0), Color(0.20, 0.18, 0.16, 0.7), true)

			# ── xe máy hỏng dọc hẻm ──
			_draw_vehicle(Rect2(520,  646, 112, 52), Color(0.76, 0.24, 0.20))
			_draw_vehicle(Rect2(840,  650, 112, 52), Color(0.24, 0.42, 0.82))
			_draw_vehicle(Rect2(1330, 646, 112, 52), Color(0.56, 0.20, 0.20))
			_draw_vehicle(Rect2(1660, 650, 112, 52), Color(0.20, 0.50, 0.44))

			# ── dây đèn lồng đỏ + cam treo dọc hẻm ──
			_draw_lantern_string(0.0, world_size.x, 548.0, Color(0.98, 0.20, 0.18))
			_draw_lantern_string(0.0, world_size.x, 868.0, Color(0.96, 0.56, 0.16))

			# ── hàng rào kẽm gai kẽ hở ──
			_draw_electric_fence(380.0,  620.0,  530.0, Color(0.62, 0.58, 0.54))
			_draw_electric_fence(1100.0, 1360.0, 530.0, Color(0.62, 0.58, 0.54))
			_draw_electric_fence(378.0,  578.0,  900.0, Color(0.62, 0.58, 0.54))
			_draw_electric_fence(1078.0, 1340.0, 900.0, Color(0.62, 0.58, 0.54))

			# ── đèn đường vàng cam ──
			for _lx in [280, 680, 1060, 1440, 1820, 2180]:
				_draw_lamp(Vector2(float(_lx), 600.0), Color(0.98, 0.72, 0.30))

			# ── bóng người đứng rình rập ──
			_draw_npc_silhouette(Vector2(600,  588), Color(0.96, 0.72, 0.58))
			_draw_npc_silhouette(Vector2(820,  596), Color(0.62, 0.88, 0.98))
			_draw_npc_silhouette(Vector2(1240, 588), Color(0.96, 0.78, 0.64))
			_draw_npc_silhouette(Vector2(1680, 594), Color(0.90, 0.58, 0.90))
			_draw_npc_silhouette(Vector2(1940, 590), Color(0.94, 0.68, 0.56))

			# ── spotlight vàng / xanh / đỏ ──
			_draw_spotlight(Vector2(400,  530), Color(0.98, 0.62, 0.26))
			_draw_spotlight(Vector2(1160, 530), Color(0.22, 0.88, 0.96))
			_draw_spotlight(Vector2(1880, 530), Color(0.98, 0.20, 0.30))

		# ══════════════════════════════════════════════════════
		# KHO HÀNG — kho bãi container công nghiệp, tối và rộng
		# ══════════════════════════════════════════════════════
		"kho_hang":
			# nền nhà kho + đường nội bộ
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.11, 0.12, 0.15), true)
			_draw_street_with_sidewalk(610, 115, Color(0.17, 0.18, 0.2), Color(0.7, 0.68, 0.54), Color(0.82, 0.76, 0.58))
			# tòa nhà điều hành hai đầu
			_draw_building(Rect2(0, 0, 440, 340), Color(0.22, 0.23, 0.28), Color(0.3, 0.32, 0.38))
			_draw_building(Rect2(1960, 0, 440, 340), Color(0.2, 0.22, 0.27), Color(0.28, 0.3, 0.36))
			# hàng container trên (phía bắc)
			_draw_container_block(Rect2(460, 100, 280, 180), Color(0.5, 0.32, 0.26))
			_draw_container_block(Rect2(760, 100, 280, 180), Color(0.26, 0.44, 0.54))
			_draw_container_block(Rect2(1080, 100, 280, 180), Color(0.36, 0.46, 0.28))
			_draw_container_block(Rect2(1400, 100, 280, 180), Color(0.52, 0.42, 0.26))
			_draw_container_block(Rect2(1680, 100, 260, 180), Color(0.3, 0.38, 0.52))
			# hàng container dưới (phía nam)
			_draw_container_block(Rect2(460, 940, 300, 200), Color(0.44, 0.3, 0.24))
			_draw_container_block(Rect2(800, 940, 300, 200), Color(0.24, 0.4, 0.52))
			_draw_container_block(Rect2(1140, 940, 280, 200), Color(0.34, 0.44, 0.26))
			_draw_container_block(Rect2(1460, 940, 280, 200), Color(0.5, 0.4, 0.24))
			_draw_container_block(Rect2(1760, 940, 260, 200), Color(0.28, 0.36, 0.5))
			# cần cẩu 2 cái
			_draw_crane_arm(Vector2(780, 300), Color(0.58, 0.64, 0.74))
			_draw_crane_arm(Vector2(1540, 300), Color(0.54, 0.6, 0.7))
			# xe nâng, xe tải
			_draw_vehicle(Rect2(540, 650, 120, 52), Color(0.78, 0.58, 0.32))
			_draw_vehicle(Rect2(860, 650, 130, 52), Color(0.5, 0.62, 0.82))
			_draw_vehicle(Rect2(1380, 650, 120, 52), Color(0.72, 0.34, 0.26))
			_draw_vehicle(Rect2(1700, 650, 130, 52), Color(0.32, 0.52, 0.72))
			# hàng rào điện bảo vệ kho
			_draw_electric_fence(0, world_size.x, 370, Color(0.56, 0.74, 0.92))
			_draw_electric_fence(0, world_size.x, 900, Color(0.56, 0.74, 0.92))
			# đèn kho sáng trắng
			for lx in [300, 680, 1060, 1440, 1820, 2180]:
				_draw_lamp(Vector2(lx, 600), Color(0.88, 0.9, 0.94))
			# bóng người
			_draw_npc_silhouette(Vector2(700, 590), Color(0.88, 0.82, 0.7))
			_draw_npc_silhouette(Vector2(1100, 585), Color(0.7, 0.82, 0.92))
			_draw_npc_silhouette(Vector2(1500, 590), Color(0.84, 0.78, 0.66))

		# ══════════════════════════════════════════════════════
		# DOJO NGẦM — sàn tập đối xứng, đèn đỏ, kiếm trên tường
		# ══════════════════════════════════════════════════════
		"dojo_ngam":
			# nền đá đỏ sẫm
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.12, 0.08, 0.08), true)
			# sàn gỗ trung tâm
			draw_rect(Rect2(0, 540, world_size.x, 320), Color(0.21, 0.14, 0.12), true)
			# vân gỗ
			for lx in range(0, int(world_size.x), 80):
				draw_line(Vector2(lx, 540), Vector2(lx, 860), Color(0.17, 0.11, 0.09, 0.4), 1.0)
			# tòa nhà dojo 2 bên
			_draw_building(Rect2(0, 0, 500, 420), Color(0.28, 0.17, 0.16), Color(0.42, 0.22, 0.2))
			_draw_building(Rect2(500, 0, 500, 380), Color(0.26, 0.16, 0.15), Color(0.4, 0.21, 0.19))
			_draw_building(Rect2(1400, 0, 500, 420), Color(0.28, 0.17, 0.16), Color(0.42, 0.22, 0.2))
			_draw_building(Rect2(1900, 0, 500, 380), Color(0.26, 0.16, 0.15), Color(0.4, 0.21, 0.19))
			_draw_building(Rect2(0, 860, 500, 540), Color(0.26, 0.16, 0.15), Color(0.38, 0.2, 0.18))
			_draw_building(Rect2(1900, 860, 500, 540), Color(0.26, 0.16, 0.15), Color(0.38, 0.2, 0.18))
			# cột trụ dọc hành lang
			for cx in [480, 820, 1160, 1500, 1840]:
				_draw_shrine_column(cx, 480, 420, Color(0.38, 0.22, 0.2))
			# biểu ngữ dojo
			_draw_dojo_banner(Rect2(200, 200, 32, 140), Color(0.82, 0.28, 0.26))
			_draw_dojo_banner(Rect2(440, 200, 32, 140), Color(0.82, 0.28, 0.26))
			_draw_dojo_banner(Rect2(1500, 200, 32, 140), Color(0.82, 0.28, 0.26))
			_draw_dojo_banner(Rect2(1740, 200, 32, 140), Color(0.82, 0.28, 0.26))
			_draw_dojo_banner(Rect2(2100, 200, 32, 140), Color(0.82, 0.28, 0.26))
			# đèn treo đỏ dọc sàn
			for lx in [300, 660, 1020, 1380, 1740, 2100]:
				_draw_lamp(Vector2(lx, 530), Color(0.96, 0.56, 0.44))
				_draw_lamp(Vector2(lx, 860), Color(0.96, 0.44, 0.36))
			# cổng dojo trung tâm
			_draw_neon_arch(1200, 460, 260, "DOJO", Color(0.86, 0.28, 0.28))
			# hàng rào kiếm
			_draw_electric_fence(500, 1400, 480, Color(0.72, 0.52, 0.42))
			_draw_electric_fence(500, 1400, 860, Color(0.72, 0.52, 0.42))
			# spotlight
			_draw_spotlight(Vector2(680, 480), Color(0.96, 0.62, 0.48))
			_draw_spotlight(Vector2(1200, 480), Color(0.82, 0.28, 0.28))
			_draw_spotlight(Vector2(1720, 480), Color(0.96, 0.62, 0.48))
			# bóng người
			_draw_npc_silhouette(Vector2(700, 590), Color(0.95, 0.74, 0.62))
			_draw_npc_silhouette(Vector2(1200, 595), Color(0.74, 0.66, 0.96))
			_draw_npc_silhouette(Vector2(1700, 590), Color(0.94, 0.74, 0.62))

		# ══════════════════════════════════════════════════════
		# SÒNG BÀI — sảnh lộng lẫy, đèn chớp, bàn cược
		# ══════════════════════════════════════════════════════
		"song_bai":
			# nền casino ô cờ
			_draw_casino_floor(
				Rect2(0, 0, world_size.x, world_size.y),
				Color(0.12, 0.1, 0.17),
				Color(0.15, 0.12, 0.21)
			)
			# sảnh chính trung tâm
			draw_rect(Rect2(0, 500, world_size.x, 320), Color(0.1, 0.08, 0.14), true)
			# cột casino dọc sảnh
			for cx in [380, 700, 1020, 1340, 1660, 1980]:
				_draw_shrine_column(cx, 440, 380, Color(0.56, 0.38, 0.18))
				draw_rect(Rect2(cx - 20, 496, 40, 8), Color(0.72, 0.52, 0.24), true)
			# tòa nhà casino 2 bên
			_draw_building(Rect2(0, 0, 500, 440), Color(0.2, 0.13, 0.26), Color(0.46, 0.24, 0.32))
			_draw_building(Rect2(500, 0, 500, 380), Color(0.18, 0.11, 0.24), Color(0.44, 0.22, 0.3))
			_draw_building(Rect2(1400, 0, 520, 440), Color(0.2, 0.13, 0.26), Color(0.46, 0.24, 0.32))
			_draw_building(Rect2(1920, 0, 480, 380), Color(0.18, 0.11, 0.24), Color(0.44, 0.22, 0.3))
			_draw_building(Rect2(0, 840, 500, 560), Color(0.18, 0.11, 0.26), Color(0.42, 0.22, 0.3))
			_draw_building(Rect2(1920, 840, 480, 560), Color(0.18, 0.11, 0.26), Color(0.42, 0.22, 0.3))
			# chip casino trang trí
			_draw_casino_chip(Vector2(640, 220), 52.0, Color(0.9, 0.24, 0.38), Color(0.95, 0.83, 0.44))
			_draw_casino_chip(Vector2(960, 240), 40.0, Color(0.32, 0.48, 0.86), Color(0.92, 0.82, 0.44))
			_draw_casino_chip(Vector2(1440, 220), 48.0, Color(0.2, 0.6, 0.38), Color(0.95, 0.83, 0.44))
			_draw_casino_chip(Vector2(1760, 240), 56.0, Color(0.7, 0.22, 0.72), Color(0.94, 0.82, 0.44))
			# bảng hiệu neon sáng
			_draw_neon_sign(Rect2(200, 360, 180, 46), "CASINO", Color(0.98, 0.72, 0.28))
			_draw_neon_sign(Rect2(600, 360, 200, 46), "JACKPOT", Color(0.92, 0.3, 0.44))
			_draw_neon_sign(Rect2(1100, 360, 200, 46), "VIP ROOM", Color(0.56, 0.4, 0.96))
			_draw_neon_sign(Rect2(1680, 360, 200, 46), "BLACK 21", Color(0.36, 0.76, 0.96))
			# đèn lồng vàng
			_draw_lantern_string(0, world_size.x, 500, Color(0.96, 0.72, 0.22))
			_draw_lantern_string(0, world_size.x, 820, Color(0.82, 0.26, 0.38))
			# xe VIP
			_draw_vehicle(Rect2(740, 660, 116, 50), Color(0.8, 0.28, 0.28))
			_draw_vehicle(Rect2(1080, 660, 116, 50), Color(0.22, 0.38, 0.82))
			_draw_vehicle(Rect2(1520, 660, 116, 50), Color(0.62, 0.14, 0.62))
			# spotlight casino
			for sx in [440, 840, 1200, 1560, 1960]:
				_draw_spotlight(Vector2(sx, 440), Color(0.96, 0.78, 0.32))
			# bóng người
			_draw_npc_silhouette(Vector2(700, 590), Color(0.93, 0.9, 0.72))
			_draw_npc_silhouette(Vector2(1200, 590), Color(0.88, 0.76, 0.96))
			_draw_npc_silhouette(Vector2(1700, 590), Color(0.92, 0.88, 0.72))

		# ══════════════════════════════════════════════════════
		# BẾN CẢNG ĐEN — cảng tối, sóng biển, tàu hàng, cần cẩu
		# ══════════════════════════════════════════════════════
		"ben_cang_den":
			# vùng nước phía bắc
			_draw_water_strip(Rect2(0, 0, world_size.x, 280), Color(0.07, 0.14, 0.22), Color(0.18, 0.34, 0.5))
			# tàu hàng cập bến
			_draw_cargo_ship(Rect2(120, 180, 380, 90), Color(0.26, 0.32, 0.4))
			_draw_cargo_ship(Rect2(700, 160, 440, 100), Color(0.22, 0.28, 0.36))
			_draw_cargo_ship(Rect2(1300, 170, 400, 90), Color(0.28, 0.34, 0.42))
			_draw_cargo_ship(Rect2(1840, 175, 360, 88), Color(0.24, 0.3, 0.38))
			# bến tàu / cầu cảng
			draw_rect(Rect2(0, 260, world_size.x, 40), Color(0.22, 0.26, 0.32), true)
			for px in range(0, int(world_size.x), 120):
				draw_rect(Rect2(px, 262, 8, 36), Color(0.15, 0.18, 0.24), true)
			# đường bến cảng
			_draw_street_with_sidewalk(600, 110, Color(0.14, 0.17, 0.22), Color(0.54, 0.74, 0.9), Color(0.66, 0.88, 1.0))
			# nhà kho dọc bến
			_draw_building(Rect2(0, 300, 440, 240), Color(0.16, 0.2, 0.28), Color(0.22, 0.28, 0.38))
			_draw_building(Rect2(460, 300, 420, 240), Color(0.15, 0.19, 0.27), Color(0.2, 0.26, 0.36))
			_draw_building(Rect2(1460, 300, 420, 240), Color(0.16, 0.2, 0.28), Color(0.22, 0.28, 0.38))
			_draw_building(Rect2(1900, 300, 500, 240), Color(0.15, 0.19, 0.27), Color(0.2, 0.26, 0.36))
			# container khu bốc dỡ
			_draw_container_block(Rect2(900, 340, 280, 190), Color(0.28, 0.4, 0.54))
			_draw_container_block(Rect2(1200, 340, 240, 190), Color(0.44, 0.3, 0.24))
			# container phía nam
			_draw_container_block(Rect2(460, 900, 320, 220), Color(0.26, 0.38, 0.52))
			_draw_container_block(Rect2(820, 900, 280, 220), Color(0.46, 0.3, 0.22))
			_draw_container_block(Rect2(1160, 900, 280, 220), Color(0.3, 0.42, 0.32))
			_draw_container_block(Rect2(1480, 900, 280, 220), Color(0.52, 0.36, 0.22))
			# cần cẩu cảng lớn
			_draw_crane_arm(Vector2(580, 280), Color(0.6, 0.68, 0.78))
			_draw_crane_arm(Vector2(1100, 280), Color(0.58, 0.66, 0.76))
			_draw_crane_arm(Vector2(1660, 280), Color(0.6, 0.68, 0.78))
			# hàng rào an ninh
			_draw_electric_fence(0, world_size.x, 870, Color(0.5, 0.72, 0.9))
			# xe bến
			_draw_vehicle(Rect2(580, 640, 130, 54), Color(0.7, 0.58, 0.32))
			_draw_vehicle(Rect2(1050, 640, 140, 54), Color(0.44, 0.62, 0.82))
			_draw_vehicle(Rect2(1700, 640, 130, 54), Color(0.66, 0.34, 0.26))
			# đèn cảng
			for lx in [200, 580, 960, 1340, 1720, 2100]:
				_draw_lamp(Vector2(lx, 590), Color(0.68, 0.9, 1.0))
			# bóng người
			_draw_npc_silhouette(Vector2(700, 580), Color(0.82, 0.86, 0.94))
			_draw_npc_silhouette(Vector2(1200, 585), Color(0.72, 0.84, 0.92))
			_draw_npc_silhouette(Vector2(1600, 580), Color(0.84, 0.78, 0.68))

		# ══════════════════════════════════════════════════════
		# PHỐ BẢO KÊ — đường phố chật hẹp, barricade, nhà dày đặc
		# ══════════════════════════════════════════════════════
		"pho_bao_ke":
			_draw_street_with_sidewalk(615, 120, Color(0.17, 0.12, 0.12), Color(0.86, 0.56, 0.48), Color(0.94, 0.56, 0.46))
			# nhà phố dày đặc dọc 2 bên
			_draw_building(Rect2(0, 0, 480, 480), Color(0.3, 0.18, 0.18), Color(0.44, 0.22, 0.22))
			_draw_building(Rect2(480, 0, 400, 420), Color(0.28, 0.16, 0.16), Color(0.42, 0.2, 0.2))
			_draw_building(Rect2(1300, 0, 420, 440), Color(0.3, 0.18, 0.18), Color(0.44, 0.22, 0.22))
			_draw_building(Rect2(1720, 0, 340, 400), Color(0.28, 0.16, 0.16), Color(0.42, 0.2, 0.2))
			_draw_building(Rect2(2060, 0, 340, 420), Color(0.3, 0.18, 0.18), Color(0.44, 0.22, 0.22))
			# phía nam
			_draw_building(Rect2(0, 920, 480, 480), Color(0.28, 0.16, 0.16), Color(0.42, 0.2, 0.2))
			_draw_building(Rect2(480, 900, 420, 500), Color(0.26, 0.15, 0.15), Color(0.4, 0.19, 0.19))
			_draw_building(Rect2(1280, 920, 440, 480), Color(0.28, 0.16, 0.16), Color(0.42, 0.2, 0.2))
			_draw_building(Rect2(1880, 900, 520, 500), Color(0.26, 0.15, 0.15), Color(0.4, 0.19, 0.19))
			# barricade chặn đường nhiều chỗ
			_draw_barricade(Rect2(870, 710, 240, 40), Color(0.8, 0.38, 0.32))
			_draw_barricade(Rect2(1180, 635, 200, 36), Color(0.76, 0.34, 0.28))
			_draw_barricade(Rect2(1620, 710, 220, 40), Color(0.78, 0.36, 0.3))
			# bảng hiệu bảo kê
			_draw_neon_sign(Rect2(130, 360, 200, 46), "BAO KE PHO", Color(0.96, 0.5, 0.42))
			_draw_neon_sign(Rect2(700, 360, 200, 46), "TRANH CHAP", Color(0.98, 0.74, 0.34))
			_draw_neon_sign(Rect2(1380, 360, 200, 46), "DIET TIET", Color(0.96, 0.38, 0.38))
			_draw_neon_sign(Rect2(1800, 360, 200, 46), "BOSS ZONE", Color(0.78, 0.46, 0.98))
			# graffiti ngõ hẻm
			_draw_alley_wall(Rect2(960, 480, 320, 60), Color(0.24, 0.14, 0.14), Color(0.86, 0.44, 0.38))
			# xe chắn đường
			_draw_vehicle(Rect2(750, 655, 110, 46), Color(0.74, 0.28, 0.24))
			_draw_vehicle(Rect2(1430, 655, 110, 46), Color(0.28, 0.46, 0.78))
			_draw_vehicle(Rect2(1900, 655, 110, 46), Color(0.52, 0.24, 0.72))
			# đèn đường đỏ
			for lx in [240, 620, 1000, 1380, 1760, 2140]:
				_draw_lamp(Vector2(lx, 610), Color(0.96, 0.44, 0.36))
			# bóng người
			_draw_npc_silhouette(Vector2(720, 590), Color(0.9, 0.75, 0.65))
			_draw_npc_silhouette(Vector2(1100, 590), Color(0.78, 0.84, 0.93))
			_draw_npc_silhouette(Vector2(1600, 590), Color(0.92, 0.76, 0.66))

		# ══════════════════════════════════════════════════════
		# CHỢ ĐÊM MAFIA — mê cung quầy hàng, đèn lồng, hàng cấm
		# ══════════════════════════════════════════════════════
		"cho_dem_mafia":
			# nền chợ đêm tối
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.1, 0.08, 0.14), true)
			# đường đi chính giữa chợ
			draw_rect(Rect2(0, 570, world_size.x, 180), Color(0.13, 0.1, 0.18), true)
			# hàng quầy chợ phía bắc (nhiều hàng)
			_draw_market_row(0, 80, 6, Color(0.22, 0.16, 0.28), Color(0.66, 0.38, 0.88))
			_draw_market_row(200, 200, 5, Color(0.2, 0.14, 0.26), Color(0.82, 0.44, 0.56))
			_draw_market_row(100, 310, 5, Color(0.24, 0.16, 0.28), Color(0.56, 0.36, 0.86))
			_draw_market_row(0, 420, 6, Color(0.2, 0.15, 0.26), Color(0.72, 0.48, 0.94))
			# hàng quầy chợ phía nam
			_draw_market_row(0, 760, 6, Color(0.22, 0.16, 0.28), Color(0.76, 0.42, 0.88))
			_draw_market_row(200, 880, 5, Color(0.2, 0.14, 0.26), Color(0.64, 0.36, 0.82))
			_draw_market_row(100, 1000, 5, Color(0.24, 0.16, 0.3), Color(0.82, 0.52, 0.52))
			_draw_market_row(300, 1100, 4, Color(0.2, 0.14, 0.26), Color(0.72, 0.48, 0.96))
			# nhà tổ chức sau cùng
			_draw_building(Rect2(1660, 80, 740, 420), Color(0.2, 0.15, 0.28), Color(0.34, 0.2, 0.44))
			# bảng hiệu chợ đêm
			_draw_neon_arch(700, 540, 260, "CHO DEM", Color(0.82, 0.52, 0.98))
			_draw_neon_arch(1200, 540, 240, "BLACK MKT", Color(0.96, 0.66, 0.28))
			_draw_neon_sign(Rect2(1680, 300, 200, 48), "MAFIA HQ", Color(0.82, 0.56, 0.96))
			_draw_neon_sign(Rect2(1900, 300, 200, 48), "BOSS ROOM", Color(0.96, 0.46, 0.38))
			# đèn lồng chợ dày đặc
			_draw_lantern_string(0, 1600, 560, Color(0.96, 0.3, 0.3))
			_draw_lantern_string(0, 1600, 750, Color(0.96, 0.56, 0.22))
			_draw_lantern_string(0, world_size.x, 480, Color(0.82, 0.26, 0.96))
			# xe buôn
			_draw_vehicle(Rect2(680, 612, 110, 46), Color(0.68, 0.3, 0.72))
			_draw_vehicle(Rect2(1260, 612, 110, 46), Color(0.3, 0.56, 0.82))
			_draw_vehicle(Rect2(1520, 612, 110, 46), Color(0.76, 0.38, 0.28))
			# spotlight chợ
			_draw_spotlight(Vector2(460, 560), Color(0.82, 0.52, 0.98))
			_draw_spotlight(Vector2(1200, 560), Color(0.98, 0.68, 0.26))
			_draw_spotlight(Vector2(1800, 560), Color(0.96, 0.36, 0.36))
			# bóng người
			_draw_npc_silhouette(Vector2(700, 590), Color(0.93, 0.82, 0.72))
			_draw_npc_silhouette(Vector2(1160, 590), Color(0.78, 0.66, 0.96))
			_draw_npc_silhouette(Vector2(1600, 590), Color(0.92, 0.82, 0.72))

		# ══════════════════════════════════════════════════════
		# THÁNH ĐỊA YAKUZA — đền thờ, vườn đá, cổng torii, trang nghiêm
		# ══════════════════════════════════════════════════════
		"thanh_dia_yakuza":
			# nền đá đen
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.08, 0.07, 0.1), true)
			# vân đá sàn điện thờ
			for vy in range(0, int(world_size.y), 100):
				draw_line(Vector2(0, vy), Vector2(world_size.x, vy), Color(0.11, 0.09, 0.14, 0.3), 1.0)
			for vx in range(0, int(world_size.x), 100):
				draw_line(Vector2(vx, 0), Vector2(vx, world_size.y), Color(0.11, 0.09, 0.14, 0.3), 1.0)
			# sàn trung tâm (đường đi nghi lễ)
			draw_rect(Rect2(0, 560, world_size.x, 200), Color(0.12, 0.1, 0.15), true)
			# tòa điện chính 2 bên
			_draw_building(Rect2(0, 0, 420, 480), Color(0.22, 0.18, 0.22), Color(0.5, 0.28, 0.24))
			_draw_building(Rect2(420, 0, 400, 420), Color(0.2, 0.16, 0.2), Color(0.48, 0.26, 0.22))
			_draw_building(Rect2(1380, 0, 420, 480), Color(0.22, 0.18, 0.22), Color(0.5, 0.28, 0.24))
			_draw_building(Rect2(1800, 0, 300, 420), Color(0.2, 0.16, 0.2), Color(0.48, 0.26, 0.22))
			_draw_building(Rect2(2100, 0, 300, 460), Color(0.22, 0.18, 0.22), Color(0.5, 0.28, 0.24))
			_draw_building(Rect2(0, 860, 420, 540), Color(0.2, 0.16, 0.2), Color(0.46, 0.25, 0.22))
			_draw_building(Rect2(420, 900, 400, 500), Color(0.18, 0.15, 0.18), Color(0.44, 0.24, 0.2))
			_draw_building(Rect2(1380, 860, 420, 540), Color(0.2, 0.16, 0.2), Color(0.46, 0.25, 0.22))
			_draw_building(Rect2(1800, 900, 600, 500), Color(0.18, 0.15, 0.18), Color(0.44, 0.24, 0.2))
			# cổng torii nhiều lớp
			_draw_torii_gate(Rect2(760, 440, 280, 220), Color(0.78, 0.2, 0.2), Color(0.22, 0.14, 0.12))
			_draw_torii_gate(Rect2(1000, 420, 300, 240), Color(0.72, 0.18, 0.18), Color(0.2, 0.12, 0.1))
			_draw_torii_gate(Rect2(1360, 440, 280, 220), Color(0.78, 0.2, 0.2), Color(0.22, 0.14, 0.12))
			# cổng torii nhỏ phía dưới
			_draw_torii_gate(Rect2(820, 740, 240, 180), Color(0.74, 0.18, 0.18), Color(0.2, 0.12, 0.1))
			_draw_torii_gate(Rect2(1340, 740, 240, 180), Color(0.74, 0.18, 0.18), Color(0.2, 0.12, 0.1))
			# vườn đá thiền
			_draw_stone_garden(Rect2(820, 300, 260, 140), Color(0.18, 0.16, 0.2), Color(0.68, 0.64, 0.56))
			_draw_stone_garden(Rect2(1320, 300, 240, 130), Color(0.18, 0.16, 0.2), Color(0.66, 0.62, 0.54))
			_draw_stone_garden(Rect2(820, 860, 240, 130), Color(0.18, 0.16, 0.2), Color(0.66, 0.62, 0.54))
			_draw_stone_garden(Rect2(1340, 860, 240, 130), Color(0.18, 0.16, 0.2), Color(0.66, 0.62, 0.54))
			# cột trụ điện thờ
			for cx in [420, 760, 1100, 1380, 1720, 2060]:
				_draw_shrine_column(cx, 480, 280, Color(0.44, 0.28, 0.22))
			# biểu ngữ đền
			_draw_dojo_banner(Rect2(200, 180, 36, 160), Color(0.78, 0.2, 0.2))
			_draw_dojo_banner(Rect2(480, 180, 36, 160), Color(0.78, 0.2, 0.2))
			_draw_dojo_banner(Rect2(1700, 180, 36, 160), Color(0.78, 0.2, 0.2))
			_draw_dojo_banner(Rect2(1980, 180, 36, 160), Color(0.78, 0.2, 0.2))
			_draw_dojo_banner(Rect2(2260, 180, 36, 160), Color(0.78, 0.2, 0.2))
			# đèn thần đạo vàng cam
			for lx in [200, 580, 960, 1200, 1540, 1880, 2200]:
				_draw_lamp(Vector2(lx, 556), Color(0.98, 0.76, 0.44))
				_draw_lamp(Vector2(lx, 760), Color(0.96, 0.72, 0.4))
			# đèn lồng đỏ nghi lễ
			_draw_lantern_string(0, world_size.x, 540, Color(0.88, 0.2, 0.2))
			_draw_lantern_string(0, world_size.x, 760, Color(0.86, 0.18, 0.18))
			# spotlight thiêng liêng
			for sx in [420, 840, 1200, 1560, 1960]:
				_draw_spotlight(Vector2(sx, 480), Color(0.96, 0.72, 0.38))
			# bóng người canh gác
			_draw_npc_silhouette(Vector2(680, 590), Color(0.92, 0.86, 0.78))
			_draw_npc_silhouette(Vector2(1200, 590), Color(0.76, 0.66, 0.96))
			_draw_npc_silhouette(Vector2(1720, 590), Color(0.92, 0.86, 0.78))
		_:
			_draw_street_with_sidewalk(620, 120, Color(0.14, 0.11, 0.18), Color(0.66, 0.36, 0.82), Color(0.95, 0.42, 0.98))
			_draw_building(Rect2(120, 120, 360, 210), Color(0.24, 0.15, 0.31), Color(0.4, 0.22, 0.47))
			_draw_building(Rect2(1780, 130, 430, 230), Color(0.23, 0.14, 0.29), Color(0.37, 0.2, 0.45))


func _draw_road(rect: Rect2, road_color: Color, lane_color: Color) -> void:
	# Lòng đường chính (màu nhựa đường hơi ánh)
	draw_rect(rect, road_color, true)
	# Gradient lan mờ từ lề vỉa hè ra giữa đường
	draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, 8), road_color.darkened(0.2), true)
	draw_rect(Rect2(rect.position.x, rect.end.y - 8, rect.size.x, 8), road_color.darkened(0.2), true)
	
	# Hạt nhiễu giả lập nhựa đường (Texture dots mặt đường)
	for i in range(120):
		var dx: float = rect.position.x + randf() * rect.size.x
		var dy: float = rect.position.y + randf() * rect.size.y
		draw_rect(Rect2(dx, dy, randf() * 3, randf() * 2), Color(0.1, 0.1, 0.1, 0.3), true)
		
	# Vệt bánh xe trượt xước (Tire tracks mờ)
	var track_y1: float = rect.position.y + rect.size.y * 0.25
	var track_y2: float = rect.position.y + rect.size.y * 0.75
	draw_line(Vector2(rect.position.x, track_y1), Vector2(rect.end.x, track_y1), Color(0.05, 0.05, 0.05, 0.35), 8.0)
	draw_line(Vector2(rect.position.x, track_y2), Vector2(rect.end.x, track_y2), Color(0.05, 0.05, 0.05, 0.35), 8.0)

	# Vệt phản chiếu ánh neon ẩm ướt trên mặt đường (Wet puddles glow)
	for i in range(15):
		var px: float = rect.position.x + randf() * rect.size.x
		var py: float = rect.position.y + randf() * rect.size.y
		var pradius: float = randf_range(15.0, 45.0)
		draw_circle(Vector2(px, py), pradius, Color(lane_color.r, lane_color.g, lane_color.b, 0.06))
		
	# Vạch kẻ đứt giữa đường
	var center_y: float = rect.position.y + rect.size.y * 0.5 - 3
	for x in range(int(rect.position.x) + 16, int(rect.end.x) - 24, 80):
		# Vẽ vạch sáng
		draw_rect(Rect2(x, center_y, 45, 6), lane_color, true)
		# Halo phát quang cho vạch
		draw_rect(Rect2(x - 2, center_y - 2, 49, 10), Color(lane_color.r, lane_color.g, lane_color.b, 0.2), true)


func _draw_building(rect: Rect2, body_color: Color, roof_color: Color) -> void:
	# Bóng đổ
	draw_rect(Rect2(rect.position + Vector2(5, 5), rect.size), Color(0, 0, 0, 0.42), true)
	# Thân tòa nhà
	draw_rect(rect, body_color, true)
	# Gradient tối phần trên
	draw_rect(Rect2(rect.position, Vector2(rect.size.x, rect.size.y * 0.28)), body_color.darkened(0.18), true)
	# Đường chân tường
	draw_rect(Rect2(rect.position.x, rect.end.y - 6, rect.size.x, 6), body_color.darkened(0.3), true)
	# Mái nhà
	draw_rect(Rect2(rect.position.x - 5, rect.position.y - 14, rect.size.x + 10, 18), roof_color, true)
	draw_line(Vector2(rect.position.x - 5, rect.position.y - 14),
			Vector2(rect.end.x + 5, rect.position.y - 14), roof_color.lightened(0.35), 2.0)
	draw_line(Vector2(rect.position.x - 5, rect.position.y + 4),
			Vector2(rect.end.x + 5, rect.position.y + 4), body_color.darkened(0.25), 1.5)
	# Cửa sổ sáng hơn với viền
	var rows: int = max(2, int(rect.size.y / 62.0))
	var cols: int = max(3, int(rect.size.x / 70.0))
	for row in rows:
		for col in cols:
			var wx: float = rect.position.x + 14.0 + float(col) * ((rect.size.x - 30.0) / float(cols))
			var wy: float = rect.position.y + 20.0 + float(row) * ((rect.size.y - 36.0) / float(rows))
			# Hào quang cửa sổ
			draw_rect(Rect2(wx - 3, wy - 3, 20, 18), Color(1.0, 0.9, 0.62, 0.14), true)
			# Kính cửa sổ
			draw_rect(Rect2(wx, wy, 14, 12), Color(0.92, 0.9, 0.68, 0.88), true)
			# Viền khung cửa
			draw_rect(Rect2(wx, wy, 14, 12), body_color.lightened(0.28), false, 1.0)
	# Viền ngoài tòa nhà
	draw_rect(rect, body_color.lightened(0.18), false, 1.0)


func _draw_vehicle(rect: Rect2, body_color: Color) -> void:
	# Bóng đổ xe dưới mặt đường
	draw_rect(Rect2(rect.position.x - 5, rect.end.y - 4, rect.size.x + 10, 12), Color(0, 0, 0, 0.45), true)
	
	# Phần thân dưới (Gầm xe)
	draw_rect(rect, body_color.darkened(0.15), true)
	# Phần thiết kế nhô ra ở giữa
	draw_rect(Rect2(rect.position.x, rect.position.y + rect.size.y * 0.4, rect.size.x, rect.size.y * 0.4), body_color, true)
	
	# Mui xe (vuốt tròn giả lập)
	var roof_rect := Rect2(rect.position.x + rect.size.x * 0.15, rect.position.y - rect.size.y * 0.25, rect.size.x * 0.55, rect.size.y * 0.35)
	draw_rect(roof_rect, body_color.darkened(0.2), true)
	
	# Kính xe tối đen, có xước/sáng mờ
	var glass_rect := Rect2(roof_rect.position.x + 4, roof_rect.position.y + 4, roof_rect.size.x - 8, roof_rect.size.y - 4)
	draw_rect(glass_rect, Color(0.1, 0.1, 0.1), true)
	draw_line(Vector2(glass_rect.position.x + 2, glass_rect.end.y - 2), Vector2(glass_rect.end.x - 2, glass_rect.position.y + 2), Color(1, 1, 1, 0.3), 1.5)
	
	# Dải đèn xe phía sau hoặc trước
	var bright := body_color.lightened(0.6)
	draw_rect(Rect2(rect.position.x + 2, rect.position.y + 4, 6, 8), bright, true)
	draw_rect(Rect2(rect.end.x - 8, rect.position.y + 4, 6, 8), bright, true)
	# Hào quang đèn xe
	draw_rect(Rect2(rect.position.x - 6, rect.position.y, 22, 16), Color(bright.r, bright.g, bright.b, 0.2), true)
	draw_rect(Rect2(rect.end.x - 16, rect.position.y, 22, 16), Color(bright.r, bright.g, bright.b, 0.2), true)
	
	# Vết bẩn/Gỉ sét thân xe
	draw_rect(Rect2(rect.position.x + 10, rect.position.y + rect.size.y * 0.6, rect.size.x * 0.4, 6), Color(0.2, 0.18, 0.15, 0.6), true)
	
	# Bánh xe xẹp/chi tiết lốp
	var r_wheel := 10.0
	# Bánh trước
	draw_circle(Vector2(rect.position.x + 22.0, rect.end.y), r_wheel, Color(0.08, 0.08, 0.09))
	draw_circle(Vector2(rect.position.x + 22.0, rect.end.y), r_wheel - 4, Color(0.25, 0.25, 0.28))
	# Bánh sau
	draw_circle(Vector2(rect.end.x - 22.0, rect.end.y), r_wheel, Color(0.08, 0.08, 0.09))
	draw_circle(Vector2(rect.end.x - 22.0, rect.end.y), r_wheel - 4, Color(0.25, 0.25, 0.28))


func _draw_market_stall(rect: Rect2, body_color: Color, canopy_color: Color) -> void:
	draw_rect(rect, body_color, true)
	draw_rect(Rect2(rect.position.x, rect.position.y - 14.0, rect.size.x, 16.0), canopy_color, true)
	for i in range(0, int(rect.size.x), 28):
		draw_rect(Rect2(rect.position.x + i, rect.position.y - 14.0, 12, 16), canopy_color.lightened(0.2), true)


func _draw_lamp(position: Vector2, light_color: Color) -> void:
	draw_rect(Rect2(position.x - 2.0, position.y - 42.0, 4, 42), Color(0.25, 0.25, 0.28), true)
	draw_circle(position + Vector2(0, -46), 8.0, light_color)
	draw_circle(position + Vector2(0, -46), 16.0, Color(light_color.r, light_color.g, light_color.b, 0.22))


func _draw_npc_silhouette(position: Vector2, color: Color) -> void:
	# Bóng đổ nhân vật (không có hộp nền)
	draw_circle(position + Vector2(1, -12), 7.5, Color(0, 0, 0, 0.40))
	draw_rect(Rect2(position.x - 4.0, position.y - 8.0, 9, 20), Color(0, 0, 0, 0.35), true)
	# Đầu
	draw_circle(position + Vector2(0, -15), 7.0, color)
	draw_circle(position + Vector2(0, -15), 7.0, color.lightened(0.3), false, 1.5)
	# Thân
	draw_rect(Rect2(position.x - 5.0, position.y - 9.0, 10, 18), color.darkened(0.12), true)
	# Tay trái / phải
	draw_rect(Rect2(position.x - 9.0, position.y - 7.0, 5, 11), color.darkened(0.24), true)
	draw_rect(Rect2(position.x + 4.0, position.y - 7.0, 5, 11), color.darkened(0.24), true)


func _get_map_background_texture(map_id: String) -> Texture2D:
	if _map_background_cache.has(map_id):
		var cached: Variant = _map_background_cache.get(map_id)
		if cached is Texture2D:
			return cached as Texture2D

	var texture_path: String = String(MAP_BACKGROUND_TEXTURES.get(map_id, ""))
	if texture_path.is_empty() or !ResourceLoader.exists(texture_path):
		return null

	var loaded_resource: Resource = load(texture_path)
	if loaded_resource is Texture2D:
		var map_texture: Texture2D = loaded_resource as Texture2D
		_map_background_cache[map_id] = map_texture
		return map_texture

	return null


func _draw_map_grid() -> void:
	var grid_style: Dictionary = MAP_GRID_STYLES.get(_active_map_id, MAP_GRID_STYLES.get("hem_neon", {}))
	var cell_size: int = int(grid_style.get("cell", 100))
	var line_thickness: float = float(grid_style.get("thickness", 1.0))
	var line_color: Color = grid_style.get("color", Color(0.2, 0.2, 0.25, 0.22))
	for x in range(0, int(world_size.x), cell_size):
		draw_line(Vector2(x, 0), Vector2(x, world_size.y), line_color, line_thickness)
	for y in range(0, int(world_size.y), cell_size):
		draw_line(Vector2(0, y), Vector2(world_size.x, y), line_color, line_thickness)


func _draw_neon_sign(rect: Rect2, text: String, frame_color: Color) -> void:
	# Khung gắn tường/bóng đổ
	draw_rect(Rect2(rect.position + Vector2(6, 6), rect.size), Color(0, 0, 0, 0.4), true)
	# Cáp treo/giá đỡ chữ V ngắn ở trên
	draw_line(Vector2(rect.position.x + 10, rect.position.y), Vector2(rect.position.x + 4, rect.position.y - 12), Color(0.1, 0.1, 0.1), 2.0)
	draw_line(Vector2(rect.end.x - 10, rect.position.y), Vector2(rect.end.x - 4, rect.position.y - 12), Color(0.1, 0.1, 0.1), 2.0)

	# Bảng nền nhựa đen mờ
	draw_rect(rect, Color(0.06, 0.05, 0.08), true)
	
	# Hào quang viền sáng lan toả
	draw_rect(Rect2(rect.position.x - 4, rect.position.y - 4, rect.size.x + 8, rect.size.y + 8), Color(frame_color.r, frame_color.g, frame_color.b, 0.2), true)
	# Viền ống tuýp neon ngoài
	draw_rect(rect, frame_color.darkened(0.2), false, 4.0)
	draw_rect(rect, frame_color.lightened(0.1), false, 1.5)
	
	# Halo chữ xịt
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(16, rect.size.y * 0.72), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(frame_color.r, frame_color.g, frame_color.b, 0.3))
	# Chữ neon phát sáng chính
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(16, rect.size.y * 0.72), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, frame_color.lightened(0.5))


func _draw_container_stack(rect: Rect2, color: Color) -> void:
	var row_height: float = rect.size.y * 0.48
	draw_rect(Rect2(rect.position, Vector2(rect.size.x, row_height)), color, true)
	draw_rect(Rect2(rect.position + Vector2(0, row_height + 6), Vector2(rect.size.x, row_height - 6)), color.darkened(0.1), true)
	for x in range(int(rect.position.x) + 14, int(rect.end.x) - 16, 36):
		draw_line(Vector2(x, rect.position.y + 6), Vector2(x, rect.end.y - 8), color.lightened(0.2), 1.0)


func _draw_dojo_banner(rect: Rect2, color: Color) -> void:
	draw_rect(Rect2(rect.position.x + rect.size.x * 0.4, rect.position.y - 20, rect.size.x * 0.2, rect.size.y + 20), Color(0.28, 0.2, 0.18), true)
	draw_rect(rect, color, true)
	draw_circle(rect.position + Vector2(rect.size.x * 0.5, 24), 8.0, Color(0.95, 0.86, 0.78))


func _draw_casino_chip(center: Vector2, radius: float, color_a: Color, color_b: Color) -> void:
	draw_circle(center, radius, color_a)
	draw_circle(center, radius * 0.72, color_b)
	for i in range(12):
		var angle: float = TAU * float(i) / 12.0
		var p: Vector2 = center + Vector2(cos(angle), sin(angle)) * radius * 0.84
		draw_circle(p, 4.0, color_b)


func _draw_water_strip(rect: Rect2, base_color: Color, wave_color: Color) -> void:
	draw_rect(rect, base_color, true)
	for x in range(int(rect.position.x), int(rect.end.x), 72):
		draw_arc(Vector2(x + 24, rect.position.y + 84), 24.0, 0.0, PI, 12, wave_color, 2.0)


func _draw_crane_arm(position: Vector2, color: Color) -> void:
	draw_rect(Rect2(position.x, position.y, 180, 10), color, true)
	draw_rect(Rect2(position.x + 140, position.y, 10, 120), color.darkened(0.12), true)
	draw_rect(Rect2(position.x + 136, position.y + 108, 18, 18), color.lightened(0.15), true)


func _draw_barricade(rect: Rect2, color: Color) -> void:
	draw_rect(rect, color, true)
	for i in range(0, int(rect.size.x), 26):
		draw_rect(Rect2(rect.position.x + i, rect.position.y + 6, 10, rect.size.y - 12), color.lightened(0.2), true)


func _draw_torii_gate(rect: Rect2, pillar_color: Color, beam_color: Color) -> void:
	var left_x: float = rect.position.x + 34
	var right_x: float = rect.end.x - 50
	var top_y: float = rect.position.y + 22
	draw_rect(Rect2(left_x, rect.position.y + 24, 16, rect.size.y - 24), pillar_color, true)
	draw_rect(Rect2(right_x, rect.position.y + 24, 16, rect.size.y - 24), pillar_color, true)
	draw_rect(Rect2(rect.position.x + 8, top_y, rect.size.x - 16, 12), beam_color, true)
	draw_rect(Rect2(rect.position.x, top_y - 10, rect.size.x, 10), pillar_color, true)


func _draw_stone_garden(rect: Rect2, soil_color: Color, stone_color: Color) -> void:
	draw_rect(rect, soil_color, true)
	for y in range(int(rect.position.y) + 14, int(rect.end.y) - 8, 18):
		draw_line(Vector2(rect.position.x + 10, y), Vector2(rect.end.x - 10, y), soil_color.lightened(0.16), 1.0)
	draw_circle(rect.position + Vector2(54, 54), 18.0, stone_color)
	draw_circle(rect.position + Vector2(136, 68), 14.0, stone_color.darkened(0.08))


func _draw() -> void:
	var palette: Dictionary = MAP_ZONE_COLORS.get(_active_map_id, MAP_ZONE_COLORS.get("hem_neon", {}))
	var bg_color: Color = palette.get("bg", Color(0.1, 0.08, 0.14))
	draw_rect(Rect2(Vector2.ZERO, world_size), bg_color, true)
	var background_texture: Texture2D = _get_map_background_texture(_active_map_id)
	if background_texture != null:
		draw_texture_rect(background_texture, Rect2(Vector2.ZERO, world_size), false)
	_draw_map_grid()

	_draw_map_environment(palette)
	_draw_prop_sprites()

	var map_title: String = get_active_map_name()
	var zone_titles: Array[String] = ["Zone 1", "Zone 2", "Zone 3", "Zone 4"]
	if _map_catalog.has(_active_map_id):
		var map_data: Dictionary = _map_catalog[_active_map_id]
		var raw_zone_titles: Array = map_data.get("zones", []) as Array
		var typed_zone_titles: Array[String] = []
		for title_value in raw_zone_titles:
			typed_zone_titles.append(String(title_value))
		if !typed_zone_titles.is_empty():
			zone_titles = typed_zone_titles

	draw_string(ThemeDB.fallback_font, Vector2(58, 72), "Ban do: %s" % map_title, HORIZONTAL_ALIGNMENT_LEFT, -1, 30, Color(0.96, 0.82, 1.0))

	var zone_rects: Array[Rect2] = get_active_zone_rects()
	var zone_textures_raw: Array = _ZONE_PROP_TEXTURES.get(_active_map_id, []) as Array
	for zone_index in zone_rects.size():
		var zone_title: String = "Zone %d" % (zone_index + 1)
		if zone_index < zone_titles.size():
			zone_title = String(zone_titles[zone_index])
		var zone_tex: Texture2D = null
		if zone_index < zone_textures_raw.size():
			var tex_path: String = zone_textures_raw[zone_index] as String
			zone_tex = _get_prop_tex(tex_path)
		_draw_zone(zone_rects[zone_index], zone_title, zone_tex)

	draw_rect(Rect2(return_gate_point - Vector2(40, 75), Vector2(80, 150)), Color(0.25, 0.7, 1.0), false, 4.0)
	draw_string(ThemeDB.fallback_font, return_gate_point + Vector2(-90, 95), "Rut lui ve Hub [R]", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(0.85, 0.95, 1.0))

	for profile_data in _spawn_profiles:
		var spawn: Vector2 = profile_data.get("position", Vector2.ZERO)
		var is_boss: bool = bool(profile_data.get("is_boss", false))
		var marker_color: Color = profile_data.get("color", Color(0.95, 0.35, 0.3))
		draw_circle(spawn, 14.0 if is_boss else 11.0, marker_color)


## Tải texture (có cache) cho prop nhà dị giới
func _get_prop_tex(path: String) -> Texture2D:
	if _prop_tex_cache.has(path):
		return _prop_tex_cache[path] as Texture2D
	if ResourceLoader.exists(path):
		var res: Resource = load(path)
		if res is Texture2D:
			_prop_tex_cache[path] = res
			return res as Texture2D
	return null

## Vẽ 2 sprite nhà đặc trưng cho map hiện tại
func _draw_prop_sprites() -> void:
	var path: String = _PROP_TEXTURES.get(_active_map_id, "") as String
	if path.is_empty():
		return
	var tex: Texture2D = _get_prop_tex(path)
	if tex == null:
		return

	# Vi trí 2 tòa nhà đặc trưng (bắc-trái và bắc-phải) cho mỗi map
	var positions_sizes: Array = {
		"hem_neon":         [Rect2(450, 70, 220, 300),  Rect2(1310, 70, 220, 300)],
		"kho_hang":         [Rect2(4, 54,  220, 240),   Rect2(1460, 100, 220, 240)],
		"dojo_ngam":        [Rect2(510, 128, 220, 280),  Rect2(1460, 128, 220, 280)],
		"song_bai":         [Rect2(510, 148, 230, 290),  Rect2(1490, 148, 230, 290)],
		"ben_cang_den":     [Rect2(0, 296,  190, 240),   Rect2(920, 316, 190, 240)],
		"pho_bao_ke":       [Rect2(484, 164, 210, 260),  Rect2(1430, 184, 210, 260)],
		"cho_dem_mafia":    [Rect2(464, 104, 210, 270),  Rect2(1368, 104, 210, 270)],
		"thanh_dia_yakuza": [Rect2(426, 84,  230, 310),  Rect2(1408, 84,  230, 310)]
	}.get(_active_map_id, []) as Array

	for slot_rect in positions_sizes:
		if slot_rect is Rect2:
			var r: Rect2 = slot_rect as Rect2
			# Bóng đổ sau ảnh (không nền đặc)
			draw_rect(Rect2(r.position + Vector2(6, 6), r.size), Color(0, 0, 0, 0.55), true)
			# Ảnh nhà rõ nét, không nền
			draw_texture_rect(tex, r, false, Color(1.0, 1.0, 1.0, 0.97))


func _draw_zone(rect: Rect2, title: String, zone_tex: Texture2D = null) -> void:
	var palette: Dictionary = MAP_ZONE_COLORS.get(_active_map_id, MAP_ZONE_COLORS.get("hem_neon", {}))
	var fill_color: Color = palette.get("fill", Color(0.22, 0.12, 0.28))
	var border_color: Color = palette.get("border", Color(0.7, 0.3, 0.9))

	# Nền zone rất mờ — xóa nền đặc, để lộ chi tiết môi trường phía sau
	draw_rect(rect, Color(fill_color.r, fill_color.g, fill_color.b, 0.10), true)

	if zone_tex != null:
		var tex_rect := Rect2(rect.position.x + 4, rect.position.y + 30, rect.size.x - 8, rect.size.y - 34)
		# Bóng đổ sau ảnh
		draw_rect(Rect2(tex_rect.position + Vector2(5, 5), tex_rect.size), Color(0, 0, 0, 0.52), true)
		# Ảnh nhà/khu không nền — rõ và sắc nét
		draw_texture_rect(zone_tex, tex_rect, false, Color(1.0, 1.0, 1.0, 0.93))

	# Viền phát sáng ngoài (hào quang)
	draw_rect(Rect2(rect.position - Vector2(2, 2), rect.size + Vector2(4, 4)),
			Color(border_color.r, border_color.g, border_color.b, 0.30), false, 5.0)
	# Viền sắc nét chính
	draw_rect(rect, border_color, false, 2.5)

	# Thanh tiêu đề với nền pill trong suốt
	draw_rect(Rect2(rect.position.x + 2, rect.position.y + 2, rect.size.x - 4, 27),
			Color(0, 0, 0, 0.60), true)
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(10, 23), title,
			HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(0.98, 0.88, 1.0))
