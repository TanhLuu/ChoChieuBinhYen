class_name DarkWorld
extends Node2D

@export var world_size: Vector2 = Vector2(2400, 1400)
@export var entry_point: Vector2 = Vector2(250, 950)
@export var return_gate_point: Vector2 = Vector2(2220, 950)

const DEFAULT_ZONE_RECTS: Array[Rect2] = [
	Rect2(640, 250, 220, 220),
	Rect2(1040, 820, 280, 220),
	Rect2(1510, 260, 260, 230),
	Rect2(1800, 920, 260, 230)
]

const MAP_ZONE_LAYOUTS := {
	# Khu tu tri: 2 khối nhà hai bên tạo hẻm hẹp + 2 chướng ngại cuối
	"khu_tu_tri": [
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
		Rect2(250, 500, 300, 200),
		Rect2(850, 520, 340, 220),
		Rect2(1450, 500, 280, 180),
		Rect2(2050, 550, 200, 150)
	]
}

const MAP_CUSTOM_COLLIDERS := {
	"khu_tu_tri": [
		# --- Building Barriers (Block the whole row) ---
		Rect2(0, 0, 2400, 710),      # Top Building Row
		Rect2(0, 1210, 2400, 200),   # Bottom Building Row
		# --- Supercars Top Side ---
		Rect2(300-100, 750-30, 200, 60),
		Rect2(900-100, 750-30, 200, 60),
		Rect2(1600-100, 750-30, 200, 60),
		Rect2(2200-100, 750-30, 200, 60),
		# --- Supercars Bottom Side ---
		Rect2(600-100, 1160-30, 200, 60),
		Rect2(1250-100, 1160-30, 200, 60),
		Rect2(1900-100, 1160-30, 200, 60),
		Rect2(2500-100, 1160-30, 200, 60)
	],
	"kho_hang": [
		# --- PERIMETER BARRIERS ---
		Rect2(0, 0, 2400, 240),             # Northern Fence/Background
		Rect2(0, 1250, 2400, 150),          # Southern Foreground Barrier
		
		# --- STRUCTURES (Buildings) ---
		Rect2(10, 250, 320, 340),           # Hi-Fi Building Left
		Rect2(1920, 190, 460, 440),         # Hi-Fi Building Right
		
		# --- NORTHERN STORAGE YARD (Top side) ---
		Rect2(450, 310, 240, 95),           # Container block 1
		Rect2(950, 280, 250, 95),           # Container block 2
		Rect2(1680, 320, 230, 90),          # Container block 3
		Rect2(1450, 460, 70, 110),          # Industrial Tank Top
		Rect2(755, 440, 60, 45),            # Forklift Top
		
		# Cargo Clusters Top (Rough bounding boxes)
		Rect2(680, 400, 120, 85),           # Cluster 1
		Rect2(1230, 420, 120, 85),          # Cluster 2
		Rect2(1630, 420, 120, 85),          # Cluster 3
		
		# --- FLEET (Vehicles on road margins) ---
		Rect2(290, 660, 380, 110),          # Truck 1 (Red)
		Rect2(860, 570, 380, 110),          # Truck 3 (Green) - road_y+50
		Rect2(1460, 870, 380, 110),         # Truck 2 (Blue) - road_y+350 - flipped
		Rect2(900, 1030, 70, 50),           # Forklift Middle (Moved)
		
		# --- FOREGROUND CLUTTER (Bottom side) ---
		Rect2(380, 1240, 120, 85),          # Cluster 4
		Rect2(650, 1280, 70, 110),          # Industrial Tank Bottom
		Rect2(850, 1300, 65, 45),           # Forklift Bottom 1
		Rect2(1430, 1240, 120, 85),         # Cluster 5
		
		# --- NEW FOREGROUND PROPS (Bottom side expansion) ---
		Rect2(450-190, 1250-110, 380, 110), # New Truck 1 (Parked)
		Rect2(1150-190, 1240-110, 380, 110), # New Truck 2
		Rect2(1950-190, 1250-110, 380, 110), # New Truck 3
		Rect2(450, 1280, 90, 60),           # Dumpster 1
		Rect2(1200, 1285, 90, 60),          # Dumpster 2
		Rect2(760, 1305, 35, 55),           # Electric Cabinet 1
		Rect2(1650, 1310, 32, 50),          # Electric Cabinet 2
		Rect2(950, 1290, 65, 45),           # Forklift Bottom 2
		Rect2(1780, 1260, 220, 85),         # Foreground Container Block
		Rect2(2150-60, 1305-40, 120, 85),   # Cluster 6
		
		# Security & Misc
		Rect2(200, 560, 60, 80),            # Security booth 1
		Rect2(1400, 560, 60, 80)            # Security booth 2
	],
	"song_bai": [
		# Main decorative wall/cashier area
		Rect2(0, 140, 2400, 398),
		# Roulette tables (left/right)
		Rect2(118, 602, 364, 140),
		Rect2(1938, 602, 364, 140),
		# Blackjack tables (center row)
		Rect2(694, 618, 252, 124),
		Rect2(1074, 618, 252, 124),
		Rect2(1454, 618, 252, 124),
		# Slot machine banks (left/right lounge)
		Rect2(12, 930, 376, 96),
		Rect2(2008, 930, 380, 96),
		# Lower game floor props
		Rect2(452, 1108, 560, 104),
		Rect2(1388, 1108, 560, 104),
		Rect2(980, 1140, 200, 92),
		Rect2(1220, 1140, 200, 92)
	],
	"ben_cang_den": [
		# --- LARGE STRUCTURES / BUILDINGS ---
		Rect2(10, 348, 340, 250),           # Hi-Fi Building Left
		Rect2(1910, 318, 480, 302),         # Hi-Fi Building Right

		# --- SECURITY BOOTHS ---
		Rect2(180, 560, 60, 80),            # Security booth left
		Rect2(1450, 560, 60, 80),           # Security booth right

		# --- FENCES (segmented with gates for navigation) ---
		Rect2(0, 880, 240, 10),
		Rect2(480, 880, 40, 10),
		Rect2(760, 880, 700, 10),
		Rect2(1700, 880, 420, 10),
		Rect2(2320, 880, 80, 10),
		Rect2(0, 1136, 640, 10),
		Rect2(900, 1136, 640, 10),
		Rect2(1780, 1136, 620, 10),

		# --- TOP YARD CONTAINERS / PROPS ---
		Rect2(852, 360, 266, 190),
		Rect2(1120, 360, 254, 190),
		Rect2(1360, 362, 236, 184),
		Rect2(640, 430, 120, 82),           # Cargo cluster left
		Rect2(1210, 430, 120, 82),          # Cargo cluster middle
		Rect2(1570, 452, 68, 110),          # Industrial tank
		Rect2(752, 430, 112, 64),           # Forklift top (includes mast/forks)
		Rect2(822, 338, 790, 28),           # No-walk lip on top container lane

		# --- VEHICLES ON BATTLE LANE ---
		Rect2(500 - 200, 766 - 118, 400, 136),  # Container truck 1 (full height)
		Rect2(1040 - 200, 678 - 118, 400, 136), # Container truck 2 (full height)
		Rect2(1660 - 200, 966 - 118, 400, 136), # Container truck 3 (full height)
		Rect2(936, 1002, 118, 66),               # Forklift middle (includes forks)

		# --- SOUTH YARD CONTAINERS / PROPS ---
		Rect2(360, 916, 302, 214),
		Rect2(690, 900, 294, 228),
		Rect2(1010, 906, 286, 220),
		Rect2(1324, 904, 280, 224),
		Rect2(1630, 920, 292, 208),
		Rect2(446, 1280, 90, 60),           # Dumpster
		Rect2(758, 1305, 35, 55),           # Electric cabinet
		Rect2(1380, 1240, 120, 85)          # Cargo cluster bottom
	]
}

const MAP_ZONE_COLORS := {
	"khu_tu_tri": {"bg": Color(0.06, 0.05, 0.08), "fill": Color(0.12, 0.1, 0.15), "border": Color(0.4, 0.35, 0.5), "grid": Color(0.1, 0.08, 0.12)},
	"kho_hang": {"bg": Color(0.05, 0.06, 0.08), "fill": Color(0.1, 0.12, 0.18), "border": Color(0.45, 0.5, 0.65), "grid": Color(0.12, 0.14, 0.2)},
	"dojo_ngam": {"bg": Color(0.11, 0.08, 0.11), "fill": Color(0.23, 0.14, 0.22), "border": Color(0.82, 0.52, 0.72), "grid": Color(0.17, 0.11, 0.19)},
	"song_bai": {"bg": Color(0.12, 0.09, 0.1), "fill": Color(0.26, 0.18, 0.2), "border": Color(0.78, 0.6, 0.34), "grid": Color(0.2, 0.16, 0.15)},
	"ben_cang_den": {"bg": Color(0.08, 0.1, 0.13), "fill": Color(0.15, 0.18, 0.24), "border": Color(0.57, 0.81, 0.98), "grid": Color(0.14, 0.16, 0.2)},
	"pho_bao_ke": {"bg": Color(0.12, 0.08, 0.09), "fill": Color(0.24, 0.15, 0.19), "border": Color(0.96, 0.49, 0.45), "grid": Color(0.19, 0.13, 0.17)}
}

const MAP_SPAWN_POINTS := {
	# Khu tu tri: dọc theo hẻm zigzag, canh chốt 2 bên
	"khu_tu_tri": [
		Vector2(370, 800), Vector2(580, 950), Vector2(650, 1050),
		Vector2(800, 820), Vector2(1020, 960), Vector2(1100, 1080),
		Vector2(1200, 840), Vector2(1440, 980), Vector2(1540, 1120),
		Vector2(1680, 850), Vector2(1900, 1000), Vector2(2000, 1140)
	],
		"kho_hang": [
		Vector2(360, 700), Vector2(560, 540), Vector2(640, 880),
		Vector2(820, 680), Vector2(1040, 520), Vector2(1120, 860),
		Vector2(1280, 700), Vector2(1500, 560), Vector2(1600, 860),
		Vector2(1760, 700), Vector2(1920, 520), Vector2(2080, 880)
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
		Vector2(220, 760), Vector2(360, 820), Vector2(760, 760),
		Vector2(820, 860), Vector2(980, 760), Vector2(1180, 820),
		Vector2(1320, 760), Vector2(1420, 860), Vector2(1600, 760),
		Vector2(1760, 760), Vector2(1940, 820), Vector2(2100, 760)
	],
	# Phố Bảo Kê: các điểm chặn ngõ, nóc nhà, v.v.
	"pho_bao_ke": [
		Vector2(380, 700), Vector2(580, 540), Vector2(660, 880),
		Vector2(820, 700), Vector2(1040, 540), Vector2(1140, 880),
		Vector2(1280, 700), Vector2(1500, 540), Vector2(1600, 880),
		Vector2(1760, 700), Vector2(1980, 540), Vector2(2080, 880)
	]
}

const MAP_ROLE_POOLS := {
	"khu_tu_tri": [
		{
			"role_id": "ngo_blade_runner",
			"skill": "dash",
			"color": Color(0.95, 0.55, 0.5),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_runner_idle.svg",
			"attack_pose_time": 0.14,
			"attack_vfx_tint": Color(0.95, 0.96, 1.0, 0.92),
			"attack_vfx_arc_deg": 42.0,
			"attack_vfx_scale": 0.9
		},
		{
			"role_id": "ngo_blade_tattoo",
			"skill": "blink",
			"color": Color(0.87, 0.68, 0.95),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_tattoo_idle.svg",
			"attack_pose_time": 0.16,
			"attack_vfx_tint": Color(0.83, 0.92, 1.0, 0.9),
			"attack_vfx_arc_deg": 46.0,
			"attack_vfx_scale": 0.95
		},
		{
			"role_id": "ngo_bat_hammer",
			"skill": "heavy_hit",
			"color": Color(0.95, 0.78, 0.5),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_gay_hammer_idle.svg",
			"attack_pose_time": 0.24,
			"attack_vfx_tint": Color(1.0, 0.84, 0.48, 0.94),
			"attack_vfx_arc_deg": 70.0,
			"attack_vfx_scale": 1.15
		},
		{
			"role_id": "ngo_bat_captain",
			"skill": "frenzy",
			"color": Color(0.98, 0.52, 0.78),
			"texture_path": "res://assets/art/darkworld_chars/khu_tu_tri_npc_gay_captain_idle.svg",
			"attack_pose_time": 0.26,
			"attack_vfx_tint": Color(1.0, 0.76, 0.5, 0.95),
			"attack_vfx_arc_deg": 78.0,
			"attack_vfx_scale": 1.2
		}
	],
		"kho_hang": [
		{"role_id": "kho_ve_si_non_cung", "skill": "guard", "color": Color(0.66, 0.82, 0.96), "texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_ve_si_non_cung_idle.svg", "attack_pose_time": 0.20, "attack_vfx_tint": Color(0.88, 0.94, 1.0, 0.92), "attack_vfx_arc_deg": 60.0, "attack_vfx_scale": 1.0},
		{"role_id": "kho_boc_xep_mohawk", "skill": "stomp", "color": Color(0.95, 0.69, 0.42), "texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_boc_xep_toc_mohawk_idle.svg", "attack_pose_time": 0.24, "attack_vfx_tint": Color(1.0, 0.86, 0.52, 0.94), "attack_vfx_arc_deg": 72.0, "attack_vfx_scale": 1.16},
		{"role_id": "kho_tay_sung_kinh_den", "skill": "burst", "color": Color(0.72, 0.86, 0.96), "texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_tay_sung_kinh_den_idle.svg", "attack_pose_time": 0.16, "attack_vfx_tint": Color(0.97, 0.95, 0.74, 0.9), "attack_vfx_arc_deg": 44.0, "attack_vfx_scale": 0.95},
		{"role_id": "kho_hoa_chat_mat_seo", "skill": "poison", "color": Color(0.68, 0.9, 0.66), "texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_hoa_chat_mat_seo_idle.svg", "attack_pose_time": 0.18, "attack_vfx_tint": Color(0.82, 0.98, 0.66, 0.9), "attack_vfx_arc_deg": 52.0, "attack_vfx_scale": 1.0},
		{"role_id": "kho_dap_thung_beo", "skill": "heavy_hit", "color": Color(0.92, 0.62, 0.52), "texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_dap_thung_beo_idle.svg", "attack_pose_time": 0.28, "attack_vfx_tint": Color(1.0, 0.78, 0.46, 0.95), "attack_vfx_arc_deg": 82.0, "attack_vfx_scale": 1.22},
		{"role_id": "kho_ky_thuat_cat_sat", "skill": "dash", "color": Color(0.72, 0.84, 0.76), "texture_path": "res://assets/art/darkworld_chars/kho_hang_npc_ky_thuat_cat_sat_idle.svg", "attack_pose_time": 0.18, "attack_vfx_tint": Color(0.88, 0.94, 0.9, 0.9), "attack_vfx_arc_deg": 54.0, "attack_vfx_scale": 1.0}
	],
	"song_bai": [
		{"role_id": "song_bai_guard", "skill": "guard", "color": Color(0.2, 0.2, 0.2), "anim_style": "sway", "is_ranged": false, "player_style": true, "player_melee_only": true, "speed_mult": 1.2},
		{"role_id": "song_bai_gambler", "skill": "stomp", "color": Color(0.8, 0.6, 0.4), "anim_style": "sway", "is_ranged": false, "player_style": true, "player_melee_only": true, "speed_mult": 1.5},
		{"role_id": "song_bai_waiter", "skill": "blink", "color": Color(0.9, 0.9, 0.9), "anim_style": "sway", "is_ranged": false, "player_style": true, "player_melee_only": true, "speed_mult": 1.4},
		{"role_id": "song_bai_gangster", "skill": "frenzy", "color": Color(0.9, 0.5, 0.3), "anim_style": "charge", "is_ranged": false, "player_style": true, "player_melee_only": true, "speed_mult": 1.8},
		{"role_id": "song_bai_vip", "skill": "burst", "color": Color(0.8, 0.4, 0.8), "anim_style": "sway", "is_ranged": true, "player_style": true, "player_melee_only": false, "player_throw_count": 1, "speed_mult": 1.1},
		{"role_id": "song_bai_manager", "skill": "blink", "color": Color(0.8, 0.2, 0.2), "anim_style": "sway", "is_ranged": true, "player_style": true, "player_melee_only": false, "player_throw_count": 2, "speed_mult": 1.3}
	],
	"ben_cang_den": [
		{"role_id": "harbor_sniper", "skill": "burst", "color": Color(0.77, 0.89, 0.98), "texture_path": "res://assets/art/darkworld_chars/ben_cang_den_npc_harbor_sniper_idle.svg", "attack_pose_time": 0.16},
		{"role_id": "dock_brute", "skill": "stomp", "color": Color(0.93, 0.6, 0.55), "texture_path": "res://assets/art/darkworld_chars/ben_cang_den_npc_dock_brute_idle.svg", "attack_pose_time": 0.25},
		{"role_id": "smuggler_dash", "skill": "dash", "color": Color(0.95, 0.66, 0.5), "texture_path": "res://assets/art/darkworld_chars/ben_cang_den_npc_smuggler_dash_idle.svg", "attack_pose_time": 0.18},
		{"role_id": "cargo_guard", "skill": "guard", "color": Color(0.57, 0.78, 0.97), "texture_path": "res://assets/art/darkworld_chars/ben_cang_den_npc_cargo_guard_idle.svg", "attack_pose_time": 0.20},
		{"role_id": "toxic_loader", "skill": "poison", "color": Color(0.59, 0.91, 0.71), "texture_path": "res://assets/art/darkworld_chars/ben_cang_den_npc_toxic_loader_idle.svg", "attack_pose_time": 0.20},
		{"role_id": "port_captain", "skill": "frenzy", "color": Color(0.99, 0.53, 0.72), "texture_path": "res://assets/art/darkworld_chars/ben_cang_den_npc_port_captain_idle.svg", "attack_pose_time": 0.15}
	],
	"pho_bao_ke": [
		{"role_id": "pho_ga_do_te", "skill": "heavy_hit", "color": Color(0.94, 0.83, 0.74), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_ga_do_te_idle.svg", "attack_pose_time": 0.24, "attack_vfx_tint": Color(1.0, 0.88, 0.62, 0.94), "attack_vfx_arc_deg": 72.0, "attack_vfx_scale": 1.16},
		{"role_id": "pho_ke_dien_duong_pho", "skill": "dash", "color": Color(0.76, 0.8, 0.88), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_ke_dien_duong_pho_idle.svg", "attack_pose_time": 0.18, "attack_vfx_tint": Color(0.92, 0.95, 1.0, 0.9), "attack_vfx_arc_deg": 54.0, "attack_vfx_scale": 1.0},
		{"role_id": "pho_linh_gac_dem", "skill": "guard", "color": Color(0.57, 0.68, 0.82), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_linh_gac_dem_idle.svg", "attack_pose_time": 0.20, "attack_vfx_tint": Color(0.86, 0.91, 0.98, 0.9), "attack_vfx_arc_deg": 58.0, "attack_vfx_scale": 1.0},
		{"role_id": "pho_tay_dua_lieu_mang", "skill": "burst", "color": Color(0.8, 0.62, 0.62), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_tay_dua_lieu_mang_idle.svg", "attack_pose_time": 0.16, "attack_vfx_tint": Color(1.0, 0.9, 0.66, 0.9), "attack_vfx_arc_deg": 44.0, "attack_vfx_scale": 0.96},
		{"role_id": "pho_sat_thu_bong_dem", "skill": "blink", "color": Color(0.66, 0.66, 0.78), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_sat_thu_bong_dem_idle.svg", "attack_pose_time": 0.16, "attack_vfx_tint": Color(0.83, 0.92, 1.0, 0.9), "attack_vfx_arc_deg": 48.0, "attack_vfx_scale": 0.98},
		{"role_id": "pho_ke_thu_no", "skill": "stomp", "color": Color(0.66, 0.6, 0.54), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_ke_thu_no_idle.svg", "attack_pose_time": 0.28, "attack_vfx_tint": Color(1.0, 0.82, 0.56, 0.95), "attack_vfx_arc_deg": 82.0, "attack_vfx_scale": 1.22},
		{"role_id": "pho_choang_dia_ban", "skill": "frenzy", "color": Color(0.65, 0.77, 0.86), "texture_path": "res://assets/art/darkworld_chars/pho_bao_ke_npc_choang_dia_ban_idle.svg", "attack_pose_time": 0.20, "attack_vfx_tint": Color(0.89, 0.95, 1.0, 0.93), "attack_vfx_arc_deg": 62.0, "attack_vfx_scale": 1.08}
	]
}

const MAP_CHARACTER_TEXTURES := {
	"khu_tu_tri": [
		"res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_runner_idle.svg",
		"res://assets/art/darkworld_chars/khu_tu_tri_npc_dao_tattoo_idle.svg",
		"res://assets/art/darkworld_chars/khu_tu_tri_npc_gay_hammer_idle.svg",
		"res://assets/art/darkworld_chars/khu_tu_tri_npc_gay_captain_idle.svg"
	],
		"kho_hang": [
		"res://assets/art/darkworld_chars/kho_hang_npc_ve_si_non_cung_idle.svg",
		"res://assets/art/darkworld_chars/kho_hang_npc_boc_xep_toc_mohawk_idle.svg",
		"res://assets/art/darkworld_chars/kho_hang_npc_tay_sung_kinh_den_idle.svg",
		"res://assets/art/darkworld_chars/kho_hang_npc_hoa_chat_mat_seo_idle.svg",
		"res://assets/art/darkworld_chars/kho_hang_npc_dap_thung_beo_idle.svg",
		"res://assets/art/darkworld_chars/kho_hang_npc_ky_thuat_cat_sat_idle.svg"
	],
	"song_bai": [
		"res://assets/art/darkworld_chars/song_bai_npc_bao_ve_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_npc_con_bac_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_npc_phuc_vu_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_npc_giang_ho_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_npc_vip_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_npc_quan_ly_idle.svg"
	],
	"ben_cang_den": [
		"res://assets/art/darkworld_chars/ben_cang_den_npc_harbor_sniper_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_npc_dock_brute_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_npc_smuggler_dash_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_npc_cargo_guard_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_npc_toxic_loader_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_npc_port_captain_idle.svg"
	],
	"pho_bao_ke": [
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_ga_do_te_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_ke_dien_duong_pho_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_linh_gac_dem_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_tay_dua_lieu_mang_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_sat_thu_bong_dem_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_ke_thu_no_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_npc_choang_dia_ban_idle.svg"
	]
}

const MAP_BOSS_TEXTURES := {
	"khu_tu_tri": [
		"res://assets/art/darkworld_chars/khu_tu_tri_boss_ba_tri_idle.svg",
		"res://assets/art/darkworld_chars/khu_tu_tri_boss_anh_den_idle.svg"
	],
		"kho_hang": [
		"res://assets/art/darkworld_chars/kho_hang_boss_doi_truong_bao_ve_idle.svg",
		"res://assets/art/darkworld_chars/kho_hang_boss_ong_trum_buon_lau_idle.svg"
	],
	"song_bai": [
		"res://assets/art/darkworld_chars/song_bai_boss_casino_king_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_boss_debt_enforce_idle.svg",
		"res://assets/art/darkworld_chars/song_bai_boss_dealer_idle.svg"
	],
	"ben_cang_den": [
		"res://assets/art/darkworld_chars/ben_cang_den_boss_harbor_capt_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_boss_crane_chief_idle.svg",
		"res://assets/art/darkworld_chars/ben_cang_den_boss_port_mafia_idle.svg"
	],
	"pho_bao_ke": [
		"res://assets/art/darkworld_chars/pho_bao_ke_boss_lao_dai_tri_thuc_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_boss_ga_do_te_dien_idle.svg",
		"res://assets/art/darkworld_chars/pho_bao_ke_boss_nu_trum_lanh_lung_idle.svg"
	]
}

# Định nghĩa cá tính riêng cho từng boss theo map: role_id, skill, màu, kiểu animation, đánh xa/gần
const MAP_BOSS_OVERRIDES := {
	# Map 1 — Khu tu tri
	"khu_tu_tri": [
		{"role_id": "boss_overlord",    "skill": "frenzy",   "color": Color(0.98, 0.22, 0.14), "anim_style": "lean",   "is_ranged": false, "player_style": true, "player_melee_only": true, "attack_pose_time": 0.18, "attack_vfx_tint": Color(1.0, 0.95, 0.78, 0.94), "attack_vfx_scale": 1.15},
		{"role_id": "boss_shadow",      "skill": "frenzy",   "color": Color(0.86, 0.86, 0.92), "anim_style": "lean",   "is_ranged": false, "player_style": true, "player_melee_only": true, "attack_pose_time": 0.18, "attack_vfx_tint": Color(0.98, 0.98, 0.98, 0.92), "attack_vfx_scale": 1.15},
	],
	# Map 2 — Kho Hàng: trùm tank canh kho + kẻ bắn độc từ xa
	"kho_hang": [
		{"role_id": "boss_kho_captain", "skill": "frenzy",  "color": Color(0.62, 0.82, 0.96), "anim_style": "lean",   "is_ranged": false, "player_style": true, "player_melee_only": true,  "attack_pose_time": 0.20, "attack_vfx_tint": Color(0.9, 0.95, 1.0, 0.92), "attack_vfx_scale": 1.2},
		{"role_id": "boss_kho_smuggler", "skill": "burst",  "color": Color(0.96, 0.72, 0.32), "anim_style": "sway",   "is_ranged": true,  "player_style": true, "player_melee_only": false, "attack_pose_time": 0.16, "attack_vfx_tint": Color(1.0, 0.88, 0.42, 0.96), "attack_vfx_scale": 1.08, "player_throw_color": Color(1.0, 0.86, 0.22, 0.98), "player_prefer_min_dist": 210.0, "player_prefer_max_dist": 330.0, "player_throw_min_dist": 180.0, "player_throw_max_dist": 420.0, "player_throw_interval": 1.55},
	],
	# Map 4 — Sòng Bài: ông trùm sòng bài bắn xa + tên đòi nợ cận chiến
	"song_bai": [
		{"role_id": "boss_casino_king", "skill": "overlord", "color": Color(0.98, 0.82, 0.34), "anim_style": "sway",   "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_vfx_tint": Color(1.0, 0.84, 0.2, 0.94), "attack_pose_time": 0.16},
		{"role_id": "boss_debt_enforce","skill": "stomp",    "color": Color(0.96, 0.38, 0.34), "anim_style": "charge", "is_ranged": false, "player_style": true, "player_melee_only": true, "attack_vfx_tint": Color(1.0, 0.3, 0.3, 0.94), "attack_vfx_scale": 1.15, "attack_pose_time": 0.20},
		{"role_id": "boss_casino_dealer","skill": "burst",   "color": Color(0.85, 0.22, 0.45), "anim_style": "pulse",  "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_vfx_tint": Color(0.95, 0.95, 0.95, 0.9), "player_throw_color": Color(0.95, 0.95, 0.95, 1.0), "player_throw_count": 3, "player_throw_spread_deg": 15.0, "attack_pose_time": 0.14, "player_prefer_min_dist": 200.0, "player_prefer_max_dist": 350.0, "player_throw_min_dist": 180.0, "player_throw_max_dist": 400.0, "player_throw_interval": 1.0, "player_dash_chance": 0.05}
	],
	# Map 5 — Bến Cảng Đen: thuyền trưởng bắn xa + đội trưởng cần cẩu cận chiến
	"ben_cang_den": [
		{"role_id": "boss_harbor_capt", "skill": "burst", "color": Color(0.52, 0.76, 0.98), "anim_style": "sway", "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_pose_time": 0.15, "player_throw_color": Color(0.52, 0.76, 0.98), "player_throw_count": 3, "player_throw_interval": 0.8, "speed_mult": 1.7},
		{"role_id": "boss_crane_chief", "skill": "stomp", "color": Color(0.74, 0.92, 0.54), "anim_style": "charge", "is_ranged": false, "player_style": true, "player_melee_only": true, "attack_pose_time": 0.25, "player_dash_chance": 0.15, "player_dash_distance": 120.0, "speed_mult": 2.1},
		{"role_id": "boss_port_mafia", "skill": "stomp", "color": Color(0.2, 0.2, 0.2), "anim_style": "sway", "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_pose_time": 0.12, "player_throw_count": 4, "player_throw_interval": 0.3, "speed_mult": 1.5}
	],
	# Map 6 — Phố Bảo Kê: 3 boss chủ lực theo phong cách player_anh
	"pho_bao_ke": [
		{"role_id": "boss_pho_lao_dai_tri_thuc", "skill": "burst", "color": Color(0.80, 0.84, 0.9), "anim_style": "sway", "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_pose_time": 0.14, "attack_vfx_tint": Color(0.96, 0.98, 1.0, 0.92), "attack_vfx_scale": 1.08, "player_throw_color": Color(0.84, 0.89, 0.97, 0.98), "player_prefer_min_dist": 240.0, "player_prefer_max_dist": 390.0, "player_throw_min_dist": 210.0, "player_throw_max_dist": 520.0, "player_throw_interval": 0.78, "player_throw_count": 2, "player_throw_spread_deg": 10.0, "player_dash_chance": 0.07, "player_dash_interval": 0.72, "player_dash_distance": 84.0, "player_dash_min_dist": 140.0, "player_dash_max_dist": 360.0, "boss_damage_min": 16.0, "boss_damage_max": 28.0, "speed_mult": 2.05},
		{"role_id": "boss_pho_ga_do_te_dien", "skill": "frenzy", "color": Color(0.82, 0.64, 0.56), "anim_style": "charge", "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_pose_time": 0.16, "attack_vfx_tint": Color(1.0, 0.82, 0.62, 0.95), "attack_vfx_arc_deg": 76.0, "attack_vfx_scale": 1.2, "player_throw_color": Color(1.0, 0.82, 0.62, 0.98), "player_prefer_min_dist": 220.0, "player_prefer_max_dist": 360.0, "player_throw_min_dist": 190.0, "player_throw_max_dist": 500.0, "player_throw_interval": 0.70, "player_throw_count": 3, "player_throw_spread_deg": 16.0, "player_dash_chance": 0.09, "player_dash_interval": 0.66, "player_dash_distance": 90.0, "player_dash_min_dist": 130.0, "player_dash_max_dist": 340.0, "boss_damage_min": 18.0, "boss_damage_max": 31.0, "speed_mult": 2.18},
		{"role_id": "boss_pho_nu_trum_lanh_lung", "skill": "shadow", "color": Color(0.86, 0.56, 0.62), "anim_style": "float", "is_ranged": true, "player_style": true, "player_melee_only": false, "attack_pose_time": 0.13, "attack_vfx_tint": Color(1.0, 0.84, 0.92, 0.94), "attack_vfx_scale": 1.08, "player_throw_color": Color(0.93, 0.82, 0.92, 0.98), "player_prefer_min_dist": 250.0, "player_prefer_max_dist": 410.0, "player_throw_min_dist": 220.0, "player_throw_max_dist": 560.0, "player_throw_interval": 0.64, "player_throw_count": 3, "player_throw_spread_deg": 14.0, "player_dash_chance": 0.12, "player_dash_interval": 0.58, "player_dash_distance": 96.0, "player_dash_min_dist": 120.0, "player_dash_max_dist": 350.0, "boss_damage_min": 19.0, "boss_damage_max": 33.0, "speed_mult": 2.28},
	]
}

const MAP_BACKGROUND_TEXTURES := {
	"khu_tu_tri": "res://assets/art/darkworld_maps/khu_tu_tri_bg.svg",
	"kho_hang": "res://assets/art/darkworld_maps/kho_hang_bg.svg",
	"dojo_ngam": "res://assets/art/darkworld_maps/dojo_ngam_bg.svg",
	"song_bai": "res://assets/art/darkworld_maps/song_bai_bg_v2.svg",
	"ben_cang_den": "res://assets/art/darkworld_maps/ben_cang_den_bg.svg",
	"pho_bao_ke": "res://assets/art/darkworld_maps/pho_bao_ke_bg.svg"
}

const MAP_GRID_STYLES := {
	"khu_tu_tri": {"cell": 88, "thickness": 1.0, "color": Color(0.52, 0.44, 0.35, 0.24)},
	"kho_hang": {"cell": 120, "thickness": 1.0, "color": Color(0.35, 0.38, 0.42, 0.24)},
	"dojo_ngam": {"cell": 104, "thickness": 1.0, "color": Color(0.45, 0.3, 0.32, 0.24)},
	"song_bai": {"cell": 96, "thickness": 1.0, "color": Color(0.42, 0.35, 0.26, 0.18)},
	"ben_cang_den": {"cell": 128, "thickness": 1.0, "color": Color(0.22, 0.37, 0.48, 0.22)},
	"pho_bao_ke": {"cell": 108, "thickness": 1.0, "color": Color(0.5, 0.29, 0.26, 0.24)}
}

var _collision_root: Node2D
var _enemy_spawns: Array[Vector2] = []
var _spawn_profiles: Array[Dictionary] = []
var _map_catalog: Dictionary = {}
var _map_background_cache: Dictionary = {}
var _prop_tex_cache: Dictionary = {}

const _PROP_TEXTURES := {
	"khu_tu_tri":         "",
	"kho_hang":         "res://assets/art/world/props/building_warehouse.svg"
}

const _ZONE_PROP_TEXTURES := {
	"khu_tu_tri": [],
		"kho_hang": [
		"res://assets/art/world/props/building_warehouse.svg",
		"res://assets/art/world/props/building_warehouse.svg",
		"res://assets/art/world/props/building_warehouse.svg",
		"res://assets/art/world/props/building_warehouse.svg"
	],
	"song_bai": [],
	"ben_cang_den": [
		"res://assets/art/world/props/building_dock_house.svg",
		"res://assets/art/world/props/building_dock_house.svg",
		"res://assets/art/world/props/building_dock_house.svg",
		"res://assets/art/world/props/building_dock_house.svg"
	],
	"pho_bao_ke": [
		"res://assets/art/world/props/pho_bao_ke_prop_food_stall.svg",
		"res://assets/art/world/props/pho_bao_ke_prop_weapon_shop.svg",
		"res://assets/art/world/props/pho_bao_ke_prop_drink_stall.svg",
		"res://assets/art/world/props/pho_bao_ke_prop_bike.svg"
	]
}

const _KHU_TU_TRI_CLUSTER_TEXTURES := [
	{"path": "res://assets/art/world/props/khu_tu_tri_cluster_quan_com.svg", "rect": Rect2(0, 156, 392, 1000)},
	{"path": "res://assets/art/world/props/khu_tu_tri_cluster_tiem_bida.svg", "rect": Rect2(592, 132, 522, 1024)},
	{"path": "res://assets/art/world/props/khu_tu_tri_cluster_tiem_cam_do.svg", "rect": Rect2(1328, 148, 492, 1008)},
	{"path": "res://assets/art/world/props/khu_tu_tri_cluster_nha_tro_trum.svg", "rect": Rect2(1928, 126, 472, 1032)}
]

const _KHU_TU_TRI_VEHICLE_TEXTURES := [
	{"path": "res://assets/art/world/props/khu_tu_tri_vehicle_van_do_hang.svg", "rect": Rect2(486, 720, 104, 60)},
	{"path": "res://assets/art/world/props/khu_tu_tri_vehicle_mpv_gia_dinh.svg", "rect": Rect2(812, 722, 110, 62)},
	{"path": "res://assets/art/world/props/khu_tu_tri_vehicle_xe_tai_cu.svg", "rect": Rect2(1308, 718, 112, 64)},
	{"path": "res://assets/art/world/props/khu_tu_tri_vehicle_hatchback_reu.svg", "rect": Rect2(1638, 724, 104, 58)}
]
var _map_order: Array[String] = [
	"khu_tu_tri",
	"kho_hang",
	"song_bai",
	"ben_cang_den",
	"pho_bao_ke"
]
var _active_map_id: String = "khu_tu_tri"


func _ready() -> void:
	_build_map_catalog()
	_set_active_map_internal(_active_map_id)
	_build_colliders()
	
	# Create a layer that draws ON TOP of all character sprites
	var overhead := Node2D.new()
	overhead.name = "OverheadLayer"
	overhead.z_index = 100
	overhead.connect("draw", _on_overhead_layer_draw)
	add_child(overhead)
	
	queue_redraw()

func _on_overhead_layer_draw() -> void:
	# This function handles elements that must be visible above characters
	pass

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
		return "Địa bàn băng đảng"
	return String((_map_catalog[_active_map_id] as Dictionary).get("title", "Địa bàn băng đảng"))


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
		"khu_tu_tri": {
			"title": "Khu tự trị",
			"theme": "Khu hem do bang dang tu quan, nha tro va quan xa chen nhau.",
			"tier": 1,
			"zones": ["Cong khu", "Khu ve si", "Khu thu phi", "San thu linh"],
			"archetypes": ["Tay canh dao", "Trom xe", "Bao ke quan bar", "Canh gioi hem"],
			"bosses": ["Dai ca tu tri", "Sat thu ao trang"]
		},
		"kho_hang": {
			"title": "Kho Hàng",
			"theme": "Tong kho buôn lậu có xe nâng, bãi container và đội gác vũ trang.",
			"tier": 2,
			"zones": ["Cổng quét thẻ", "Bãi container", "Kho lạnh số 9", "Tháp điều phối"],
			"archetypes": ["Vệ sĩ non cứng", "Bốc xếp tóc mohawk", "Tay súng kính đen", "Kẻ pha hóa chất", "Đập thùng lực điền", "Kỹ thuật cắt sắt"],
			"bosses": ["Đội trưởng đội bảo vệ", "Ông chủ buôn lậu"]
		},
		"song_bai": {
			"title": "Sòng Bài",
			"theme": "Sòng bài tội phạm, khu VIP đầy vệ sĩ và sát thủ áo vest.",
			"tier": 3,
			"zones": ["Sảnh đổi chip", "Bàn cược cao", "Kho két tầng hầm", "Phòng VIP đỏ"],
			"archetypes": ["Bảo kê bàn bạc", "Con bạc gian", "Vệ sĩ vest", "Thủ quỹ đen", "Tay đòi nợ", "Nội gián sảnh"],
			"bosses": ["Ong trum con bac", "Chu no nha cai", "Ke don no"]
		},
		"ben_cang_den": {
			"title": "Bến Cảng Đen",
			"theme": "Bến cảng đen nơi mafia giao dịch vũ khí và hàng cấm theo tàu.",
			"tier": 4,
			"zones": ["Bãi xe bọc thép", "Cầu cảng số 3", "Trạm cần cẩu", "Kho kiểm hàng cấm"],
			"archetypes": ["Lính radar", "Xạ thủ cẩu hàng", "Đội nổ mìn", "Tay lái container", "Bảo kê bến", "Gác hải quan đen", "Đao phủ cầu cảng"],
			"bosses": ["Thuyen truong den", "Doi truong can cau", "Mafia ben cang"]
		},
		"pho_bao_ke": {
			"title": "Phố Bảo Kê",
			"theme": "Phố bảo kê chia địa bàn, thu phí theo ngõ và phục kích ban đêm.",
			"tier": 5,
			"zones": ["Đầu phố đỏ", "Ngã tư thu phí", "Xóm nhà trọ", "Sân tập kết"],
			"archetypes": ["Gã đồ tể", "Kẻ điên đường phố", "Lính gác đêm", "Tay đua liều mạng", "Sát thủ bóng đêm", "Kẻ thu nợ", "Choang địa bàn"],
			"bosses": ["Lão đại trí thức", "Gã đồ tể điên", "Nữ trùm lạnh lùng"]
		}
	}


func _set_active_map_internal(map_id: String) -> void:
	# Làm mới cache art để các SVG/PNG vừa sửa được nạp lại khi đổi hoặc vào lại map.
	_prop_tex_cache.clear()
	_map_background_cache.clear()
	_active_map_id = map_id
	# Cửa trở về cho sòng bài đặt ở lối trung tâm, tránh đè lên máy slot.
	if map_id == "song_bai":
		return_gate_point = Vector2(1200, 1248)
	else:
		return_gate_point = Vector2(2220, 950)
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
	var raw_spawn_points: Array = MAP_SPAWN_POINTS.get(_active_map_id, MAP_SPAWN_POINTS.get("khu_tu_tri", [])) as Array
	for spawn_value in raw_spawn_points:
		if spawn_value is Vector2:
			base_positions.append(spawn_value as Vector2)
	if base_positions.is_empty():
		var fallback_spawns: Array = MAP_SPAWN_POINTS.get("khu_tu_tri", []) as Array
		for spawn_value in fallback_spawns:
			if spawn_value is Vector2:
				base_positions.append(spawn_value as Vector2)

	var role_templates: Array[Dictionary] = []
	var raw_role_pool: Array = MAP_ROLE_POOLS.get(_active_map_id, MAP_ROLE_POOLS.get("khu_tu_tri", [])) as Array
	for role_value in raw_role_pool:
		if role_value is Dictionary:
			role_templates.append(role_value as Dictionary)
	if role_templates.is_empty():
		var fallback_roles: Array = MAP_ROLE_POOLS.get("khu_tu_tri", []) as Array
		for role_value in fallback_roles:
			if role_value is Dictionary:
				role_templates.append(role_value as Dictionary)

	var map_texture_pool: Array[String] = []
	var raw_map_textures: Array = MAP_CHARACTER_TEXTURES.get(_active_map_id, MAP_CHARACTER_TEXTURES.get("khu_tu_tri", [])) as Array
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
			"attack_vfx_tint": role_data.get("attack_vfx_tint", Color(1.0, 0.88, 0.50, 0.90)),
			"attack_vfx_arc_deg": float(role_data.get("attack_vfx_arc_deg", 55.0)),
			"attack_vfx_scale": float(role_data.get("attack_vfx_scale", 1.0)),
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

	var boss_count: int = clampi((map_data.get("bosses", []) as Array).size(), 1, 3)
	var boss_positions: Array[Vector2] = [Vector2(1940, 680), Vector2(2060, 1040), Vector2(2140, 430)]
	var boss_templates: Array[Dictionary] = [
		{"role_id": "boss_overlord", "skill": "overlord", "color": Color(1.0, 0.52, 0.42)},
		{"role_id": "boss_warlord", "skill": "warlord", "color": Color(0.96, 0.67, 0.44)},
		{"role_id": "boss_shadow", "skill": "shadow", "color": Color(0.9, 0.56, 0.98)}
	]
	var map_boss_overrides: Array = MAP_BOSS_OVERRIDES.get(_active_map_id, []) as Array
	var boss_texture_pool: Array[String] = []
	var raw_boss_textures: Array = MAP_BOSS_TEXTURES.get(_active_map_id, MAP_BOSS_TEXTURES.get("khu_tu_tri", [])) as Array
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
		boss_damage_min = float(boss_role.get("boss_damage_min", boss_damage_min))
		boss_damage_max = float(boss_role.get("boss_damage_max", boss_damage_max))
		var boss_profile := {
			"position": boss_pos,
			"name": boss_name,
			"role_id": String(boss_role.get("role_id", "boss_overlord")),
			"skill": String(boss_role.get("skill", "overlord")),
			"color": boss_role.get("color", Color(1.0, 0.52, 0.3)),
			"texture_path": boss_texture_path,
			"attack_vfx_tint": boss_role.get("attack_vfx_tint", Color(1.0, 0.88, 0.50, 0.90)),
			"attack_vfx_arc_deg": float(boss_role.get("attack_vfx_arc_deg", 55.0)),
			"attack_vfx_scale": float(boss_role.get("attack_vfx_scale", 1.0)),
			"attack_pose_time": float(boss_role.get("attack_pose_time", 0.18)),
			"is_ranged": bool(boss_role.get("is_ranged", false)),
			"anim_style": String(boss_role.get("anim_style", "")),
			"player_style": bool(boss_role.get("player_style", false)),
			"player_melee_only": bool(boss_role.get("player_melee_only", false)),
			"player_throw_color": boss_role.get("player_throw_color", Color(0.93, 0.93, 0.96, 0.95)),
			"player_prefer_min_dist": float(boss_role.get("player_prefer_min_dist", 72.0)),
			"player_prefer_max_dist": float(boss_role.get("player_prefer_max_dist", 140.0)),
			"player_throw_min_dist": float(boss_role.get("player_throw_min_dist", 150.0)),
			"player_throw_max_dist": float(boss_role.get("player_throw_max_dist", 340.0)),
			"player_throw_interval": float(boss_role.get("player_throw_interval", 2.2)),
			"player_throw_count": int(boss_role.get("player_throw_count", 1)),
			"player_throw_spread_deg": float(boss_role.get("player_throw_spread_deg", 0.0)),
			"player_dash_chance": float(boss_role.get("player_dash_chance", 0.03)),
			"player_dash_interval": float(boss_role.get("player_dash_interval", 1.5)),
			"player_dash_distance": float(boss_role.get("player_dash_distance", 72.0)),
			"player_dash_min_dist": float(boss_role.get("player_dash_min_dist", 96.0)),
			"player_dash_max_dist": float(boss_role.get("player_dash_max_dist", 240.0)),
			"is_boss": true,
			"boss_damage_min": boss_damage_min,
			"boss_damage_max": maxf(boss_damage_min + 1.0, boss_damage_max),
			"boss_keep_distance": 22.0 + float(boss_index) * 5.0,
			"boss_chase_distance": 400.0 + float(tier) * 20.0 + float(boss_index) * 10.0,
			"depth": 1.0,
			"hp_mult": 0.5 + float(tier) * 0.83 + float(boss_index) * 0.5,
			"speed_mult": float(boss_role.get("speed_mult", 1.05 + float(tier) * 0.05)),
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

	var collision_rects: Array[Rect2] = []
	if MAP_CUSTOM_COLLIDERS.has(_active_map_id):
		var custom_rects: Array = MAP_CUSTOM_COLLIDERS[_active_map_id] as Array
		for rect_value in custom_rects:
			if rect_value is Rect2:
				collision_rects.append(rect_value as Rect2)
	else:
		collision_rects = get_active_zone_rects()

	for zone_rect in collision_rects:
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
	var rx := rect.position.x
	var ry := rect.position.y
	var rw := rect.size.x
	var rh := rect.size.y

	# === BÓNG ĐỔ TÒA NHÀ ===
	draw_rect(Rect2(rx + 12, ry + 12, rw, rh), Color(0, 0, 0, 0.55), true)

	# === THÂN TƯỜNG — 3 LỚP ĐỘ SÂU ===
	draw_rect(rect, wall_color, true)
	draw_rect(Rect2(rx, ry, rw, rh * 0.36), wall_color.darkened(0.18), true)
	draw_rect(Rect2(rx, ry + rh * 0.73, rw, rh * 0.27), wall_color.darkened(0.30), true)

	# === KẾT CẤU GẠCH NGANG — hàng lệch nhau ===
	var brick_h  := 13.0
	var brick_w  := 50.0
	var brick_y  := ry
	var brick_row := 0
	while brick_y < ry + rh:
		var offset := 0.0 if brick_row % 2 == 0 else brick_w * 0.5
		var bkx := rx + offset
		while bkx < rx + rw:
			var bkw := minf(brick_w - 3.0, rx + rw - bkx)
			if bkw > 4.0:
				draw_rect(Rect2(bkx, brick_y, bkw, brick_h - 2), Color(wall_color.r, wall_color.g * 0.88, wall_color.b * 0.82, 0.20), false, 0.8)
			bkx += brick_w
		brick_y  += brick_h
		brick_row += 1

	# === CORNICE / VIỀN TRÊN DƯỚI ===
	draw_rect(Rect2(rx - 4, ry, rw + 8, 9), wall_color.darkened(0.48), true)
	draw_rect(Rect2(rx, ry, rw, 16), wall_color.darkened(0.32), true)
	draw_rect(Rect2(rx, ry + rh - 14, rw, 14), wall_color.darkened(0.44), true)

	# === VẾT Ố NƯỚC — nước mưa chảy dọc ===
	for si in 3:
		var sx := rx + rw * (0.16 + float(si) * 0.30)
		draw_rect(Rect2(sx,     ry + rh * 0.38, 5, rh * 0.34), Color(0.04, 0.04, 0.03, 0.22), true)
		draw_rect(Rect2(sx + 2, ry + rh * 0.43, 2, rh * 0.26), Color(0.06, 0.05, 0.04, 0.16), true)

	# === CỬA CUỐN TẦNG TRỆT (shutter/grate) ===
	var shutter_cnt := maxi(1, int(rw / 170.0))
	for sh in shutter_cnt:
		var shx := rx + 18.0 + float(sh) * (rw - 36.0) / float(shutter_cnt)
		var shy := ry + rh - 98.0
		var shw := minf(115.0, (rw - 36.0) / float(shutter_cnt) - 12.0)
		draw_rect(Rect2(shx - 4, shy - 4, shw + 8, 102), Color(0.07, 0.07, 0.09), true)
		for sl in 6:
			var sly := shy + float(sl) * 14.0
			var scol := Color(0.30, 0.30, 0.33) if sl % 2 == 0 else Color(0.22, 0.22, 0.26)
			draw_rect(Rect2(shx, sly, shw, 12), scol, true)
			draw_line(Vector2(shx, sly + 11), Vector2(shx + shw, sly + 11), Color(0.12, 0.12, 0.14), 1.5)
		# Khóa cửa
		draw_circle(Vector2(shx + shw * 0.5, shy + 86), 5.0, Color(0.48, 0.44, 0.36))
		draw_circle(Vector2(shx + shw * 0.5, shy + 86), 2.5, Color(0.14, 0.14, 0.14))
	# === ĐƯỜNG ỐNG NƯỚC (2 ống) ===
	var p1x := rx + rw * 0.14
	draw_rect(Rect2(p1x, ry, 8, rh), Color(0.22, 0.25, 0.27), true)
	draw_rect(Rect2(p1x + 2, ry, 3, rh), Color(0.30, 0.34, 0.36), true)
	for pi in int(rh / 55.0) + 1:
		draw_rect(Rect2(p1x - 4, ry + float(pi) * 55.0 + 10, 16, 6), Color(0.11, 0.11, 0.13), true)
	var p2x := rx + rw * 0.87
	draw_rect(Rect2(p2x, ry, 5, rh * 0.62), Color(0.24, 0.22, 0.20), true)
	draw_rect(Rect2(p2x + 1, ry, 2, rh * 0.62), Color(0.30, 0.27, 0.23), true)

	# === CÁP ĐIỆN CHẰNG CHỊT ===
	draw_line(Vector2(rx, ry + rh * 0.09), Vector2(rx + rw, ry + rh * 0.15), Color(0.07, 0.07, 0.07), 3.5)
	draw_line(Vector2(rx, ry + rh * 0.12), Vector2(rx + rw, ry + rh * 0.10), Color(0.07, 0.07, 0.07), 2.5)
	draw_line(Vector2(rx, ry + rh * 0.14), Vector2(rx + rw, ry + rh * 0.13), Color(0.09, 0.09, 0.09), 1.5)

	# === CỬA SỔ — 2 TẦNG ===
	var cols := maxi(2, int(rw / 96.0))
	for row in 2:
		var wy_row := ry + rh * (0.22 + float(row) * 0.31)
		for c in cols:
			var cwx := rx + 38.0 + float(c) * ((rw - 50.0) / float(cols))
			# Hào quang ngoài
			draw_rect(Rect2(cwx - 10, wy_row - 10, 50, 58), Color(accent.r, accent.g, accent.b, 0.08), true)
			# Khung bê tông
			draw_rect(Rect2(cwx - 5, wy_row - 5, 38, 46), wall_color.darkened(0.42), true)
			# Chớp cửa sổ (3 lá)
			for sl in 3:
				var slim_y := wy_row + float(sl) * 10.0
				draw_rect(Rect2(cwx,      slim_y, 14, 8), Color(0.44, 0.40, 0.32), true)
				draw_rect(Rect2(cwx + 16, slim_y, 14, 8), Color(0.44, 0.40, 0.32), true)
				draw_line(Vector2(cwx,      slim_y + 7), Vector2(cwx + 14,      slim_y + 7), Color(0.24, 0.20, 0.16), 1.0)
				draw_line(Vector2(cwx + 16, slim_y + 7), Vector2(cwx + 30, slim_y + 7), Color(0.24, 0.20, 0.16), 1.0)
			# Ánh neon rò qua chớp (cửa hé)
			if c % 2 == row % 2:
				for sl in 3:
					var slim_y := wy_row + float(sl) * 10.0 + 6
					draw_rect(Rect2(cwx,      slim_y, 14, 2), Color(accent.r, accent.g, accent.b, 0.65), true)
					draw_rect(Rect2(cwx + 16, slim_y, 14, 2), Color(accent.r, accent.g, accent.b, 0.65), true)
			# Viền cửa sổ
			draw_rect(Rect2(cwx - 5, wy_row - 5, 38, 46), Color(0.07, 0.07, 0.09), false, 2.0)

	# === BAN CÔNG TẦNG 2 ===
	var bal_y := ry + rh * 0.42
	draw_rect(Rect2(rx + rw * 0.28, bal_y, rw * 0.46, 8), wall_color.darkened(0.52), true)
	draw_rect(Rect2(rx + rw * 0.26, bal_y, rw * 0.50, 5), Color(0.48, 0.44, 0.38), true)
	var rail_x0 := rx + rw * 0.28
	var rail_w  := rw * 0.46
	var bar_cnt := int(rail_w / 13.0)
	for bi in bar_cnt + 1:
		var bar_x := rail_x0 + float(bi) * (rail_w / float(bar_cnt))
		draw_rect(Rect2(bar_x, bal_y + 5, 3, 26), Color(0.40, 0.36, 0.30), true)
	draw_rect(Rect2(rail_x0, bal_y + 28, rail_w, 4), Color(0.42, 0.38, 0.32), true)

	# === DÂY PHƠI ĐỒ ===
	var lry := ry + rh * 0.17
	draw_line(Vector2(rx + rw * 0.08, lry), Vector2(rx + rw * 0.76, lry + 8), Color(0.20, 0.20, 0.20), 2.0)
	for li in 5:
		var lox := rx + rw * (0.12 + float(li) * 0.12)
		var loy := lry + float(li % 3) * 3.0
		var lc  := Color(0.68 + float(li % 3) * 0.10, 0.30 + float(li % 2) * 0.38, 0.24 + float(li % 4) * 0.16)
		draw_rect(Rect2(lox,     loy + 4, 12, 16), lc, true)
		draw_rect(Rect2(lox - 4, loy + 4,  4, 10), lc.darkened(0.20), true)
		draw_rect(Rect2(lox + 12, loy + 4, 4, 10), lc.darkened(0.20), true)
		draw_rect(Rect2(lox + 3, loy + 2,  6,  4), lc.lightened(0.22), true)

	# === CỤC LẠNH ĐIỀU HÒA ===
	var acx := rx + rw * 0.68
	var acy := ry + rh * 0.36
	draw_rect(Rect2(acx + 6, acy + 6, 50, 38), Color(0, 0, 0, 0.55), true)
	draw_rect(Rect2(acx, acy, 50, 38), Color(0.62, 0.66, 0.70), true)
	draw_rect(Rect2(acx, acy, 50,  8), Color(0.52, 0.56, 0.60), true)
	draw_rect(Rect2(acx, acy, 50, 38), Color(0.11, 0.11, 0.11), false, 1.5)
	draw_circle(Vector2(acx + 17, acy + 24), 13.0, Color(0.17, 0.17, 0.17))
	draw_circle(Vector2(acx + 17, acy + 24),  9.0, Color(0.23, 0.23, 0.25))
	draw_circle(Vector2(acx + 17, acy + 24),  4.0, Color(0.32, 0.32, 0.34))
	for fi in 4:
		var fa := float(fi) * PI * 0.5
		draw_line(Vector2(acx + 17, acy + 24), Vector2(acx + 17 + cos(fa) * 9, acy + 24 + sin(fa) * 9), Color(0.30, 0.30, 0.32), 2.0)
	for gi in 4:
		draw_line(Vector2(acx + 32 + float(gi) * 5, acy + 10), Vector2(acx + 32 + float(gi) * 5, acy + 32), Color(0.17, 0.17, 0.19), 1.5)
	draw_circle(Vector2(acx + 43, acy + 34), 2.5, Color(0.0, 0.88, 0.18, 0.90))

	# === GRAFFITI NEON (layer sáng + tối) ===
	var gx := rx + rw * 0.42
	var gy := ry + rh * 0.73
	draw_circle(Vector2(gx + 22, gy + 10), 42.0, Color(accent.r, accent.g, accent.b, 0.11))
	# Shadow spray
	draw_line(Vector2(gx,      gy + 2), Vector2(gx + 28,   gy - 10), accent.darkened(0.40), 6.5)
	draw_line(Vector2(gx + 6,  gy - 8), Vector2(gx + 22,   gy + 18), accent.darkened(0.30), 5.5)
	draw_line(Vector2(gx + 14, gy + 4), Vector2(gx + 44,   gy + 8),  accent.darkened(0.30), 4.5)
	# Neon bright spray trên
	draw_line(Vector2(gx,      gy + 2), Vector2(gx + 28,   gy - 10), accent, 3.5)
	draw_line(Vector2(gx + 6,  gy - 8), Vector2(gx + 22,   gy + 18), accent.lightened(0.25), 2.5)
	draw_line(Vector2(gx + 14, gy + 4), Vector2(gx + 44,   gy + 8),  accent.lightened(0.45), 1.8)
	draw_line(Vector2(gx + 24, gy - 4), Vector2(gx + 36,  gy - 16),  accent, 3.0)
	draw_circle(Vector2(gx + 50, gy),     5.0, accent.lightened(0.30))
	draw_circle(Vector2(gx + 50, gy),     2.5, Color(1, 1, 1, 0.80))

	# === BẢNG HIỆU NHỎ TREO TƯỜNG ===
	var sx := rx + rw * 0.52
	var sy := ry + rh * 0.09
	var sw := minf(66.0, rw * 0.38)
	draw_rect(Rect2(sx + 4, sy + 4, sw, 22), Color(0, 0, 0, 0.50), true)
	draw_rect(Rect2(sx, sy, sw, 22), Color(0.05, 0.04, 0.05), true)
	draw_rect(Rect2(sx, sy, sw, 22), accent, false, 2.0)
	draw_rect(Rect2(sx - 4, sy - 4, sw + 8, 30), Color(accent.r, accent.g, accent.b, 0.17), true)
	for di in 3:
		var dcx := sx + 12.0 + float(di) * 16.0
		draw_circle(Vector2(dcx, sy + 11), 6.0, accent.lightened(0.40))
		draw_circle(Vector2(dcx, sy + 11), 3.5, Color(1, 1, 1, 0.75))

	# === VIỀN NGOÀI TÒA NHÀ ===
	draw_rect(rect, wall_color.lightened(0.15), false, 1.5)


func _draw_khu_tu_tri_facade(rect: Rect2, wall_color: Color, accent: Color, facade_type: String) -> void:
	_draw_alley_wall(rect, wall_color, accent)

	var rx := rect.position.x
	var ry := rect.position.y
	var rw := rect.size.x
	var rh := rect.size.y

	match facade_type:
		"eatery_house":
			draw_rect(Rect2(rx + rw * 0.06, ry + 30, rw * 0.88, 18), Color(0.72, 0.42, 0.18), true)
			draw_rect(Rect2(rx + rw * 0.08, ry + 48, rw * 0.84, 34), Color(0.92, 0.58, 0.26), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.17, ry + 71), "COM TAM", HORIZONTAL_ALIGNMENT_LEFT, -1, 24, Color(1.0, 0.96, 0.84))
			draw_rect(Rect2(rx + rw * 0.68, ry + 96, 32, 170), Color(0.58, 0.78, 0.28), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.70, ry + 140), "TRA", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.14, 0.18, 0.08))
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.70, ry + 170), "DA", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(0.14, 0.18, 0.08))
			for wx in [rx + 56, rx + 164, rx + 272]:
				draw_rect(Rect2(wx, ry + 170, 42, 54), Color(0.2, 0.13, 0.1), true)
				draw_rect(Rect2(wx + 5, ry + 175, 14, 18), Color(0.95, 0.78, 0.54, 0.75), true)
				draw_rect(Rect2(wx + 23, ry + 175, 14, 18), Color(0.95, 0.78, 0.54, 0.75), true)
				draw_rect(Rect2(wx + 5, ry + 198, 14, 18), Color(0.72, 0.34, 0.22, 0.88), true)
				draw_rect(Rect2(wx + 23, ry + 198, 14, 18), Color(0.72, 0.34, 0.22, 0.88), true)

		"karaoke_tower":
			draw_rect(Rect2(rx + rw * 0.76, ry + 24, 42, rh * 0.46), Color(0.24, 0.72, 0.82), true)
			draw_rect(Rect2(rx + rw * 0.75, ry + 16, 54, 10), Color(0.52, 0.94, 1.0), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.79, ry + 68), "K", HORIZONTAL_ALIGNMENT_LEFT, -1, 32, Color(0.98, 0.99, 1.0))
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.79, ry + 106), "T", HORIZONTAL_ALIGNMENT_LEFT, -1, 32, Color(0.98, 0.99, 1.0))
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.79, ry + 144), "V", HORIZONTAL_ALIGNMENT_LEFT, -1, 32, Color(0.98, 0.99, 1.0))
			draw_rect(Rect2(rx + 54, ry + 84, rw * 0.34, rh * 0.46), Color(0.14, 0.12, 0.2), true)
			draw_rect(Rect2(rx + 60, ry + 90, rw * 0.30, rh * 0.42), Color(0.18, 0.26, 0.34), true)
			for gy in [ry + 110, ry + 154, ry + 198]:
				draw_rect(Rect2(rx + 70, gy, rw * 0.22, 18), Color(0.56, 0.92, 1.0, 0.36), true)
			draw_rect(Rect2(rx + 88, ry + rh - 108, rw * 0.42, 28), Color(0.42, 0.12, 0.26), true)
			draw_rect(Rect2(rx + 88, ry + rh - 80, rw * 0.42, 18), Color(0.88, 0.22, 0.48), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + 122, ry + rh - 88), "LOUNGE 88", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.9, 0.96))

		"pawn_shop":
			draw_rect(Rect2(rx + rw * 0.74, ry + 18, 44, rh * 0.48), Color(0.96, 0.74, 0.22), true)
			for i in range(3):
				draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.775, ry + 62 + float(i) * 36.0), ["CAM", "DO", "24H"][i], HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(0.28, 0.18, 0.06))
			draw_rect(Rect2(rx + 58, ry + 112, rw * 0.34, 26), Color(0.54, 0.4, 0.14), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + 82, ry + 130), "SUA XE", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.95, 0.82))
			draw_rect(Rect2(rx + 38, ry + rh - 126, 128, 112), Color(0.08, 0.08, 0.1), true)
			for sy in range(7):
				draw_rect(Rect2(rx + 42, ry + rh - 120 + float(sy) * 14.0, 120, 10), Color(0.36, 0.36, 0.4) if sy % 2 == 0 else Color(0.28, 0.28, 0.32), true)
			draw_rect(Rect2(rx + 208, ry + rh - 146, 54, 132), Color(0.16, 0.12, 0.12), true)
			draw_rect(Rect2(rx + 216, ry + rh - 136, 38, 54), Color(0.22, 0.16, 0.14), true)
			draw_rect(Rect2(rx + 222, ry + rh - 128, 10, 18), Color(0.94, 0.8, 0.58, 0.65), true)
			draw_rect(Rect2(rx + 238, ry + rh - 128, 10, 18), Color(0.94, 0.8, 0.58, 0.65), true)

		"boss_club":
			draw_rect(Rect2(rx + 54, ry + 34, rw * 0.54, 30), Color(0.58, 0.12, 0.22), true)
			draw_rect(Rect2(rx + 54, ry + 64, rw * 0.54, 14), Color(0.96, 0.28, 0.42), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + 90, ry + 57), "NIGHT BOSS", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.9, 0.96))
			draw_circle(Vector2(rx + rw * 0.79, ry + 44), 16.0, Color(0.96, 0.72, 0.22))
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.77, ry + 50), "B", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.18, 0.12, 0.06))
			draw_rect(Rect2(rx + 92, ry + 124, rw * 0.48, rh * 0.36), Color(0.12, 0.08, 0.12), true)
			draw_rect(Rect2(rx + 104, ry + 136, rw * 0.38, rh * 0.26), Color(0.18, 0.1, 0.16), true)
			draw_rect(Rect2(rx + 122, ry + rh - 150, rw * 0.22, 140), Color(0.22, 0.08, 0.12), true)
			draw_rect(Rect2(rx + 130, ry + rh - 142, rw * 0.16, 114), Color(0.44, 0.08, 0.14), true)
			for sy in [ry + 178, ry + 242]:
				draw_rect(Rect2(rx + 58, sy, 44, 54), Color(0.16, 0.12, 0.12), true)
				draw_rect(Rect2(rx + 302, sy, 44, 54), Color(0.16, 0.12, 0.12), true)
			draw_rect(Rect2(rx + 124, ry + rh - 166, rw * 0.18, 10), Color(0.98, 0.18, 0.26, 0.55), true)

		"hostel_block":
			draw_rect(Rect2(rx + 24, ry + 40, rw * 0.32, 22), Color(0.6, 0.32, 0.18), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + 42, ry + 56), "NHA TRO", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, Color(1.0, 0.92, 0.82))
			for col in range(3):
				var wx := rx + 52.0 + float(col) * 90.0
				for row in range(2):
					var wy := ry + 136.0 + float(row) * 130.0
					draw_rect(Rect2(wx, wy, 40, 60), Color(0.18, 0.12, 0.1), true)
					draw_rect(Rect2(wx + 4, wy + 4, 14, 20), Color(0.96, 0.82, 0.58, 0.72), true)
					draw_rect(Rect2(wx + 22, wy + 4, 14, 20), Color(0.96, 0.82, 0.58, 0.72), true)
			draw_line(Vector2(rx + 40, ry + 94), Vector2(rx + rw - 50, ry + 102), Color(0.18, 0.18, 0.18), 2.0)

		"garage_row":
			draw_rect(Rect2(rx + 34, ry + 120, rw * 0.56, 28), Color(0.46, 0.34, 0.14), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + 54, ry + 139), "SUA XE DEM", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.95, 0.82))
			for bay in range(2):
				var bx := rx + 42.0 + float(bay) * 140.0
				draw_rect(Rect2(bx, ry + rh - 132, 118, 118), Color(0.08, 0.08, 0.1), true)
				for sl in range(7):
					draw_rect(Rect2(bx + 4, ry + rh - 126 + float(sl) * 14.0, 110, 10), Color(0.34, 0.34, 0.38) if sl % 2 == 0 else Color(0.26, 0.26, 0.30), true)
			draw_rect(Rect2(rx + rw * 0.72, ry + 60, 36, 126), Color(0.96, 0.68, 0.18), true)

		"tattoo_bar":
			draw_rect(Rect2(rx + 38, ry + 46, rw * 0.48, 24), Color(0.32, 0.1, 0.2), true)
			draw_rect(Rect2(rx + 38, ry + 70, rw * 0.48, 12), Color(0.82, 0.2, 0.42), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + 72, ry + 63), "TATTOO", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.9, 0.96))
			draw_circle(Vector2(rx + rw * 0.72, ry + rh * 0.58), 44.0, Color(accent.r, accent.g, accent.b, 0.12))
			draw_line(Vector2(rx + rw * 0.64, ry + rh * 0.60), Vector2(rx + rw * 0.77, ry + rh * 0.53), accent, 5.0)
			draw_line(Vector2(rx + rw * 0.66, ry + rh * 0.54), Vector2(rx + rw * 0.74, ry + rh * 0.66), accent.lightened(0.25), 4.0)
			for wx in [rx + 56, rx + 144, rx + 232, rx + 320]:
				draw_rect(Rect2(wx, ry + 166, 44, 58), Color(0.16, 0.12, 0.12), true)
				draw_rect(Rect2(wx + 6, ry + 174, 14, 20), Color(accent.r, accent.g, accent.b, 0.62), true)
				draw_rect(Rect2(wx + 24, ry + 174, 14, 20), Color(0.92, 0.84, 0.62, 0.7), true)

		"boss_office":
			draw_rect(Rect2(rx + rw * 0.68, ry + 24, 40, rh * 0.38), Color(0.28, 0.1, 0.14), true)
			draw_rect(Rect2(rx + rw * 0.12, ry + 48, rw * 0.42, 24), Color(0.54, 0.12, 0.2), true)
			draw_rect(Rect2(rx + rw * 0.12, ry + 72, rw * 0.42, 12), Color(0.96, 0.3, 0.42), true)
			draw_string(ThemeDB.fallback_font, Vector2(rx + rw * 0.20, ry + 66), "THU PHI", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.9, 0.96))
			for row in range(2):
				for col in range(4):
					var wx := rx + 46.0 + float(col) * 82.0
					var wy := ry + 144.0 + float(row) * 126.0
					draw_rect(Rect2(wx, wy, 40, 54), Color(0.18, 0.12, 0.14), true)
					draw_rect(Rect2(wx + 5, wy + 6, 13, 18), Color(0.94, 0.82, 0.6, 0.72), true)
					draw_rect(Rect2(wx + 22, wy + 6, 13, 18), Color(accent.r, accent.g, accent.b, 0.58), true)
			draw_rect(Rect2(rx + rw * 0.60, ry + rh - 156, rw * 0.18, 142), Color(0.18, 0.08, 0.12), true)
			draw_rect(Rect2(rx + rw * 0.63, ry + rh - 150, rw * 0.12, 112), Color(0.3, 0.1, 0.16), true)


func _draw_khu_tu_tri_cluster_sprites() -> void:
	for entry in _KHU_TU_TRI_CLUSTER_TEXTURES:
		if !(entry is Dictionary):
			continue
		var texture_path: String = String((entry as Dictionary).get("path", ""))
		var draw_rect_value: Variant = (entry as Dictionary).get("rect", Rect2())
		if texture_path.is_empty() or !(draw_rect_value is Rect2):
			continue
		var tex: Texture2D = _get_prop_tex(texture_path)
		if tex == null:
			continue
		var target_rect: Rect2 = draw_rect_value as Rect2
		draw_texture_rect(tex, target_rect, false, Color(1.0, 1.0, 1.0, 0.98))


func _draw_khu_tu_tri_vehicle_sprites() -> void:
	for entry in _KHU_TU_TRI_VEHICLE_TEXTURES:
		if !(entry is Dictionary):
			continue
		var texture_path: String = String((entry as Dictionary).get("path", ""))
		var draw_rect_value: Variant = (entry as Dictionary).get("rect", Rect2())
		if texture_path.is_empty() or !(draw_rect_value is Rect2):
			continue
		var tex: Texture2D = _get_prop_tex(texture_path)
		if tex == null:
			continue
		draw_texture_rect(tex, draw_rect_value as Rect2, false, Color.WHITE)

func _draw_vietnam_tube_houses_background() -> void:
	# Dãy nhà ống (Background) với các hẻm nhỏ xen kẽ
	var current_x := -100.0
	var base_y := 710.0
	
	for i in range(16):
		var b_w := 140.0 + (i * 13 % 7) * 20.0
		var floors := 2 + (i % 3)
		var h := floors * 180.0
		var b_x := current_x
		if b_x > world_size.x: break
		
		# 1. Vẽ "Hẻm nhỏ" (Alley gap) trước khi vẽ nhà tiếp theo
		if i > 0 and i % 3 == 0:
			var gap_w := 40.0 + (i % 2) * 30.0
			var gap_rect := Rect2(b_x, base_y - 600, gap_w, 600)
			# Bóng tối hẻm
			draw_rect(gap_rect, Color(0.1, 0.08, 0.1), true)
			# Chi tiết tường bên hông
			draw_rect(Rect2(b_x, base_y - 600, 5, 600), Color(0, 0, 0, 0.3), true)
			draw_rect(Rect2(b_x + gap_w - 5, base_y - 600, 5, 600), Color(0, 0, 0, 0.3), true)
			# Dây điện chạy vào hẻm
			for j in range(3):
				draw_line(Vector2(b_x, base_y - 500 + j*100), Vector2(b_x + gap_w, base_y - 480 + j*100), Color(0.02, 0.02, 0.02), 1.5)
			current_x += gap_w
			b_x = current_x

		# 2. Vẽ nhà ống
		# 2. Vẽ nhà ống - Tông màu trầm/cũ kỹ (Nighttime)
		var colors: Array[Color] = [Color(0.24, 0.22, 0.20), Color(0.18, 0.2, 0.18), Color(0.25, 0.25, 0.22), Color(0.2, 0.22, 0.24), Color(0.22, 0.18, 0.16)]
		var col: Color = colors[i % colors.size()]
		var b_rect := Rect2(b_x, base_y - h, b_w, h)
		draw_rect(b_rect, col, true)
		draw_rect(b_rect, col.darkened(0.5), false, 1.5)
		
		# Weathering: Vết rêu/ố nước
		draw_rect(Rect2(b_x, base_y - h, 8, h * 0.4), Color(0, 0, 0, 0.15), true)
		draw_rect(Rect2(b_x + b_w - 8, base_y - h + 20, 8, h * 0.3), Color(0, 0, 0, 0.1), true)
		
		for f in range(floors):
			var fy := base_y - (f + 1) * 180.0
			if f > 0:
				var win_rect := Rect2(b_x + 25, fy + 40, b_w - 50, 80)
				# Ánh đèn hắt ra từ cửa sổ (Bật đèn ban đêm)
				var light_col := Color(0.95, 0.85, 0.5, 0.8) if (i + f) % 2 == 0 else Color(0.1, 0.1, 0.15)
				draw_rect(win_rect, light_col, true)
				if light_col.a > 0.5:
					draw_rect(win_rect, Color(light_col.r, light_col.g, light_col.b, 0.15), false, 6.0) # Glow
				draw_rect(win_rect, Color(0.3, 0.3, 0.35), false, 2.0)
				# Lan can hoa văn sắt
				draw_rect(Rect2(b_x + 15, fy + 110, b_w - 30, 30), Color(0.15, 0.15, 0.18), true)
			else:
				var door_rect := Rect2(b_x + 10, fy + 60, b_w - 20, 120)
				if i % 2 == 0: # Cửa cuốn
					draw_rect(door_rect, Color(0.75, 0.75, 0.8), true)
					for dy in range(int(door_rect.position.y) + 6, int(door_rect.end.y), 8):
						draw_line(Vector2(door_rect.position.x, dy), Vector2(door_rect.end.x, dy), Color(0.5, 0.5, 0.55), 1.0)
				else: # Cửa sắt 4 cánh (Đã đổi màu để tránh trùng với vỉa hè)
					draw_rect(door_rect, Color(0.1, 0.1, 0.12), true)
					for dx in range(int(door_rect.position.x), int(door_rect.end.x) + 1, int(door_rect.size.x / 4)):
						draw_line(Vector2(dx, door_rect.position.y), Vector2(dx, door_rect.end.y), Color(0.35, 0.35, 0.4), 1.5)

		# Cục nóng điều hoà (AC unit) bên hông
		if i % 3 == 0:
			_draw_ac_unit(Vector2(b_x + b_w - 20, base_y - 240))
		
		# Biển quảng cáo (Tiếng Việt)
		if i % 3 == 0:
			var shop_names := ["PHO GIA TRUYEN", "TAP HOA CORNER", "SUA XE OTO", "CAFE MUOI", "COM BINH DAN"]
			var name_str: String = shop_names[i % shop_names.size()]
			var sign_col := Color(0.8, 0.2, 0.1) if i % 2 == 0 else Color(0.1, 0.4, 0.2)
			_draw_alley_sign(Rect2(b_x + 10, base_y - 200, b_w - 20, 30), sign_col, name_str, Color.WHITE)

		current_x += b_w

func _draw_vietnam_foreground_bases() -> void:
	# Rút ngắn tiền cảnh để không lấn lòng đường (y=1250)
	var body_start_y := 1250.0 
	var current_x := -50.0
	var style_idx := 0
	
	while current_x < world_size.x + 150:
		var b_w := 300.0 + (style_idx % 3) * 60.0
		var b_x := current_x
		var type := style_idx % 3 # 3 style khác nhau
		
		# 1. Thân nhà & Màu sắc (Muted/Darkened for Night)
		var colors: Array[Color] = [Color(0.24, 0.22, 0.26), Color(0.18, 0.22, 0.24), Color(0.22, 0.16, 0.14)]
		var col: Color = colors[type]
		var wall_h := world_size.y - body_start_y
		draw_rect(Rect2(b_x, body_start_y, b_w, wall_h), col, true)
		draw_rect(Rect2(b_x, body_start_y, b_w, wall_h), col.darkened(0.5), false, 2.0)
		
		match type:
			0: # Kiểu hiện đại (Cafe/Bar)
				# Kính lớn hắt sáng xanh mờ
				draw_rect(Rect2(b_x + 20, body_start_y + 30, b_w - 40, 80), Color(0.1, 0.2, 0.4, 0.8), true) 
				draw_rect(Rect2(b_x + 20, body_start_y + 30, b_w - 40, 80), Color(0.6, 0.8, 1.0, 0.3), false, 1.5)
				_draw_alley_sign(Rect2(b_x + 50, body_start_y - 20, b_w - 100, 35), Color(0.05, 0.05, 0.1), "CYBER BAR", Color.CYAN)
			1: # Kiểu cũ (Tầng trệt nhà ống)
				for wx in range(3):
					draw_rect(Rect2(b_x + 40 + wx*100, body_start_y + 40, 60, 70), Color(0.04, 0.04, 0.06), true) # Cửa sổ tối
					draw_rect(Rect2(b_x + 40 + wx*100, body_start_y + 40, 60, 70), Color(0.3, 0.3, 0.35), false, 2.0)
				_draw_alley_sign(Rect2(b_x + 60, body_start_y - 30, b_w - 120, 30), Color(0.4, 0.1, 0.1), "SUA XE OTO", Color.WHITE)
			2: # Kiểu nhà phố VN (Cửa cuốn / Mái hiên lớn)
				var awning_y := body_start_y + 10.0
				draw_rect(Rect2(b_x - 10, awning_y, b_w + 20, 100), Color(0.1, 0.2, 0.35), true) # Mái tôn xanh tối
				for l in range(0, int(b_w + 20), 12):
					draw_line(Vector2(b_x - 10 + l, awning_y), Vector2(b_x - 10 + l, awning_y + 100), Color(0.05, 0.1, 0.2), 1.0)
				_draw_hanging_sign(Vector2(b_x + b_w - 20, body_start_y + 50), style_idx)

		current_x += b_w + 80.0
		style_idx += 1

func _draw_vn_pole_with_junction_box(pos: Vector2) -> void:
	# Cột điện bê tông ly tâm
	var pole_w := 14.0
	var pole_h := 600.0
	draw_rect(Rect2(pos.x - pole_w/2, pos.y - pole_h, pole_w, pole_h), Color(0.7, 0.7, 0.72), true)
	# Xà sứ (Cross-arms)
	draw_rect(Rect2(pos.x - 40, pos.y - pole_h + 40, 80, 10), Color(0.3, 0.3, 0.3), true)
	draw_rect(Rect2(pos.x - 35, pos.y - pole_h + 80, 70, 8), Color(0.3, 0.3, 0.35), true)
	# Hộp công tơ (Junction/meter box)
	draw_rect(Rect2(pos.x - 12, pos.y - 120, 24, 40), Color(0.2, 0.2, 0.22), true)
	# Quảng cáo khoan cắt bê tông
	draw_string(ThemeDB.fallback_font, pos + Vector2(10, -150), "0912...", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0,0,0,0.6))

func _draw_parked_motorbikes(pos: Vector2) -> void:
	for i in range(3):
		var mx := pos.x + i * 45
		var my := pos.y
		# Sprite xe máy tượng trưng
		draw_rect(Rect2(mx, my - 30, 35, 20), Color(0.1, 0.3, 0.7) if i % 2 == 0 else Color(0.7, 0.1, 0.1), true)
		draw_circle(Vector2(mx + 5, my - 5), 8.0, Color.BLACK)
		draw_circle(Vector2(mx + 30, my - 5), 8.0, Color.BLACK)

func _draw_sidewalk_furniture(pos: Vector2) -> void:
	# Bàn nhựa xanh/đỏ đặc trưng
	var table_col := Color(0.1, 0.4, 0.8) # Xanh dương
	draw_rect(Rect2(pos.x, pos.y, 30, 20), table_col, true)
	draw_rect(Rect2(pos.x, pos.y, 30, 20), Color(0,0,0,0.3), false, 1.0)
	# Ghế nhựa xung quanh
	var chair_col := Color(0.8, 0.1, 0.1) # Đỏ
	for i in range(3):
		var cp := pos + Vector2(i * 12 - 10, 22)
		draw_rect(Rect2(cp.x, cp.y, 8, 8), chair_col, true)

func _draw_clothes_line(pos: Vector2, width: float) -> void:
	var from := pos - Vector2(width/2, 0)
	var to := pos + Vector2(width/2, 0)
	draw_line(from, to, Color(0.2, 0.2, 0.2), 1.0)
	for i in range(3):
		var cp := from.lerp(to, (i + 1) / 4.0)
		var c_col := Color(randf(), randf(), randf()).lightened(0.3)
		draw_rect(Rect2(cp.x - 10, cp.y + 2, 20, 30), c_col, true)

func _draw_stainless_water_tank(pos: Vector2) -> void:
	# Bồn nước inox trụ ngang
	draw_rect(Rect2(pos.x - 20, pos.y - 12, 40, 24), Color(0.85, 0.85, 0.9), true)
	draw_rect(Rect2(pos.x - 20, pos.y - 12, 40, 24), Color(0.5, 0.5, 0.55), false, 1.0)
	# Giá đỡ bồn nước
	draw_line(Vector2(pos.x - 18, pos.y + 12), Vector2(pos.x - 18, pos.y + 20), Color(0.3, 0.3, 0.3), 2.0)
	draw_line(Vector2(pos.x + 18, pos.y + 12), Vector2(pos.x + 18, pos.y + 20), Color(0.3, 0.3, 0.3), 2.0)

func _draw_ac_unit(pos: Vector2) -> void:
	# Cục nóng điều hòa
	draw_rect(Rect2(pos.x - 25, pos.y - 15, 50, 30), Color(0.9, 0.9, 0.9), true)
	draw_rect(Rect2(pos.x - 25, pos.y - 15, 50, 30), Color(0.6, 0.6, 0.6), false, 1.0)
	draw_circle(pos + Vector2(10, 0), 10.0, Color(0.7, 0.7, 0.7), false, 1.5) # Quạt

func _draw_hanging_sign(pos: Vector2, seed_val: int) -> void:
	# Biển vẫy chì ra hẻm
	draw_line(pos, pos + Vector2(20, 0), Color(0.2, 0.2, 0.2), 2.0)
	var sign_rect := Rect2(pos.x + 20, pos.y - 15, 40, 30)
	draw_rect(sign_rect, Color.YELLOW if seed_val % 3 == 0 else Color.WHITE, true)
	draw_rect(sign_rect, Color.BLACK, false, 1.0)
	draw_string(ThemeDB.fallback_font, sign_rect.position + Vector2(5, 20), "HOT", HORIZONTAL_ALIGNMENT_LEFT, -1, 10, Color.RED)

func _draw_supercar(pos: Vector2, color: Color, neon_col: Color, flip: bool) -> void:
	# High-end supercar design (low profile, aggressive look)
	var dir := 1.0 if !flip else -1.0
	var cw := 220.0
	var ch := 65.0

	# 1. UNDERGLOW / SHADOW
	var glow_rect := Rect2(pos.x - cw*0.42, pos.y - 2, cw*0.84, 12)
	draw_rect(glow_rect, Color(neon_col.r, neon_col.g, neon_col.b, 0.5), true)
	draw_rect(Rect2(pos.x - cw*0.48, pos.y, cw*0.96, 6), Color(neon_col.r, neon_col.g, neon_col.b, 0.25), true)

	# 2. CAR BODY (AERODYNAMIC PROFILE)
	var base_color = color
	var dark_color = color.darkened(0.4)
	var light_color = color.lightened(0.3)

	var points = PackedVector2Array([
		pos + Vector2(-cw*0.48 * dir, 0),             # Front bumper
		pos + Vector2(-cw*0.45 * dir, -ch*0.25),      # Front nose
		pos + Vector2(-cw*0.25 * dir, -ch*0.35),      # Hood
		pos + Vector2(-cw*0.05 * dir, -ch*0.85),      # Windshield base
		pos + Vector2(cw*0.25 * dir, -ch*0.9),        # Roof
		pos + Vector2(cw*0.45 * dir, -ch*0.45),       # Rear window
		pos + Vector2(cw*0.50 * dir, -ch*0.35),       # Rear tail
		pos + Vector2(cw*0.48 * dir, -ch*0.1),        # Rear bumper
		pos + Vector2(cw*0.45 * dir, 0),              # Rear undercarriage
	])
	draw_colored_polygon(points, base_color)
	draw_polyline(points, dark_color, 2.0)

	# Body highlights
	var highlight_pts = PackedVector2Array([
		pos + Vector2(-cw*0.45 * dir, -ch*0.25),
		pos + Vector2(-cw*0.25 * dir, -ch*0.35),
		pos + Vector2(-cw*0.05 * dir, -ch*0.85),
		pos + Vector2(cw*0.25 * dir, -ch*0.9),
		pos + Vector2(cw*0.10 * dir, -ch*0.82),
		pos + Vector2(-cw*0.08 * dir, -ch*0.75),
		pos + Vector2(-cw*0.28 * dir, -ch*0.30),
	])
	draw_colored_polygon(highlight_pts, light_color)

	# 3. WINDOWS AND GLASS
	var glass_col = Color(0.05, 0.05, 0.08, 0.95)
	var glass_highlight = Color(0.8, 0.9, 1.0, 0.15)

	var front_glass = PackedVector2Array([
		pos + Vector2(-cw*0.20 * dir, -ch*0.38),
		pos + Vector2(-cw*0.04 * dir, -ch*0.82),
		pos + Vector2(cw*0.10 * dir, -ch*0.86),
		pos + Vector2(cw*0.12 * dir, -ch*0.42),
	])
	draw_colored_polygon(front_glass, glass_col)

	var glass_refl = PackedVector2Array([
		pos + Vector2(-cw*0.02 * dir, -ch*0.82),
		pos + Vector2(cw*0.08 * dir, -ch*0.85),
		pos + Vector2(cw*0.05 * dir, -ch*0.65),
		pos + Vector2(-cw*0.05 * dir, -ch*0.60),
	])
	draw_colored_polygon(glass_refl, glass_highlight)

	var rear_glass = PackedVector2Array([
		pos + Vector2(cw*0.15 * dir, -ch*0.42),
		pos + Vector2(cw*0.13 * dir, -ch*0.86),
		pos + Vector2(cw*0.23 * dir, -ch*0.88),
		pos + Vector2(cw*0.35 * dir, -ch*0.42),
	])
	draw_colored_polygon(rear_glass, glass_col)

	# 4. DOOR DETAILS AND TRIM
	draw_line(pos + Vector2(cw*0.14 * dir, -ch*0.40), pos + Vector2(cw*0.14 * dir, -ch*0.15), dark_color, 1.5)
	draw_line(pos + Vector2(-cw*0.25 * dir, -ch*0.40), pos + Vector2(-cw*0.25 * dir, -ch*0.15), dark_color, 1.5)
	draw_line(pos + Vector2(0 * dir, -ch*0.28), pos + Vector2(cw*0.05 * dir, -ch*0.28), color.lightened(0.5), 2.0)

	# 5. LIGHTS
	var head_color = Color(1.0, 0.95, 0.8)
	var headlight = PackedVector2Array([
		pos + Vector2(-cw*0.47 * dir, -ch*0.15),
		pos + Vector2(-cw*0.42 * dir, -ch*0.23),
		pos + Vector2(-cw*0.35 * dir, -ch*0.25),
		pos + Vector2(-cw*0.40 * dir, -ch*0.12),
	])
	draw_colored_polygon(headlight, head_color)


	# Taillights
	var tail_color = Color(1.0, 0.1, 0.2)
	var tail_light = PackedVector2Array([
		pos + Vector2(cw*0.49 * dir, -ch*0.32),
		pos + Vector2(cw*0.46 * dir, -ch*0.35),
		pos + Vector2(cw*0.42 * dir, -ch*0.35),
		pos + Vector2(cw*0.48 * dir, -ch*0.28),
	])
	draw_colored_polygon(tail_light, tail_color)

	# 6. WHEELS AND RIMS (Deep-set wheel wells)
	draw_circle(pos + Vector2(-cw*0.3 * dir, 0), 23.0, Color(0.01, 0.01, 0.02))
	draw_circle(pos + Vector2(cw*0.3 * dir, 0), 23.0, Color(0.01, 0.01, 0.02))

	for wx in [-cw*0.3, cw*0.3]:
		var wheel_pos := pos + Vector2(wx * dir, 2)
		draw_circle(wheel_pos, 20.0, Color(0.1, 0.1, 0.12))  # Tire
		draw_circle(wheel_pos, 15.0, Color(0.7, 0.7, 0.75))  # Outer rim
		draw_circle(wheel_pos, 11.0, Color(0.2, 0.2, 0.25))  # Inner hub
		for i in range(5):
			var angle = i * PI * 2.0 / 5.0
			var offset1 = Vector2(cos(angle), sin(angle)) * 6.0
			var offset2 = Vector2(cos(angle), sin(angle)) * 14.0
			draw_line(wheel_pos + offset1, wheel_pos + offset2, Color(0.8, 0.8, 0.85), 2.5)


func _draw_supercar_cover(pos: Vector2, flip: bool, cloth_tint: Color = Color(0.22, 0.24, 0.28)) -> void:
	# Matte cloth cover for parked supercar (non-plastic look).
	var dir := 1.0 if !flip else -1.0
	var cover := PackedVector2Array([
		pos + Vector2(-104.0 * dir, -4.0),
		pos + Vector2(-94.0 * dir, -18.0),
		pos + Vector2(-72.0 * dir, -32.0),
		pos + Vector2(-38.0 * dir, -56.0),
		pos + Vector2(-8.0 * dir, -66.0),
		pos + Vector2(30.0 * dir, -62.0),
		pos + Vector2(64.0 * dir, -44.0),
		pos + Vector2(88.0 * dir, -28.0),
		pos + Vector2(98.0 * dir, -12.0),
		pos + Vector2(94.0 * dir, 2.0),
		pos + Vector2(60.0 * dir, 8.0),
		pos + Vector2(26.0 * dir, 10.0),
		pos + Vector2(-18.0 * dir, 10.0),
		pos + Vector2(-56.0 * dir, 8.0),
		pos + Vector2(-88.0 * dir, 4.0)
	])
	var base_col := cloth_tint
	var fold_col := cloth_tint.lightened(0.18)
	var deep_col := cloth_tint.darkened(0.25)

	# Grounded shadow under the fabric.
	draw_rect(Rect2(pos.x - 94.0, pos.y + 3.0, 188.0, 12.0), Color(0, 0, 0, 0.2), true)
	draw_circle(Vector2(pos.x - 94.0, pos.y + 9.0), 6.0, Color(0, 0, 0, 0.2))
	draw_circle(Vector2(pos.x + 94.0, pos.y + 9.0), 6.0, Color(0, 0, 0, 0.2))

	# Main cloth silhouette.
	draw_colored_polygon(cover, base_col)
	draw_polyline(cover, deep_col, 1.6, true)

	# Broad folds along the body.
	var fold_offsets: Array[float] = [-68.0, -36.0, -8.0, 22.0, 50.0, 78.0]
	for fx in fold_offsets:
		var x: float = fx * dir
		var x_end: float = x + 8.0 * dir
		draw_line(pos + Vector2(x, -48.0), pos + Vector2(x_end, 8.0), Color(fold_col.r, fold_col.g, fold_col.b, 0.32), 1.6)

	# Hem and tie straps near wheel zones.
	draw_line(pos + Vector2(-92.0 * dir, 4.0), pos + Vector2(94.0 * dir, 4.0), Color(0.08, 0.09, 0.1, 0.45), 1.2)
	var tie_offsets: Array[float] = [-62.0, 60.0]
	for tx in tie_offsets:
		var x2: float = tx * dir
		var x2_end: float = x2 + 4.0 * dir
		draw_line(pos + Vector2(x2, 5.0), pos + Vector2(x2_end, 14.0), Color(0.08, 0.08, 0.09, 0.55), 1.3)

	# Soft dust and wear on cloth to avoid plastic look.
	_draw_soft_splotch(pos + Vector2(-26.0 * dir, -34.0), 22.0, Color(1, 1, 1, 0.06))
	_draw_soft_splotch(pos + Vector2(30.0 * dir, -26.0), 18.0, Color(0, 0, 0, 0.08))

func _draw_street_food_cart(pos: Vector2) -> void:
	# Xe đẩy hàng rong (Bánh mì, cá viên chiên...)
	draw_rect(Rect2(pos.x - 25, pos.y - 40, 50, 40), Color(0.9, 0.9, 0.95), true)
	draw_rect(Rect2(pos.x - 25, pos.y - 40, 50, 10), Color(0.8, 0.2, 0.2), true) # Mái xe
	draw_rect(Rect2(pos.x - 25, pos.y - 40, 50, 40), Color(0.1, 0.1, 0.1), false, 1.5)
	# Bánh xe
	draw_circle(pos + Vector2(-15, 0), 5.0, Color(0.1, 0.1, 0.1))
	draw_circle(pos + Vector2(15, 0), 5.0, Color(0.1, 0.1, 0.1))
	# Tủ kính
	draw_rect(Rect2(pos.x - 20, pos.y - 32, 40, 18), Color(0.7, 0.9, 1.0, 0.3), true)

func _draw_trash_bags(pos: Vector2) -> void:
	# Túi rác đen (ít hơn)
	for i in range(1):
		draw_circle(pos, 6.0, Color(0.1, 0.1, 0.1))
		draw_circle(pos + Vector2(1, -4), 3.0, Color(0.1, 0.1, 0.1))

func _draw_vn_pole(pos: Vector2) -> void:
	# Cốt bê tông vuông đặc trưng
	var pole_w := 14.0
	var pole_h := 550.0
	var pole_rect := Rect2(pos.x - pole_w/2, pos.y - pole_h, pole_w, pole_h)
	draw_rect(pole_rect, Color(0.7, 0.7, 0.7), true)
	draw_rect(pole_rect, Color(0.4, 0.4, 0.4), false, 1.0)
	
	# "Khoan Cắt Bê Tông" posters (White rectangles with text-like scribbles)
	draw_rect(Rect2(pos.x - 6, pos.y - 120, 12, 20), Color(0.95, 0.95, 0.95), true)
	draw_line(Vector2(pos.x - 4, pos.y - 115), Vector2(pos.x + 4, pos.y - 110), Color(0.2, 0.2, 0.2), 0.5)
	
	# Các thanh ngang (Cross-arms) treo sứ
	for i in range(3):
		var cy := pos.y - pole_h + 30 + i * 40
		draw_rect(Rect2(pos.x - 35, cy, 70, 8), Color(0.3, 0.3, 0.3), true)
		draw_circle(Vector2(pos.x - 30, cy + 4), 5.0, Color(0.9, 0.9, 0.9))
		draw_circle(Vector2(pos.x + 30, cy + 4), 5.0, Color(0.9, 0.9, 0.9))
	
	# Hộp điện gỉ sét
	var box_rect := Rect2(pos.x - 12, pos.y - 200, 24, 34)
	draw_rect(box_rect, Color(0.45, 0.38, 0.32), true)
	draw_rect(box_rect, Color(0.2, 0.2, 0.22), false, 1.0)
	
	# Dây điện quấn quanh thân cột
	for i in range(8):
		var wy := pos.y - 220 + i * 5
		draw_arc(Vector2(pos.x, wy), 10.0, 0, PI, 8, Color(0.05, 0.05, 0.05), 1.2)

func _draw_wire_bundle(from: Vector2, to: Vector2, color: Color) -> void:
	# Vẽ một bó dây gồm nhiều sợi chằng chịt
	var count := 4
	for i in range(count):
		var offset_y := (i - count/2.0) * 4.0
		var sag := 15.0 + i * 3.0
		_draw_sagging_wire(from.x, to.x, from.y + offset_y, sag, color)

func _draw_sagging_wire(from_x: float, to_x: float, y: float, sag: float, color: Color) -> void:
	var segments: int = 12
	var last_point: Vector2 = Vector2(from_x, y)
	var step_width: float = (to_x - from_x) / float(segments)
	for segment in range(1, segments + 1):
		var nx: float = from_x + float(segment) * step_width
		var t: float = float(segment) / float(segments)
		var ny: float = y + sin(t * PI) * sag
		var next_point: Vector2 = Vector2(nx, ny)
		draw_line(last_point, next_point, color, 2.0)
		last_point = next_point


func _draw_alley_sign(rect: Rect2, body_color: Color, text: String, text_color: Color) -> void:
	draw_rect(Rect2(rect.position + Vector2(5, 5), rect.size), Color(0, 0, 0, 0.18), true)
	draw_rect(rect, body_color, true)
	draw_rect(rect, body_color.darkened(0.18), false, 2.0)
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(0, rect.size.y * 0.68), text, HORIZONTAL_ALIGNMENT_CENTER, rect.size.x, 18, text_color)


func _draw_potted_plant(position: Vector2, scale: float, pot_color: Color, leaf_color: Color) -> void:
	var pot_rect := Rect2(position.x - 11.0 * scale, position.y - 10.0 * scale, 22.0 * scale, 14.0 * scale)
	draw_rect(pot_rect, pot_color, true)
	draw_rect(Rect2(pot_rect.position.x - 2.0 * scale, pot_rect.position.y - 4.0 * scale, pot_rect.size.x + 4.0 * scale, 5.0 * scale), pot_color.lightened(0.12), true)
	for offset in [Vector2(-8, -16), Vector2(0, -22), Vector2(8, -16), Vector2(-4, -28), Vector2(4, -30)]:
		draw_circle(position + offset * scale, 7.0 * scale, leaf_color)


func _draw_parked_scooter(position: Vector2, body_color: Color, seat_color: Color, facing: float = 1.0) -> void:
	draw_circle(position + Vector2(-16.0 * facing, 0), 8.0, Color(0.14, 0.14, 0.16))
	draw_circle(position + Vector2(18.0 * facing, 0), 8.0, Color(0.14, 0.14, 0.16))
	draw_circle(position + Vector2(-16.0 * facing, 0), 3.0, Color(0.72, 0.72, 0.74))
	draw_circle(position + Vector2(18.0 * facing, 0), 3.0, Color(0.72, 0.72, 0.74))
	draw_line(position + Vector2(-8.0 * facing, -8), position + Vector2(12.0 * facing, -8), body_color, 5.0)
	draw_line(position + Vector2(8.0 * facing, -8), position + Vector2(20.0 * facing, -22), body_color.darkened(0.08), 4.0)
	draw_line(position + Vector2(20.0 * facing, -22), position + Vector2(26.0 * facing, -30), Color(0.22, 0.22, 0.24), 2.5)
	draw_rect(Rect2(position.x - 2.0 * facing - 12.0, position.y - 16.0, 24.0, 7.0), seat_color, true)
	draw_rect(Rect2(position.x - 22.0 * facing - 10.0, position.y - 12.0, 16.0, 7.0), Color(0.76, 0.78, 0.82), true)
	draw_line(position + Vector2(-3.0 * facing, -6), position + Vector2(-3.0 * facing, 10), Color(0.24, 0.24, 0.24), 2.0)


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
	# Nền bảng mờ, tự nới theo độ dài chuỗi để chữ không bị lệch
	var text_w := maxf(112.0, 28.0 + float(text.length()) * 12.0)
	var text_h := 36.0
	var bg_rect := Rect2(center_x - text_w*0.5, y_top + 22, text_w, text_h)
	draw_rect(bg_rect, Color(0.05, 0.05, 0.05, 0.8), true)
	draw_rect(bg_rect, col, false, 2.0)
	
	# Halo chữ
	draw_string(ThemeDB.fallback_font, Vector2(bg_rect.position.x, y_top + 48), text,
			HORIZONTAL_ALIGNMENT_CENTER, text_w, 22, Color(col.r, col.g, col.b, 0.4))
	# Chữ chính
	draw_string(ThemeDB.fallback_font, Vector2(bg_rect.position.x, y_top + 48), text,
			HORIZONTAL_ALIGNMENT_CENTER, text_w, 22, col.lightened(0.5))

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

## Vẽ xe nâng (forklift) công nghiệp
func _draw_forklift(rect: Rect2, body_color: Color) -> void:
	# Thân xe chính
	draw_rect(rect, body_color, true)
	# Đối trọng phía sau (màu đậm hơn)
	draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x * 0.3, rect.size.y), body_color.darkened(0.2), true)
	# Khung bảo vệ (roll cage)
	draw_rect(Rect2(rect.position.x + rect.size.x * 0.2, rect.position.y + 2, rect.size.x * 0.5, rect.size.y - 4), Color(0.1, 0.1, 0.1, 0.4), false, 1.5)
	# Cổng nâng (mast) ở phía trước
	var mast_x := rect.position.x + rect.size.x * 0.8
	draw_rect(Rect2(mast_x, rect.position.y - 2, 6, rect.size.y + 4), Color(0.15, 0.15, 0.15), true)
	# Càng nâng (forks)
	draw_line(Vector2(mast_x + 6, rect.position.y + 8), Vector2(mast_x + 24, rect.position.y + 8), Color(0.2, 0.2, 0.2), 2.0)
	draw_line(Vector2(mast_x + 6, rect.end.y - 8), Vector2(mast_x + 24, rect.end.y - 8), Color(0.2, 0.2, 0.2), 2.0)
	# Bánh xe
	draw_circle(Vector2(rect.position.x + 15, rect.end.y), 4.0, Color(0.05, 0.05, 0.05))
	draw_circle(Vector2(rect.end.x - 15, rect.end.y), 4.0, Color(0.05, 0.05, 0.05))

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
	_draw_detailed_road(Rect2(0, y_road, world_size.x, road_h), road_col, lane_col, lamp_col)
	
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


func _draw_soft_panel(rect: Rect2, fill_col: Color, border_col: Color, radius: float = 10.0, shadow_alpha: float = 0.28) -> void:
	var r: float = minf(radius, minf(rect.size.x, rect.size.y) * 0.45)
	if r < 1.0:
		draw_rect(Rect2(rect.position + Vector2(3, 3), rect.size), Color(0.03, 0.02, 0.02, shadow_alpha), true)
		draw_rect(rect, fill_col, true)
		draw_rect(rect, border_col, false, 1.4)
		return

	var x := rect.position.x
	var y := rect.position.y
	var w := rect.size.x
	var h := rect.size.y

	# shadow
	var s := Vector2(3, 3)
	draw_rect(Rect2(x + r + s.x, y + s.y, w - 2.0 * r, h), Color(0.03, 0.02, 0.02, shadow_alpha), true)
	draw_rect(Rect2(x + s.x, y + r + s.y, w, h - 2.0 * r), Color(0.03, 0.02, 0.02, shadow_alpha), true)
	draw_circle(Vector2(x + r + s.x, y + r + s.y), r, Color(0.03, 0.02, 0.02, shadow_alpha))
	draw_circle(Vector2(x + w - r + s.x, y + r + s.y), r, Color(0.03, 0.02, 0.02, shadow_alpha))
	draw_circle(Vector2(x + r + s.x, y + h - r + s.y), r, Color(0.03, 0.02, 0.02, shadow_alpha))
	draw_circle(Vector2(x + w - r + s.x, y + h - r + s.y), r, Color(0.03, 0.02, 0.02, shadow_alpha))

	# fill
	draw_rect(Rect2(x + r, y, w - 2.0 * r, h), fill_col, true)
	draw_rect(Rect2(x, y + r, w, h - 2.0 * r), fill_col, true)
	draw_circle(Vector2(x + r, y + r), r, fill_col)
	draw_circle(Vector2(x + w - r, y + r), r, fill_col)
	draw_circle(Vector2(x + r, y + h - r), r, fill_col)
	draw_circle(Vector2(x + w - r, y + h - r), r, fill_col)

	# border
	draw_line(Vector2(x + r, y), Vector2(x + w - r, y), border_col, 1.4)
	draw_line(Vector2(x + r, y + h), Vector2(x + w - r, y + h), border_col, 1.4)
	draw_line(Vector2(x, y + r), Vector2(x, y + h - r), border_col, 1.4)
	draw_line(Vector2(x + w, y + r), Vector2(x + w, y + h - r), border_col, 1.4)
	draw_arc(Vector2(x + r, y + r), r, PI, PI * 1.5, 10, border_col, 1.4)
	draw_arc(Vector2(x + w - r, y + r), r, PI * 1.5, TAU, 10, border_col, 1.4)
	draw_arc(Vector2(x + r, y + h - r), r, PI * 0.5, PI, 10, border_col, 1.4)
	draw_arc(Vector2(x + w - r, y + h - r), r, 0.0, PI * 0.5, 10, border_col, 1.4)


## Sàn thảm casino chân thật — lưới ô đỏ thẫm có đường kẻ vàng
func _draw_song_bai_carpet(rect: Rect2) -> void:
	draw_rect(rect, Color(0.19, 0.07, 0.1), true)
	var step := 44.0
	var row_i := 0
	var ry := rect.position.y
	while ry < rect.end.y:
		if row_i % 2 == 0:
			draw_rect(Rect2(rect.position.x, ry, rect.size.x, step * 0.5), Color(0.24, 0.09, 0.13, 0.28), true)
		var rx := rect.position.x
		while rx < rect.end.x:
			draw_rect(Rect2(rx, ry, 1.5, step), Color(0.42, 0.16, 0.2, 0.16), true)
			rx += step
		row_i += 1
		ry += step
	var hy := rect.position.y
	while hy < rect.end.y:
		draw_line(Vector2(rect.position.x, hy), Vector2(rect.end.x, hy), Color(0.52, 0.36, 0.14, 0.11), 1.0)
		hy += step


## Bàn roulette đầy đủ — bánh xe, lưới số, chip
func _draw_song_bai_roulette_table(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(6, 7), rect.size), Color(0, 0, 0, 0.32), true)
	_draw_soft_panel(rect, Color(0.28, 0.16, 0.08), Color(0.56, 0.4, 0.18), 10.0, 0.0)
	var felt := Rect2(rect.position + Vector2(8, 7), rect.size - Vector2(16, 14))
	draw_rect(felt, Color(0.1, 0.32, 0.16), true)
	draw_rect(felt, Color(0.22, 0.54, 0.28, 0.55), false, 1.5)
	var w_cx := felt.position.x + 50.0
	var w_cy := felt.position.y + felt.size.y * 0.5
	draw_circle(Vector2(w_cx, w_cy), 34.0, Color(0.1, 0.06, 0.04))
	draw_arc(Vector2(w_cx, w_cy), 34.0, 0, TAU, 24, Color(0.58, 0.42, 0.18), 2.5)
	for seg in 16:
		var a0 := TAU * float(seg) / 16.0
		var a1 := TAU * float(seg + 1) / 16.0
		var sc := Color(0.12, 0.34, 0.18) if seg % 2 == 0 else Color(0.08, 0.06, 0.06)
		draw_arc(Vector2(w_cx, w_cy), 26.0, a0, a1, 4, sc, 11.0)
	draw_arc(Vector2(w_cx, w_cy), 14.0, 0, TAU, 18, Color(0.58, 0.42, 0.16), 2.0)
	draw_circle(Vector2(w_cx, w_cy), 6.0, Color(0.72, 0.58, 0.28))
	var gx := felt.position.x + 96.0
	var gw := felt.size.x - 104.0
	var gh := felt.size.y - 16.0
	var gy := felt.position.y + 8.0
	draw_rect(Rect2(gx - 14, gy, 14, gh), Color(0.08, 0.44, 0.16), true)
	draw_string(ThemeDB.fallback_font, Vector2(gx - 12, gy + gh * 0.6), "0", HORIZONTAL_ALIGNMENT_LEFT, -1, 11, Color(0.9, 0.9, 0.9))
	draw_rect(Rect2(gx, gy, gw, gh), Color(0.08, 0.26, 0.13), true)
	for col in 12:
		var lx2 := gx + float(col) * (gw / 12.0)
		draw_line(Vector2(lx2, gy), Vector2(lx2, gy + gh), Color(0.26, 0.56, 0.3, 0.7), 1.0)
	for row2 in 4:
		var ly := gy + float(row2) * (gh / 3.0)
		draw_line(Vector2(gx, ly), Vector2(gx + gw, ly), Color(0.26, 0.56, 0.3, 0.7), 1.0)
	_draw_casino_chip(Vector2(gx + gw * 0.28, gy + gh * 0.5), 8.0, Color(0.88, 0.22, 0.22), Color(1.0, 0.88, 0.78))
	_draw_casino_chip(Vector2(gx + gw * 0.62, gy + gh * 0.3), 8.0, Color(0.16, 0.38, 0.82), Color(0.78, 0.9, 1.0))
	# Table legs (2 pedestal legs visible below table)
	var leg_col := Color(0.26, 0.16, 0.07)
	var leg_col_l := Color(0.46, 0.3, 0.13)
	var leg_y := rect.end.y
	for lxr in [rect.position.x + 22.0, rect.end.x - 36.0]:
		draw_rect(Rect2(lxr, leg_y, 14, 26), leg_col, true)
		draw_rect(Rect2(lxr, leg_y, 14, 26), leg_col_l, false, 1.5)
		draw_line(Vector2(lxr + 4, leg_y + 2), Vector2(lxr + 4, leg_y + 22), Color(1, 1, 1, 0.08), 1.0)
		draw_rect(Rect2(lxr - 5, leg_y + 21, 24, 6), leg_col, true)
		draw_rect(Rect2(lxr - 5, leg_y + 21, 24, 6), leg_col_l, false, 1.0)


## Bàn blackjack — cung cược bán nguyệt, 5 vòng đặt chip
func _draw_song_bai_blackjack_table(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(5, 6), rect.size), Color(0, 0, 0, 0.28), true)
	_draw_soft_panel(rect, Color(0.28, 0.16, 0.08), Color(0.56, 0.4, 0.18), 10.0, 0.0)
	var felt := Rect2(rect.position + Vector2(8, 6), rect.size - Vector2(16, 12))
	draw_rect(felt, Color(0.1, 0.3, 0.15), true)
	draw_rect(felt, Color(0.2, 0.52, 0.26, 0.55), false, 1.5)
	var ac_x := felt.position.x + felt.size.x * 0.5
	draw_arc(Vector2(ac_x, felt.end.y), felt.size.x * 0.42, PI, TAU, 24, Color(0.3, 0.58, 0.34, 0.65), 2.0)
	for bi in 5:
		var bx2 := felt.position.x + 18.0 + float(bi) * (felt.size.x - 36.0) / 4.0
		draw_circle(Vector2(bx2, felt.end.y - 20.0), 9.0, Color(0.08, 0.22, 0.11))
		draw_arc(Vector2(bx2, felt.end.y - 20.0), 9.0, 0, TAU, 12, Color(0.52, 0.84, 0.56, 0.75), 1.5)
	_draw_casino_chip(Vector2(felt.position.x + felt.size.x * 0.4, felt.position.y + 22), 8.0, Color(0.86, 0.72, 0.18), Color(1.0, 0.95, 0.7))
	draw_string(ThemeDB.fallback_font, felt.position + Vector2(8, 26), "BLACKJACK", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0.38, 0.68, 0.44, 0.5))
	# Table pedestal legs
	var leg2_col := Color(0.26, 0.16, 0.07)
	var leg2_light := Color(0.46, 0.3, 0.13)
	var leg2_y := rect.end.y
	for lxb in [rect.position.x + 18.0, rect.end.x - 30.0]:
		draw_rect(Rect2(lxb, leg2_y, 12, 22), leg2_col, true)
		draw_rect(Rect2(lxb, leg2_y, 12, 22), leg2_light, false, 1.5)
		draw_line(Vector2(lxb + 3, leg2_y + 2), Vector2(lxb + 3, leg2_y + 18), Color(1, 1, 1, 0.07), 1.0)
		draw_rect(Rect2(lxb - 4, leg2_y + 18, 20, 5), leg2_col, true)
		draw_rect(Rect2(lxb - 4, leg2_y + 18, 20, 5), leg2_light, false, 1.0)


## Máy slot đứng — màn hình 3 ô, tay cần, nút bấm
func _draw_song_bai_slot_machine(pos: Vector2) -> void:
	var w := 52.0
	var h := 80.0
	draw_rect(Rect2(pos.x + 4, pos.y + 5, w, h), Color(0, 0, 0, 0.3), true)
	draw_rect(Rect2(pos.x, pos.y, w, h), Color(0.14, 0.08, 0.2), true)
	draw_rect(Rect2(pos.x, pos.y, w, h), Color(0.52, 0.32, 0.72), false, 1.5)
	draw_rect(Rect2(pos.x + 8, pos.y - 8, w - 16, 10), Color(0.2, 0.12, 0.28), true)
	draw_circle(Vector2(pos.x + w * 0.5, pos.y - 3), 4.0, Color(0.95, 0.8, 0.2, 0.9))
	draw_rect(Rect2(pos.x + 6, pos.y + 8, w - 12, 34), Color(0.04, 0.04, 0.1), true)
	draw_rect(Rect2(pos.x + 6, pos.y + 8, w - 12, 34), Color(0.44, 0.28, 0.66, 0.6), false, 1.0)
	var sym_cols: Array = [Color(0.9, 0.2, 0.2), Color(0.9, 0.8, 0.1), Color(0.2, 0.75, 0.35)]
	for si in 3:
		var sx2 := pos.x + 10.0 + float(si) * 11.0
		draw_rect(Rect2(sx2, pos.y + 12, 8, 22), (sym_cols[si] as Color).darkened(0.5), true)
		draw_circle(Vector2(sx2 + 4, pos.y + 23), 4.0, sym_cols[si] as Color)
	draw_line(Vector2(pos.x + w, pos.y + 22), Vector2(pos.x + w + 10, pos.y + 16), Color(0.6, 0.5, 0.5), 3.0)
	draw_circle(Vector2(pos.x + w + 10, pos.y + 15), 5.0, Color(0.9, 0.2, 0.2))
	for ni in 3:
		draw_circle(Vector2(pos.x + 12.0 + float(ni) * 14.0, pos.y + 52), 5.0, Color(0.7, 0.12, 0.18))
		draw_arc(Vector2(pos.x + 12.0 + float(ni) * 14.0, pos.y + 52), 5.0, 0, TAU, 8, Color(0.9, 0.22, 0.28), 1.0)
	draw_rect(Rect2(pos.x + 8, pos.y + h - 12, w - 16, 7), Color(0.08, 0.06, 0.12), true)
	draw_rect(Rect2(pos.x + 8, pos.y + h - 12, w - 16, 7), Color(0.4, 0.28, 0.6, 0.5), false, 1.0)


## Quầy thu ngân — thanh sắt, ô cửa sổ phục vụ, chip đặt sẵn
func _draw_song_bai_cash_cage(rect: Rect2) -> void:
	draw_rect(Rect2(rect.position + Vector2(6, 7), rect.size), Color(0, 0, 0, 0.35), true)
	_draw_soft_panel(rect, Color(0.18, 0.1, 0.13), Color(0.6, 0.46, 0.2), 6.0, 0.0)
	var sign_rect := Rect2(rect.position.x + 10, rect.position.y + 6, rect.size.x - 20, 26)
	draw_rect(sign_rect, Color(0.1, 0.06, 0.08), true)
	draw_string(ThemeDB.fallback_font, sign_rect.position + Vector2(sign_rect.size.x * 0.5 - 32, 17), "CASHIER", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.92, 0.76, 0.38))
	var bar_top := rect.position.y + 34.0
	var bar_bot := rect.end.y - 10.0
	var bx3 := rect.position.x + 12.0
	while bx3 < rect.end.x - 12.0:
		draw_line(Vector2(bx3, bar_top), Vector2(bx3, bar_bot), Color(0.54, 0.42, 0.2, 0.75), 2.0)
		bx3 += 14.0
	var win_w := rect.size.x * 0.38
	var win_rect := Rect2(rect.position.x + (rect.size.x - win_w) * 0.5, rect.end.y - 26, win_w, 18)
	draw_rect(win_rect, Color(0.08, 0.05, 0.07), true)
	draw_rect(win_rect, Color(0.6, 0.46, 0.2), false, 1.5)
	for ci in 4:
		_draw_casino_chip(Vector2(rect.position.x + 30.0 + float(ci) * 24.0, rect.end.y - 50.0), 7.0, Color(0.86, 0.72, 0.18), Color(1.0, 0.92, 0.6))


## Cột casino dát vàng — đầu cột, thân, chân
func _draw_song_bai_casino_column(x: float, y_top: float, height: float) -> void:
	var gold := Color(0.56, 0.42, 0.18)
	var lgold := Color(0.78, 0.62, 0.32)
	draw_rect(Rect2(x - 16.0, y_top - 20.0, 32.0, 22.0), Color(0.5, 0.36, 0.14), true)
	draw_rect(Rect2(x - 16.0, y_top - 20.0, 32.0, 22.0), lgold, false, 1.5)
	draw_arc(Vector2(x, y_top - 8.0), 14.0, PI, TAU, 12, lgold, 1.5)
	draw_rect(Rect2(x - 10.0, y_top, 20.0, height), Color(0.44, 0.32, 0.13), true)
	draw_rect(Rect2(x - 10.0, y_top, 20.0, height), gold, false, 1.5)
	draw_line(Vector2(x - 4, y_top + 10), Vector2(x - 4, y_top + height - 10), lgold, 2.0)
	draw_rect(Rect2(x - 16.0, y_top + height, 32.0, 16.0), Color(0.5, 0.36, 0.14), true)
	draw_rect(Rect2(x - 16.0, y_top + height, 32.0, 16.0), lgold, false, 1.5)


## Đèn chùm pha lê casino — 3 tầng vòng tròn bóng đèn
func _draw_song_bai_chandelier_fancy(pos: Vector2, radius: float) -> void:
	draw_rect(Rect2(pos.x - 2, pos.y - 60.0, 4, 48.0), Color(0.36, 0.26, 0.14), true)
	draw_circle(pos, radius * 0.25, Color(0.54, 0.4, 0.18))
	draw_arc(pos, radius * 0.25, 0, TAU, 20, Color(0.78, 0.62, 0.34), 2.0)
	for i in 10:
		var angle := TAU * float(i) / 10.0
		var bp := pos + Vector2(cos(angle), sin(angle)) * radius * 0.46
		draw_line(pos, Vector2(bp.x, pos.y + 12.0), Color(0.62, 0.48, 0.22, 0.5), 1.0)
		draw_circle(Vector2(bp.x, pos.y + 12.0), 3.5, Color(0.96, 0.9, 0.68))
		draw_circle(Vector2(bp.x, pos.y + 12.0), 6.0, Color(0.94, 0.84, 0.48, 0.28))
	for i in 18:
		var angle2 := TAU * float(i) / 18.0
		var bp2 := pos + Vector2(cos(angle2), sin(angle2)) * radius * 0.78
		draw_line(pos, Vector2(bp2.x, pos.y + 24.0), Color(0.58, 0.44, 0.2, 0.35), 1.0)
		draw_circle(Vector2(bp2.x, pos.y + 24.0), 2.8, Color(0.98, 0.92, 0.72))
		draw_circle(Vector2(bp2.x, pos.y + 24.0), 5.0, Color(0.96, 0.86, 0.52, 0.22))
	for i in 26:
		var angle3 := TAU * float(i) / 26.0
		var bp3 := pos + Vector2(cos(angle3), sin(angle3)) * radius
		draw_line(Vector2(bp3.x, pos.y + 14.0), Vector2(bp3.x, pos.y + 34.0), Color(0.56, 0.42, 0.18, 0.4), 1.0)
		draw_circle(Vector2(bp3.x, pos.y + 34.0), 2.2, Color(0.96, 0.88, 0.64))
	draw_circle(pos + Vector2(0, 20.0), radius * 0.8, Color(0.96, 0.84, 0.46, 0.06))
	draw_circle(pos + Vector2(0, 20.0), radius * 1.3, Color(0.94, 0.78, 0.38, 0.035))


## Dây nhung VIP — cọc vàng và dây võng đỏ thẫm
func _draw_song_bai_velvet_rope(from_x: float, to_x: float, y: float) -> void:
	for px2 in [from_x, from_x + (to_x - from_x) * 0.5, to_x]:
		draw_rect(Rect2(px2 - 3, y - 38, 6, 40), Color(0.56, 0.42, 0.18), true)
		draw_circle(Vector2(px2, y - 40), 7.0, Color(0.66, 0.5, 0.22))
		draw_arc(Vector2(px2, y - 40), 7.0, 0, TAU, 14, Color(0.88, 0.72, 0.38), 1.5)
	var step2 := 10.0
	var cur_x := from_x
	while cur_x < to_x:
		var t := (cur_x - from_x) / (to_x - from_x)
		var sag := sin(t * PI) * 10.0
		var t2 := minf((cur_x + step2 - from_x) / (to_x - from_x), 1.0)
		var sag2 := sin(t2 * PI) * 10.0
		draw_line(Vector2(cur_x, y - 36.0 + sag), Vector2(cur_x + step2, y - 36.0 + sag2), Color(0.65, 0.1, 0.28, 0.95), 3.0)
		cur_x += step2


## Ô panel tường trang trí — viền vàng, vòm trên, nội thất trầm
func _draw_song_bai_wall_panel(rect: Rect2) -> void:
	_draw_soft_panel(rect, Color(0.25, 0.11, 0.16), Color(0.58, 0.42, 0.2), 6.0, 0.2)
	var inner := Rect2(rect.position + Vector2(8, 8), rect.size - Vector2(16, 16))
	draw_rect(inner, Color(0.19, 0.08, 0.12), true)
	var arc_cx := inner.position.x + inner.size.x * 0.5
	draw_arc(Vector2(arc_cx, inner.position.y), inner.size.x * 0.4, PI, TAU, 16, Color(0.58, 0.42, 0.2, 0.55), 1.5)
	draw_rect(inner, Color(0.56, 0.4, 0.18, 0.2), false, 1.0)


func _draw_song_bai_bulb_sign(rect: Rect2, text: String, frame_col: Color, bulb_col: Color) -> void:
	_draw_soft_panel(rect, Color(0.13, 0.1, 0.09), frame_col, 9.0, 0.24)
	for bx in range(int(rect.position.x) + 10, int(rect.end.x) - 8, 20):
		draw_circle(Vector2(float(bx), rect.position.y + 4), 2.4, bulb_col)
		draw_circle(Vector2(float(bx), rect.end.y - 4), 2.4, bulb_col)
	for by in range(int(rect.position.y) + 12, int(rect.end.y) - 10, 18):
		draw_circle(Vector2(rect.position.x + 4, float(by)), 2.2, bulb_col)
		draw_circle(Vector2(rect.end.x - 4, float(by)), 2.2, bulb_col)
	draw_string(ThemeDB.fallback_font, rect.position + Vector2(12, rect.size.y * 0.68), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(0.95, 0.87, 0.68))


func _draw_song_bai_hanging_lamp(pos: Vector2, lamp_col: Color) -> void:
	draw_rect(Rect2(pos.x - 1, pos.y - 36, 2, 28), Color(0.2, 0.18, 0.16), true)
	draw_rect(Rect2(pos.x - 8, pos.y - 10, 16, 8), Color(0.4, 0.3, 0.2), true)
	draw_circle(pos + Vector2(0, -1), 7.0, lamp_col)
	draw_circle(pos + Vector2(0, -1), 15.0, Color(lamp_col.r, lamp_col.g, lamp_col.b, 0.2))


## Rèm nhung hai bên — nếp gấp lớn, dây buộc vàng, tua rua đáy
func _draw_song_bai_side_curtain(rect: Rect2, tie_y: float) -> void:
	var fabric := Color(0.46, 0.07, 0.15)
	var shade := Color(0.3, 0.04, 0.1)
	var highlight := Color(0.62, 0.12, 0.24)
	var gold := Color(0.74, 0.58, 0.24)
	draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, 8), Color(0.58, 0.42, 0.18), true)
	for fold in range(6):
		var fx := rect.position.x + float(fold) * rect.size.x / 6.0
		var fw := rect.size.x / 6.0
		var col := shade if fold % 2 == 0 else fabric
		draw_rect(Rect2(fx, rect.position.y + 8, fw, rect.size.y - 8), col, true)
		draw_line(Vector2(fx + fw * 0.75, rect.position.y + 12), Vector2(fx + fw * 0.75, rect.end.y - 22), highlight, 0.9)
	var tie := Rect2(rect.position.x + 6.0, tie_y, rect.size.x - 12.0, 10.0)
	draw_rect(tie, gold, true)
	draw_rect(tie, Color(0.9, 0.78, 0.4), false, 1.0)
	for knot_x in [tie.position.x + 6.0, tie.end.x - 6.0]:
		draw_circle(Vector2(knot_x, tie.position.y + 5.0), 4.0, Color(0.86, 0.7, 0.34))
		draw_line(Vector2(knot_x, tie.end.y), Vector2(knot_x, tie.end.y + 12.0), Color(0.78, 0.62, 0.26), 1.5)
	for fr in range(8):
		var fx2 := rect.position.x + 5.0 + float(fr) * (rect.size.x - 10.0) / 7.0
		draw_line(Vector2(fx2, rect.end.y - 2), Vector2(fx2, rect.end.y + 12), Color(0.74, 0.58, 0.22, 0.9), 1.4)
		draw_circle(Vector2(fx2, rect.end.y + 12), 1.8, Color(0.86, 0.7, 0.3))


## Máy game lounge — cabinet lớn hơn máy slot thường, có màn hình và marquee
func _draw_song_bai_arcade_machine(pos: Vector2, body_col: Color, glow_col: Color) -> void:
	var w := 62.0
	var h := 98.0
	draw_rect(Rect2(pos.x + 5, pos.y + 6, w, h), Color(0, 0, 0, 0.34), true)
	draw_rect(Rect2(pos.x, pos.y, w, h), body_col, true)
	draw_rect(Rect2(pos.x, pos.y, w, h), body_col.lightened(0.3), false, 1.4)
	draw_rect(Rect2(pos.x + 10, pos.y - 8, w - 20, 12), Color(0.14, 0.1, 0.18), true)
	draw_rect(Rect2(pos.x + 11, pos.y - 7, w - 22, 10), Color(glow_col.r, glow_col.g, glow_col.b, 0.42), true)
	draw_rect(Rect2(pos.x + 8, pos.y + 10, w - 16, 40), Color(0.04, 0.04, 0.08), true)
	draw_rect(Rect2(pos.x + 10, pos.y + 12, w - 20, 36), Color(glow_col.r, glow_col.g, glow_col.b, 0.22), true)
	for ix in range(3):
		draw_circle(Vector2(pos.x + 16.0 + float(ix) * 14.0, pos.y + 59.0), 4.0, Color(0.86, 0.18, 0.24))
	draw_rect(Rect2(pos.x + 12, pos.y + h - 14, w - 24, 8), Color(0.08, 0.06, 0.12), true)
	draw_rect(Rect2(pos.x + 12, pos.y + h - 14, w - 24, 8), Color(glow_col.r, glow_col.g, glow_col.b, 0.25), false, 1.0)


## Bàn lounge thấp ở khu dưới — bàn tròn + ghế đệm
func _draw_song_bai_lounge_table(center: Vector2) -> void:
	var wood := Color(0.42, 0.24, 0.12)
	var gold := Color(0.72, 0.56, 0.24)
	draw_circle(center + Vector2(0, 3), 34.0, Color(0, 0, 0, 0.24))
	draw_circle(center, 30.0, wood)
	draw_arc(center, 30.0, 0, TAU, 24, gold, 2.0)
	draw_circle(center, 18.0, Color(0.22, 0.12, 0.08))
	draw_rect(Rect2(center.x - 4, center.y + 26, 8, 24), Color(0.3, 0.18, 0.1), true)
	for ang in [PI * 0.15, PI * 0.85, PI * 1.15, PI * 1.85]:
		var seat := center + Vector2(cos(ang), sin(ang)) * 56.0
		draw_circle(seat, 12.0, Color(0.44, 0.1, 0.2))
		draw_arc(seat, 12.0, 0, TAU, 16, Color(0.76, 0.6, 0.28), 1.2)


## Tranh trang trí tường — khung vàng ornate, canvas tối với 3 họa tiết xoay vòng
func _draw_song_bai_wall_painting(pos: Vector2, w: float, h: float, variant: int) -> void:
	var gold  := Color(0.72, 0.54, 0.22)
	var lgold := Color(0.92, 0.76, 0.44)
	var dgold := Color(0.48, 0.34, 0.12)
	draw_rect(Rect2(pos.x + 5, pos.y + 5, w, h), Color(0, 0, 0, 0.5), true)
	draw_rect(Rect2(pos.x, pos.y, w, h), gold, true)
	draw_rect(Rect2(pos.x + 3, pos.y + 3, w - 6, h - 6), lgold, false, 1.5)
	draw_rect(Rect2(pos.x + 7, pos.y + 7, w - 14, h - 14), dgold, false, 2.0)
	for cpx in [pos.x + 2, pos.x + w - 10]:
		for cpy in [pos.y + 2, pos.y + h - 10]:
			draw_rect(Rect2(cpx, cpy, 8, 8), lgold, true)
			draw_rect(Rect2(cpx + 2, cpy + 2, 4, 4), Color(0.96, 0.82, 0.5), true)
	var mx := pos.x + w * 0.5
	var my := pos.y + h * 0.5
	draw_arc(Vector2(mx, pos.y + 2), 5.0, 0, TAU, 8, lgold, 1.5)
	draw_arc(Vector2(mx, pos.y + h - 2), 5.0, 0, TAU, 8, lgold, 1.5)
	draw_arc(Vector2(pos.x + 2, my), 5.0, 0, TAU, 8, lgold, 1.5)
	draw_arc(Vector2(pos.x + w - 2, my), 5.0, 0, TAU, 8, lgold, 1.5)
	var cv := Rect2(pos.x + 10, pos.y + 10, w - 20, h - 20)
	var cx := cv.position.x + cv.size.x * 0.5
	var cy := cv.position.y + cv.size.y * 0.5
	match variant % 3:
		0: # Hoa sen đỏ thẫm
			draw_rect(cv, Color(0.07, 0.04, 0.09), true)
			for gy in range(int(cv.position.y), int(cv.end.y), 3):
				var tt := float(gy - int(cv.position.y)) / cv.size.y
				var gc := Color(0.1 - tt * 0.04, 0.05 - tt * 0.02, 0.14 - tt * 0.06, 0.5)
				draw_line(Vector2(cv.position.x, gy), Vector2(cv.end.x, gy), gc, 1.0)
			for i in 8:
				var a := TAU * float(i) / 8.0
				var pr := cv.size.y * 0.3
				var tip := Vector2(cx, cy) + Vector2(cos(a), sin(a)) * pr
				draw_line(Vector2(cx, cy), tip, Color(0.72, 0.1, 0.28, 0.75), cv.size.y * 0.18)
				draw_circle(tip, cv.size.y * 0.05, Color(0.88, 0.22, 0.44, 0.6))
			draw_circle(Vector2(cx, cy), cv.size.y * 0.08, Color(0.96, 0.78, 0.22, 0.95))
			draw_circle(Vector2(cx, cy), cv.size.y * 0.04, Color(1.0, 0.95, 0.6))
			draw_line(Vector2(cx, cy + cv.size.y * 0.2), Vector2(cx, cv.end.y - 4), Color(0.32, 0.58, 0.22, 0.85), 2.5)
		1: # Rồng vàng silhouette
			draw_rect(cv, Color(0.06, 0.04, 0.1), true)
			for gy2 in range(int(cv.position.y), int(cv.end.y), 2):
				var t2 := float(gy2 - int(cv.position.y)) / cv.size.y
				var gc2 := Color(0.14 * (1.0 - t2), 0.06 * (1.0 - t2), 0.2 * (1.0 - t2), 0.55)
				draw_line(Vector2(cv.position.x, gy2), Vector2(cv.end.x, gy2), gc2, 1.0)
			var dxs := [0.12, 0.22, 0.34, 0.46, 0.58, 0.70, 0.82, 0.90]
			var dys := [0.72, 0.58, 0.46, 0.38, 0.36, 0.42, 0.54, 0.62]
			for di in dxs.size():
				var ddx := cv.position.x + cv.size.x * float(dxs[di])
				var ddy := cv.position.y + cv.size.y * float(dys[di])
				draw_circle(Vector2(ddx, ddy), cv.size.y * 0.075, Color(0.8, 0.6, 0.18, 0.9))
				draw_circle(Vector2(ddx, ddy), cv.size.y * 0.045, Color(0.96, 0.8, 0.38))
			var hx := cv.position.x + cv.size.x * 0.1
			var hy2 := cv.position.y + cv.size.y * 0.72
			draw_circle(Vector2(hx, hy2), cv.size.y * 0.1, Color(0.78, 0.56, 0.16))
			draw_circle(Vector2(hx - 4, hy2 - 4), 2.5, Color(0.06, 0.04, 0.08))
			for i2 in 4:
				var cwx := cv.position.x + cv.size.x * (0.1 + float(i2) * 0.26)
				draw_arc(Vector2(cwx, cv.position.y + 14), 10.0, PI, TAU, 8, Color(0.86, 0.74, 0.42, 0.28), 2.0)
		2: # Quân bài / lá bài casino
			draw_rect(cv, Color(0.08, 0.04, 0.07), true)
			for ii in 3:
				for jj in 4:
					var dpx := cv.position.x + 8 + float(ii) * cv.size.x / 3.0
					var dpy := cv.position.y + 8 + float(jj) * cv.size.y / 4.0
					draw_circle(Vector2(dpx, dpy), 3.0, Color(0.3, 0.08, 0.15, 0.35))
			var suit := PackedVector2Array([Vector2(cx, cy - cv.size.y * 0.28), Vector2(cx + cv.size.x * 0.2, cy), Vector2(cx, cy + cv.size.y * 0.22), Vector2(cx - cv.size.x * 0.2, cy)])
			draw_colored_polygon(suit, Color(0.82, 0.14, 0.22, 0.9))
			draw_polyline(suit, Color(0.96, 0.78, 0.36, 0.9), 1.5, false)
			draw_string(ThemeDB.fallback_font, Vector2(cv.position.x + 5, cv.position.y + 20), "A", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(0.92, 0.72, 0.3))
			draw_string(ThemeDB.fallback_font, Vector2(cv.end.x - 18, cv.end.y - 4), "A", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(0.92, 0.72, 0.3))
	draw_rect(Rect2(pos.x, pos.y, 3, h), Color(1, 1, 1, 0.14), true)
	draw_rect(Rect2(pos.x, pos.y, w, 3), Color(1, 1, 1, 0.14), true)
	draw_rect(Rect2(pos.x + w - 3, pos.y, 3, h), Color(0, 0, 0, 0.18), true)


## Quầy bar xa hoa — giá kệ, chai rượu, ly treo, mặt quầy cẩm thạch
func _draw_song_bai_bar_detailed(rect: Rect2) -> void:
	var wood  := Color(0.26, 0.14, 0.08)
	var woodl := Color(0.42, 0.26, 0.13)
	var gold  := Color(0.64, 0.48, 0.2)
	# Back wall
	draw_rect(rect, Color(0.1, 0.05, 0.08), true)
	var mir := Rect2(rect.position.x + 18, rect.position.y + 4, rect.size.x - 36, 58)
	draw_rect(mir, Color(0.14, 0.2, 0.3, 0.65), true)
	draw_rect(Rect2(mir.position + Vector2(3, 3), mir.size - Vector2(6, 6)), Color(0.55, 0.72, 0.88, 0.22), false, 1.0)
	draw_rect(mir, Color(gold.r, gold.g, gold.b, 0.55), false, 2.0)
	draw_line(Vector2(mir.position.x + 5, mir.position.y + 5), Vector2(mir.position.x + 5, mir.end.y - 5), Color(1, 1, 1, 0.18), 2.5)

	# Top shelf plank
	var sh1y := rect.position.y + 63.0
	draw_rect(Rect2(rect.position.x + 14, sh1y, rect.size.x - 28, 6), wood, true)
	draw_rect(Rect2(rect.position.x + 14, sh1y, rect.size.x - 28, 2), woodl, true)
	# Bottom shelf plank
	var sh2y := rect.position.y + 90.0
	draw_rect(Rect2(rect.position.x + 14, sh2y, rect.size.x - 28, 6), wood, true)
	draw_rect(Rect2(rect.position.x + 14, sh2y, rect.size.x - 28, 2), woodl, true)

	# Bottles on top shelf
	var bottle_colors: Array = [Color(0.1, 0.36, 0.18), Color(0.52, 0.22, 0.07), Color(0.07, 0.07, 0.22), Color(0.38, 0.07, 0.16), Color(0.36, 0.32, 0.06)]
	var nb := int((rect.size.x - 36) / 20.0)
	for i in nb:
		var bx := rect.position.x + 20.0 + float(i) * 20.0
		var bc: Color = bottle_colors[i % bottle_colors.size()] as Color
		draw_rect(Rect2(bx - 4, sh1y - 32, 8, 30), bc, true)
		draw_rect(Rect2(bx - 4, sh1y - 32, 8, 30), bc.lightened(0.28), false, 0.8)
		draw_rect(Rect2(bx - 2, sh1y - 42, 4, 13), bc, true)
		draw_rect(Rect2(bx - 3, sh1y - 45, 6, 5), bc.lightened(0.5), true)
		draw_rect(Rect2(bx - 3, sh1y - 26, 6, 12), Color(0.92, 0.88, 0.76, 0.75), true)
		draw_line(Vector2(bx - 1, sh1y - 40), Vector2(bx - 1, sh1y - 4), Color(1, 1, 1, 0.16), 1.0)

	# Hanging wine glasses from top shelf underside
	var ng := int((rect.size.x - 60) / 26.0)
	for i2 in ng:
		var gx := rect.position.x + 32.0 + float(i2) * 26.0
		var gy := sh2y + 6.0
		draw_arc(Vector2(gx, gy + 10), 8.0, 0, PI, 10, Color(0.78, 0.88, 0.98, 0.62), 1.5)
		draw_line(Vector2(gx, gy + 10), Vector2(gx, gy + 22), Color(0.76, 0.86, 0.96, 0.55), 1.0)
		draw_line(Vector2(gx - 4, gy + 22), Vector2(gx + 4, gy + 22), Color(0.76, 0.86, 0.96, 0.55), 1.5)

	# Counter top (marble finish)
	var ct_y := rect.end.y - 20.0
	draw_rect(Rect2(rect.position.x, ct_y, rect.size.x, 20), Color(0.22, 0.13, 0.17), true)
	draw_rect(Rect2(rect.position.x, ct_y, rect.size.x, 3), gold, true)
	for vx in range(int(rect.position.x) + 30, int(rect.end.x), 70):
		draw_line(Vector2(float(vx), ct_y + 3), Vector2(float(vx) + 14, ct_y + 20), Color(1, 1, 1, 0.07), 1.5)

	# Premium bar plaque (replace old neon style)
	var plaque := Rect2(rect.position.x + rect.size.x * 0.5 - 150.0, rect.position.y + 8.0, 300.0, 32.0)
	draw_rect(Rect2(plaque.position + Vector2(2, 2), plaque.size), Color(0, 0, 0, 0.32), true)
	draw_rect(plaque, Color(0.14, 0.08, 0.1), true)
	draw_rect(plaque, Color(0.68, 0.5, 0.22), false, 2.0)
	draw_rect(Rect2(plaque.position + Vector2(4, 4), plaque.size - Vector2(8, 8)), Color(0.9, 0.76, 0.42, 0.18), false, 1.0)
	draw_string(ThemeDB.fallback_font, Vector2(plaque.position.x + 26.0, plaque.position.y + 24.0), "LE ROYALE BAR", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color(0.95, 0.83, 0.52))
	draw_circle(Vector2(plaque.position.x + 14.0, plaque.position.y + 16.0), 4.0, Color(0.9, 0.74, 0.4, 0.9))
	draw_circle(Vector2(plaque.end.x - 14.0, plaque.position.y + 16.0), 4.0, Color(0.9, 0.74, 0.4, 0.9))

	# Bar stools (in front of counter)
	for i3 in range(7):
		var stool_x := rect.position.x + 24.0 + float(i3) * (rect.size.x - 48.0) / 6.0
		var stool_y := rect.end.y + 16.0
		draw_circle(Vector2(stool_x, stool_y), 15.0, Color(0.38, 0.1, 0.22))
		draw_arc(Vector2(stool_x, stool_y), 15.0, 0, TAU, 14, gold, 1.8)
		draw_circle(Vector2(stool_x, stool_y), 10.0, Color(0.48, 0.14, 0.28))
		draw_line(Vector2(stool_x, stool_y - 5), Vector2(stool_x, stool_y - 16), Color(0.44, 0.32, 0.14), 2.5)


# ────────────────────────────────────────────────────────────
# Hàm vẽ môi trường cho từng map ĐỊA BÀN BĂNG ĐẢNG
# ────────────────────────────────────────────────────────────
func _draw_map_environment(palette: Dictionary) -> void:
	match _active_map_id:

		# ══════════════════════════════════════════════════════
		# KHU TU TRI — hẻm sáng kiểu hub, nhà ống chen nhau và đồ đạc dân sinh
		# ══════════════════════════════════════════════════════
		"khu_tu_tri":
			# ── Nền tối ban đêm ──
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.05, 0.05, 0.08), true)
			
			# 0. Biển hiệu treo đầu hẻm (To và rực rỡ trong đêm)
			_draw_alley_sign(Rect2(60, 120, 300, 80), Color(0.8, 0.1, 0.1), "KHU TU TRI", Color.WHITE)

			# 1. Vẽ dãy NHÀ ỐNG (TOP) - Muted nighttime houses
			_draw_vietnam_tube_houses_background()
			
			# 2. LÒNG ĐƯỜNG & VỈA HÈ
			var street_y := 750.0
			var street_h := 400.0
			# Đường nhựa ẩm ướt phản chiếu
			_draw_detailed_road(Rect2(0, street_y, world_size.x, street_h), Color(0.12, 0.12, 0.15), Color(0.3, 0.3, 0.4, 0.2), Color(0.8, 0.7, 0.5))
			
			# Vỉa hè tối
			draw_rect(Rect2(0, street_y - 40, world_size.x, 40), Color(0.2, 0.2, 0.22), true)
			draw_rect(Rect2(0, street_y + street_h, world_size.x, 60), Color(0.18, 0.18, 0.2), true)

			# 3. Xe máy & Vật dụng
			for px in [150.0, 750.0, 1350.0, 1950.0]:
				_draw_vn_pole_with_junction_box(Vector2(px, street_y - 10))

			# Phân bổ vật dụng ở cả 2 bên đường
			_draw_street_food_cart(Vector2(450, street_y + 20))           # Top side
			_draw_street_food_cart(Vector2(1400, street_y + street_h - 10)) # Bottom side
			
			# (Removed toy-like motorbikes)

			# 4. SIÊU XE (8 chiếc)
			# Top side
			_draw_supercar(Vector2(300, street_y), Color(0.8, 0.1, 0.1), Color(1, 0.2, 0.2), false)
			_draw_supercar_cover(Vector2(300, street_y), false, Color(0.2, 0.24, 0.28))
			_draw_container_truck(Vector2(950, street_y + 20), Color(0.2, 0.3, 0.6), false)
			_draw_supercar(Vector2(1600, street_y), Color(0.2, 0.7, 0.2), Color(0.4, 1.0, 0.4), false)
			_draw_supercar_cover(Vector2(1600, street_y), false, Color(0.24, 0.22, 0.19))
			_draw_supercar(Vector2(2200, street_y), Color(0.8, 0.8, 0.1), Color(1, 1, 0.2), false)
			# Bottom side
			_draw_supercar(Vector2(600, street_y + street_h + 10), Color(0.6, 0.1, 0.7), Color(0.9, 0.3, 1.0), true)
			_draw_container_truck(Vector2(1250, street_y + street_h + 30), Color(0.6, 0.2, 0.2), true)
			_draw_supercar(Vector2(1900, street_y + street_h + 10), Color(0.1, 0.7, 0.7), Color(0.3, 1.0, 1.0), true)
			_draw_supercar_cover(Vector2(1900, street_y + street_h + 10), true, Color(0.26, 0.23, 0.21))
			_draw_supercar(Vector2(2500, street_y + street_h + 10), Color(0.5, 0.5, 0.5), Color(0.8, 0.8, 0.9), true)
			
			# 5. NHÀ TIỀN CẢNH (Bottom)
			_draw_vietnam_foreground_bases()

			# ��n khu v?c l? du?ng du?i (V? sau xe d? d� l�n)

			# ��n khu v?c l? du?ng du?i (V? sau xe d? d� l�n)

			# ��n khu v?c l? du?ng du?i (V? sau xe d? d� l�n)
			for _lx in [440, 835, 1225, 1618, 2010]:
				_draw_lamp(Vector2(float(_lx), 1180.0), Color(1.0, 0.85, 0.4))
			
			# Hiệu ứng đèn đường (Đã bỏ vệt sáng tròn/vệt bẩn)
			for _lx in [246, 640, 1028, 1422, 1812, 2196]:
				_draw_lamp(Vector2(float(_lx), 735.0), Color(1.0, 0.85, 0.4))
			for _lx in [440, 835, 1225, 1618, 2010]:
				_draw_lamp(Vector2(float(_lx), 1180.0), Color(1.0, 0.85, 0.4))

		# ══════════════════════════════════════════════════════
		# KHO HÀNG — kho bãi container công nghiệp, tối và rộng
		# ══════════════════════════════════════════════════════
		"kho_hang":
			# 0. Nền & Hạ tầng (Cinematic Industrial Base)
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.03, 0.04, 0.06), true)
			
			# Hậu cảnh xa (Distant Industrial Silhouette)
			_draw_industrial_skyline(world_size)
			
			var road_y := 630.0
			var road_h := 480.0
			
			# 1. FAR BACKGROUND (Warehouse Rooflines & Haze)
			for rx in [300, 1100, 1900]:
				_draw_warehouse_roofline(Vector2(rx, 20), 540, 160, Color(0.1, 0.12, 0.18))
			
			# Multi-layered Industrial Haze
			draw_rect(Rect2(0, 0, world_size.x, 350), Color(0.01, 0.02, 0.04, 0.45), true)
			draw_rect(Rect2(0, 150, world_size.x, 200), Color(0.02, 0.03, 0.05, 0.3), true)

			# 2. BOUNDARY & SECURITY (Fence + Perimeter Barrier)
			_draw_chain_link_fence(Rect2(0, 200, world_size.x, 60), Color(0.2, 0.25, 0.3, 0.7))
			_draw_security_booth(Vector2(200, 560), Color(0.16, 0.2, 0.25))
			_draw_security_booth(Vector2(1400, 560), Color(0.16, 0.2, 0.25))

			# 3. VỈA HÈ & ĐƯỜNG XÁ (Grounded & Gritty)
			draw_rect(Rect2(0, road_y - 20, world_size.x, 20), Color(0.12, 0.12, 0.15), true)
			_draw_detailed_road(Rect2(0, road_y, world_size.x, road_h), Color(0.08, 0.08, 0.1), Color(0.4, 0.4, 0.45, 0.15), Color(0.8, 0.8, 0.85))
			draw_rect(Rect2(0, road_y + road_h, world_size.x, 20), Color(0.12, 0.12, 0.15), true)
			
			# Industrial Puddles & Ground Grime
			_draw_industrial_puddle(Rect2(500, road_y + 120, 120, 30))
			_draw_industrial_puddle(Rect2(1700, road_y + 350, 180, 45))
			for gx in [400, 950, 1550, 2100]:
				_draw_ground_grime(Vector2(gx, road_y + randf_range(20, 400)), Vector2(50, 24))

			# 4. NHÀ KHO & DENSITY (Storage Focus)
			# Specialized Buildings (Hi-Fi)
			_draw_hi_fi_building(Rect2(10, 250, 320, 340), Color(0.14, 0.18, 0.22))
			_draw_alley_sign(Rect2(20, 230, 260, 45), Color(0.75, 0.02, 0.02), "TỔNG KHO TRUNG TÂM", Color.WHITE)
			
			_draw_hi_fi_building(Rect2(1920, 190, 460, 440), Color(0.16, 0.2, 0.25))

			# Complex Overhead Wiring
			_draw_overhead_wires(Vector2(330, 250), Vector2(1100, 220), Color(0.02, 0.02, 0.02, 0.9))
			_draw_overhead_wires(Vector2(1100, 220), Vector2(1920, 190), Color(0.02, 0.02, 0.02, 0.9))
			_draw_overhead_wires(Vector2(50, 250), Vector2(400, 200), Color(0, 0, 0, 0.85))

			# Dense Cargo Clusters & Storage (Sorted by Y coordinates)
			var bcol1 := Color(0.5, 0.28, 0.22)
			var bcol2 := Color(0.28, 0.4, 0.5)
			
			_draw_container_block(Rect2(950, 280, 250, 95), bcol2)
			_draw_container_block(Rect2(450, 310, 240, 95), bcol1)
			_draw_container_block(Rect2(1680, 320, 230, 90), bcol1.lightened(0.12))
			
			_draw_hi_fi_forklift(Rect2(755, 440, 60, 45), Color(0.85, 0.5, 0.1))
			_draw_cargo_cluster(Vector2(1250, 480))
			_draw_cargo_cluster(Vector2(1650, 480))
			
			_draw_industrial_tank(Rect2(1450, 460, 70, 110), Color(0.18, 0.25, 0.35))

			# 5. VEHICLES & LIGHTING
			for lx in [450, 1150, 1850, 2350]:
				var lpos := Vector2(lx, road_y - 15)
				_draw_volumetric_beam(lpos, Color(0.85, 0.92, 1.0), 0.0, 600.0, 250.0)
				_draw_lamp(lpos, Color(1.0, 1.0, 0.98))
				# Lens Flare / Halo
				draw_circle(lpos, 15.0, Color(1, 1, 1, 0.15))
				# Floating Light Dust
				for di in range(6):
					draw_circle(lpos + Vector2(randf_range(-30, 30), randf_range(30, 150)), randf_range(1.2, 2.8), Color(1, 1, 1, 0.12))

			# Active Fleet (Shifted to margins)
			_draw_container_truck(Vector2(480, road_y + 140), Color(0.55, 0.12, 0.12), false)
			# Moved this forklift from road_y+180 to road_y+400 (Bottom margin)
			_draw_hi_fi_forklift(Rect2(900, road_y + 400, 70, 50), Color(0.8, 0.55, 0.05))
			_draw_container_truck(Vector2(1650, road_y + 350), Color(0.12, 0.22, 0.55), true)
			_draw_container_truck(Vector2(1050, road_y + 50), Color(0.08, 0.4, 0.08), false)
			
			# Scattered Pallets & Props
			for px in [750, 1350, 1850]:
				draw_rect(Rect2(px, road_y - 14, 48, 14), Color(0.35, 0.25, 0.18), true)

			# 7. NATIONAL PRIDE (VN Flags)
			_draw_vn_flag(Vector2(2150, 185), 80)         # Lowered to sit on Right Building roof
			_draw_vn_flag(Vector2(1400, 540), 40)         # Restored to original position near booth

			# 6. FOREGROUND & DENSITY (Solving "Empty Bottom")
			# Background Perimeter Barrier
			_draw_chain_link_fence(Rect2(0, world_size.y - 150, world_size.x, 150), Color(0.1, 0.12, 0.15, 0.4))
			
			# NEW: Concrete barrier line near bottom road edge
			for bx2 in range(100, int(world_size.x), 280):
				_draw_concrete_barrier(Vector2(bx2, world_size.y - 65))

			# Dense Foreground Industrial Clutter (y > 1100)
			_draw_container_truck(Vector2(450, world_size.y - 150), Color(0.15, 0.15, 0.18), true) # Parked truck
			_draw_cargo_cluster(Vector2(200, world_size.y - 100))
			_draw_industrial_dumpster(Rect2(450, world_size.y - 120, 90, 60), Color(0.15, 0.28, 0.2))
			
			_draw_industrial_tank(Rect2(650, world_size.y - 130, 70, 110), Color(0.15, 0.2, 0.3))
			_draw_electric_cabinet(Rect2(760, world_size.y - 95, 35, 55))
			
			_draw_hi_fi_forklift(Rect2(950, world_size.y - 110, 65, 45), Color(0.7, 0.4, 0.1))
			_draw_container_truck(Vector2(1150, world_size.y - 160), Color(0.55, 0.12, 0.12), false) # Another truck
			
			_draw_industrial_dumpster(Rect2(1200, world_size.y - 115, 90, 60), Color(0.25, 0.22, 0.18))
			_draw_cargo_cluster(Vector2(1450, world_size.y - 105))
			
			_draw_electric_cabinet(Rect2(1650, world_size.y - 90, 32, 50))
			_draw_container_truck(Vector2(1950, world_size.y - 150), Color(0.12, 0.22, 0.55), true) # Third truck
			_draw_container_block(Rect2(1780, world_size.y - 140, 220, 85), Color(0.3, 0.3, 0.35))
			
			_draw_cargo_cluster(Vector2(2150, world_size.y - 95))
			_draw_concrete_barrier(Vector2(2350, world_size.y - 65))


			# Blurry Foreground Parallax Frame (Machine parts / Chains)
			for fx in [200, 1200, 2200]:
				draw_rect(Rect2(fx, world_size.y - 160, 350, 160), Color(0.01, 0.01, 0.02, 0.65), true)
				# Chains hanging from top edge
				draw_line(Vector2(fx + 100, 0), Vector2(fx + 100, 120), Color(0.05, 0.05, 0.06), 4.0)
				draw_circle(Vector2(fx + 100, 120), 8.0, Color(0.1, 0.1, 0.12)) # Hook silhouette

		# ══════════════════════════════════════════════════════
		# DOJO NGẦM — sàn tập đối xứng, đèn đỏ, kiếm trên tường
		# ══════════════════════════════════════════════════════
		"dojo_ngam":
			# Nền sàn gỗ tối
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.11, 0.08, 0.11), true)
			
			# Các cột gỗ dojo
			for cx in [200, 440, 1500, 1740, 2100]:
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
		# SÒNG BÀI — Sảnh Casino Hoàng Gia, đèn pha lê, bàn cược
		# ══════════════════════════════════════════════════════
		"song_bai":
			var W := world_size.x
			var H := world_size.y

			# 1. Bầu không khí tối sang trọng
			draw_rect(Rect2(0, 0, W, H), Color(0.08, 0.05, 0.07), true)

			# 2. Trần nhung đen
			draw_rect(Rect2(0, 0, W, 140), Color(0.06, 0.04, 0.06), true)
			draw_rect(Rect2(0, 137, W, 5), Color(0.62, 0.46, 0.2, 0.65), true)

			# 3. Tường hậu cảnh — đỏ thẫm burgundy
			draw_rect(Rect2(0, 140, W, 400), Color(0.21, 0.1, 0.14), true)
			draw_rect(Rect2(0, 140, W, 7), Color(0.66, 0.5, 0.22), true)
			draw_rect(Rect2(0, 348, W, 5), Color(0.56, 0.42, 0.18, 0.65), true)
			draw_rect(Rect2(0, 530, W, 8), Color(0.66, 0.5, 0.22), true)

			# 4. Ô panel tường trang trí (5 ô)
			for ax2 in [80, 500, 960, 1420, 1880]:
				_draw_song_bai_wall_panel(Rect2(float(ax2), 152.0, 240.0, 178.0))

			# 4.3 Tranh nghệ thuật giữa các ô panel (5 bức — 3 họa tiết xoay vòng)
			_draw_song_bai_wall_painting(Vector2(350, 155), 120, 162, 0)
			_draw_song_bai_wall_painting(Vector2(775, 155), 140, 162, 1)
			_draw_song_bai_wall_painting(Vector2(1215, 155), 130, 162, 2)
			_draw_song_bai_wall_painting(Vector2(1670, 155), 120, 162, 0)
			_draw_song_bai_wall_painting(Vector2(2130, 155), 130, 162, 1)

			# 4.4 Phào chỉ vàng ngang tường — crown molding xa hoa
			for moly: float in [148.0, 350.0, 530.0]:
				draw_rect(Rect2(0, moly, W, 4), Color(0.62, 0.46, 0.2, 0.9), true)
				draw_rect(Rect2(0, moly + 4, W, 2), Color(0.4, 0.28, 0.1, 0.5), true)
				draw_rect(Rect2(0, moly - 2, W, 2), Color(0.82, 0.66, 0.36, 0.5), true)
			# Kim cương vàng trang trí giữa các cột
			for dmdx: float in [310.0, 800.0, 1200.0, 1600.0, 2095.0]:
				draw_arc(Vector2(dmdx, 350.0), 7.0, 0, TAU, 8, Color(0.78, 0.6, 0.28, 0.7), 2.0)
				draw_arc(Vector2(dmdx, 350.0), 12.0, 0, TAU, 8, Color(0.56, 0.4, 0.18, 0.35), 1.0)

			# 4.5 Cột casino dát vàng (vẽ trước bàn — chỉ nằm trong vùng tường)
			for colx2: float in [28.0, 600.0, 1010.0, 1390.0, 1810.0, 2380.0]:
				_draw_song_bai_casino_column(colx2, 148.0, 382.0)

			# 5. Quầy thu ngân VIP (trung tâm hậu cảnh)
			_draw_song_bai_cash_cage(Rect2(880, 376, 640, 148))
			_draw_song_bai_bulb_sign(Rect2(876, 340, 650, 38), "✦  CASHIER & VIP LOUNGE  ✦", Color(0.66, 0.48, 0.2), Color(0.9, 0.74, 0.42))

			var bar_counter_tex2: Texture2D = _get_prop_tex("res://assets/art/world/props/song_bai_v2_bar_counter.svg")
			if bar_counter_tex2 != null:
				draw_rect(Rect2(906.0, 382.0, 590.0, 152.0), Color(0, 0, 0, 0.32), true)
				draw_texture_rect(bar_counter_tex2, Rect2(900.0, 376.0, 600.0, 148.0), false, Color(1, 1, 1, 0.92))

			# 6. Sàn thảm chính (y 538 → 920)
			_draw_song_bai_carpet(Rect2(0, 538, W, 382))
			for lxd in [600, 1200, 1800]:
				draw_line(Vector2(float(lxd), 538), Vector2(float(lxd), 920), Color(0.58, 0.42, 0.18, 0.28), 2.0)

			# 7. Bàn roulette (trái và phải)
			var tbl_roulette: Texture2D = _get_prop_tex("res://assets/art/world/props/song_bai_v2_table_roulette.svg")
			if tbl_roulette != null:
				for rxv in [100.0, 1920.0]:
					draw_texture_rect(tbl_roulette, Rect2(rxv, 588.0, 400.0, 168.0), false, Color(1, 1, 1, 0.95))
			else:
				_draw_song_bai_roulette_table(Rect2(100, 588, 400, 168))
				_draw_song_bai_roulette_table(Rect2(1920, 588, 400, 168))

			# 8. Bàn blackjack (3 cái, khu giữa)
			var tbl_blackjack: Texture2D = _get_prop_tex("res://assets/art/world/props/song_bai_v2_table_blackjack.svg")
			if tbl_blackjack != null:
				for bxv in [680.0, 1060.0, 1440.0]:
					draw_texture_rect(tbl_blackjack, Rect2(bxv, 608.0, 280.0, 150.0), false, Color(1, 1, 1, 0.94))
			else:
				for bxv2 in [680.0, 1060.0, 1440.0]:
					_draw_song_bai_blackjack_table(Rect2(bxv2, 608, 280, 150))

			# 9. Chip rải trên bàn chơi
			_draw_casino_chip(Vector2(290, 618), 10.0, Color(0.9, 0.22, 0.22), Color(1.0, 0.88, 0.78))
			_draw_casino_chip(Vector2(374, 610), 10.0, Color(0.18, 0.38, 0.88), Color(0.8, 0.9, 1.0))
			_draw_casino_chip(Vector2(2104, 616), 10.0, Color(0.2, 0.68, 0.3), Color(0.8, 1.0, 0.8))
			_draw_casino_chip(Vector2(2186, 624), 10.0, Color(0.86, 0.72, 0.18), Color(1.0, 0.95, 0.7))
			_draw_casino_chip(Vector2(820, 638), 10.0, Color(0.86, 0.22, 0.44), Color(1.0, 0.8, 0.88))
			_draw_casino_chip(Vector2(1200, 636), 10.0, Color(0.88, 0.7, 0.18), Color(1.0, 0.95, 0.72))

			# 10. Khu foreground (y 920–1080) — lounge trước sảnh
			draw_rect(Rect2(0, 920, W, 160), Color(0.15, 0.07, 0.1), true)
			draw_rect(Rect2(0, 1076, W, 8), Color(0.62, 0.46, 0.2, 0.65), true)

			# 11. Máy slot hai bên lounge
			for sl in range(6):
				_draw_song_bai_slot_machine(Vector2(20.0 + float(sl) * 62.0, 936))
			for sl2 in range(6):
				_draw_song_bai_slot_machine(Vector2(2016.0 + float(sl2) * 62.0, 936))

			# 12. Quầy bar xa hoa — kệ kính, chai rượu, ly treo, gương sau quầy
			_draw_song_bai_bar_detailed(Rect2(660, 938, 1080, 116))

			# 13. Sàn carpet tiền cảnh (entrance)
			_draw_song_bai_carpet(Rect2(0, 1084, W, 316))
			draw_rect(Rect2(0, 1082, W, 6), Color(0.64, 0.48, 0.22), true)

			# 13.5 Khu máy game tầng dưới và lounge để lấp không gian trống
			var left_arcade_colors: Array = [Color(0.18, 0.1, 0.26), Color(0.16, 0.12, 0.3), Color(0.22, 0.1, 0.24)]
			for i_arc in range(8):
				var ac := left_arcade_colors[i_arc % left_arcade_colors.size()] as Color
				_draw_song_bai_arcade_machine(Vector2(460.0 + float(i_arc) * 68.0, 1116.0), ac, Color(0.88, 0.3, 0.64))
			for j_arc in range(8):
				var ac2 := left_arcade_colors[j_arc % left_arcade_colors.size()] as Color
				_draw_song_bai_arcade_machine(Vector2(1396.0 + float(j_arc) * 68.0, 1116.0), ac2, Color(0.32, 0.8, 0.92))
			_draw_song_bai_lounge_table(Vector2(1080.0, 1186.0))
			_draw_song_bai_lounge_table(Vector2(1320.0, 1186.0))
			_draw_song_bai_velvet_rope(980.0, 1420.0, 1270.0)

			# 15. Đèn chùm pha lê (3 lớn + 4 nhỏ)
			var ch_tex: Texture2D = _get_prop_tex("res://assets/art/world/props/song_bai_v2_chandelier.svg")
			if ch_tex != null:
				for cxch in [560.0, 1200.0, 1840.0]:
					var cr2 := Rect2(cxch - 80.0, 60.0, 160.0, 148.0)
					draw_rect(Rect2(cr2.position + Vector2(6, 6), cr2.size), Color(0, 0, 0, 0.2), true)
					draw_texture_rect(ch_tex, cr2, false, Color(1, 1, 1, 0.94))
			else:
				for cxch2 in [560.0, 1200.0, 1840.0]:
					_draw_song_bai_chandelier_fancy(Vector2(cxch2, 100.0), 68.0)
			for cxch3 in [200.0, 880.0, 1520.0, 2200.0]:
				_draw_song_bai_chandelier_fancy(Vector2(cxch3, 108.0), 44.0)

			# 16. Spotlight từ trần
			for sxv in [310.0, 620.0, 990.0, 1200.0, 1410.0, 1780.0, 2090.0]:
				_draw_spotlight(Vector2(sxv, 140.0), Color(0.92, 0.74, 0.42))

			# 16.5 Đèn tường (wall sconces) — giữa các tranh và panel
			var s_gold := Color(0.72, 0.54, 0.22)
			var s_lgold := Color(0.92, 0.76, 0.42)
			for scx: float in [78.0, 352.0, 777.0, 1217.0, 1673.0, 2133.0, 2282.0]:
				# Bracket arm
				draw_line(Vector2(scx, 342.0), Vector2(scx, 320.0), s_gold, 3.0)
				draw_line(Vector2(scx, 320.0), Vector2(scx + 14.0, 308.0), s_gold, 2.5)
				# Candle cup
				draw_rect(Rect2(scx + 8, 298, 13, 10), s_gold, true)
				draw_rect(Rect2(scx + 8, 298, 13, 10), s_lgold, false, 1.0)
				# Candle body
				draw_rect(Rect2(scx + 10, 272, 9, 28), Color(0.96, 0.92, 0.84), true)
				# Flame
				draw_circle(Vector2(scx + 14.5, 268.0), 5.0, Color(0.98, 0.72, 0.18, 0.9))
				draw_circle(Vector2(scx + 14.5, 268.0), 9.0, Color(0.96, 0.6, 0.1, 0.25))
				draw_circle(Vector2(scx + 14.5, 268.0), 18.0, Color(0.92, 0.8, 0.44, 0.08))
				# Wax drip
				draw_line(Vector2(scx + 12, 298), Vector2(scx + 12, 302), Color(0.96, 0.92, 0.84, 0.6), 2.0)

			# 16.6 Rèm nhung đỏ hai bên tường (nếp gấp + dây buộc)
			_draw_song_bai_side_curtain(Rect2(0.0, 144.0, 82.0, 388.0), 308.0)
			_draw_song_bai_side_curtain(Rect2(W - 82.0, 144.0, 82.0, 388.0), 308.0)

			# 17. Biển hiệu sòng bài
			_draw_song_bai_bulb_sign(Rect2(80, 156, 220, 54), "CASINO", Color(0.7, 0.5, 0.22), Color(0.9, 0.74, 0.42))
			_draw_song_bai_bulb_sign(Rect2(1740, 156, 240, 54), "HIGH STAKES", Color(0.7, 0.5, 0.22), Color(0.9, 0.74, 0.42))

			# 18. Dây nhung VIP phân chia khu vực
			_draw_song_bai_velvet_rope(580.0, 1200.0, 542.0)
			_draw_song_bai_velvet_rope(1200.0, 1820.0, 542.0)

			# 19. Đèn treo hành lang (hàng dải dọc)
			for lxh in [220, 570, 930, 1200, 1470, 1830, 2180]:
				_draw_song_bai_hanging_lamp(Vector2(float(lxh), 532.0), Color(0.88, 0.7, 0.4))
				_draw_song_bai_hanging_lamp(Vector2(float(lxh), 922.0), Color(0.76, 0.58, 0.34))

			# 20. Bóng dealer / nhân viên tại bàn
			_draw_npc_silhouette(Vector2(300, 608), Color(0.82, 0.72, 0.6))
			_draw_npc_silhouette(Vector2(2100, 610), Color(0.82, 0.72, 0.6))
			_draw_npc_silhouette(Vector2(820, 628), Color(0.76, 0.68, 0.58))
			_draw_npc_silhouette(Vector2(1200, 630), Color(0.8, 0.72, 0.62))
			_draw_npc_silhouette(Vector2(1580, 628), Color(0.76, 0.68, 0.58))


		# ══════════════════════════════════════════════════════
		# BẾN CẢNG ĐEN — cảng tối, sóng biển, tàu hàng, cần cẩu
		# ══════════════════════════════════════════════════════
		"ben_cang_den":
			# 0. Nền công nghiệp đêm + silhouette xa (theo style map 2)
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.03, 0.05, 0.08), true)
			_draw_industrial_skyline(world_size)
			for rx in [220, 960, 1700]:
				_draw_warehouse_roofline(Vector2(rx, 14), 520, 150, Color(0.08, 0.11, 0.16))
			draw_rect(Rect2(0, 0, world_size.x, 320), Color(0.01, 0.02, 0.04, 0.45), true)
			draw_rect(Rect2(0, 130, world_size.x, 230), Color(0.02, 0.04, 0.06, 0.32), true)

			# 1. Nước cảng + tàu (giữ bản sắc map 4)
			_draw_water_strip(Rect2(0, 0, world_size.x, 305), Color(0.05, 0.12, 0.19), Color(0.18, 0.36, 0.52))
			_draw_cargo_ship(Rect2(70, 164, 350, 84), Color(0.22, 0.3, 0.38))
			_draw_cargo_ship(Rect2(550, 146, 470, 102), Color(0.2, 0.28, 0.36))
			_draw_cargo_ship(Rect2(1200, 158, 410, 92), Color(0.24, 0.31, 0.4))
			_draw_cargo_ship(Rect2(1770, 166, 420, 90), Color(0.2, 0.29, 0.37))

			# 2. Cầu cảng, biên an ninh và booth kiểm soát
			draw_rect(Rect2(0, 272, world_size.x, 66), Color(0.18, 0.22, 0.28), true)
			draw_rect(Rect2(0, 332, world_size.x, 8), Color(0.11, 0.14, 0.2), true)
			for px in range(0, int(world_size.x), 105):
				draw_rect(Rect2(px, 278, 9, 50), Color(0.1, 0.13, 0.18), true)
			_draw_chain_link_fence(Rect2(0, 340, world_size.x, 55), Color(0.2, 0.25, 0.3, 0.7))
			_draw_security_booth(Vector2(180, 560), Color(0.14, 0.19, 0.24))
			_draw_security_booth(Vector2(1450, 560), Color(0.14, 0.19, 0.24))

			# 3. Trục giao tranh chính giống map 2 (grit + puddle + grime)
			var road_y := 616.0
			var road_h := 474.0
			draw_rect(Rect2(0, road_y - 22, world_size.x, 22), Color(0.11, 0.12, 0.15), true)
			_draw_detailed_road(Rect2(0, road_y, world_size.x, road_h), Color(0.07, 0.09, 0.12), Color(0.4, 0.54, 0.66, 0.18), Color(0.64, 0.84, 0.98))
			draw_rect(Rect2(0, road_y + road_h, world_size.x, 22), Color(0.11, 0.12, 0.15), true)
			_draw_industrial_puddle(Rect2(520, road_y + 140, 140, 34))
			_draw_industrial_puddle(Rect2(1690, road_y + 332, 180, 44))
			for gx in [390, 920, 1490, 2060]:
				_draw_ground_grime(Vector2(gx, road_y + randf_range(30, 400)), Vector2(56, 26))

			# 4. Khối kho và container dày đặc (map 2 language, map 4 content)
			_draw_hi_fi_building(Rect2(10, 348, 340, 250), Color(0.13, 0.17, 0.22))
			_draw_hi_fi_building(Rect2(1910, 318, 480, 302), Color(0.14, 0.18, 0.23))
			_draw_alley_sign(Rect2(32, 326, 260, 42), Color(0.12, 0.44, 0.62), "BEN CANG DEN", Color(0.9, 0.97, 1.0))
			_draw_overhead_wires(Vector2(312, 344), Vector2(1120, 320), Color(0.02, 0.02, 0.02, 0.9))
			_draw_overhead_wires(Vector2(1120, 320), Vector2(1910, 320), Color(0.02, 0.02, 0.02, 0.9))

			var bcol1 := Color(0.27, 0.41, 0.55)
			var bcol2 := Color(0.48, 0.32, 0.24)
			_draw_hi_fi_forklift(Rect2(755, 440, 64, 46), Color(0.84, 0.52, 0.1))
			_draw_cargo_cluster(Vector2(690, 488))
			_draw_cargo_cluster(Vector2(1260, 496))
			_draw_container_block(Rect2(1368, 372, 220, 170), Color(0.3, 0.44, 0.34))
			_draw_container_block(Rect2(860, 370, 250, 176), bcol1)
			_draw_container_block(Rect2(1128, 370, 238, 176), bcol2)
			_draw_industrial_tank(Rect2(1570, 452, 68, 110), Color(0.17, 0.24, 0.34))

			# 5. Cần cẩu và phương tiện vận chuyển
			_draw_crane_arm(Vector2(420, 292), Color(0.56, 0.66, 0.76))
			_draw_crane_arm(Vector2(840, 286), Color(0.58, 0.68, 0.78))
			_draw_crane_arm(Vector2(1260, 290), Color(0.56, 0.66, 0.76))
			_draw_crane_arm(Vector2(1710, 296), Color(0.58, 0.68, 0.78))
			_draw_container_truck(Vector2(500, road_y + 150), Color(0.54, 0.14, 0.14), false)
			_draw_container_truck(Vector2(1040, road_y + 62), Color(0.08, 0.36, 0.12), false)
			_draw_container_truck(Vector2(1660, road_y + 350), Color(0.12, 0.24, 0.54), true)
			_draw_hi_fi_forklift(Rect2(940, road_y + 398, 68, 48), Color(0.74, 0.46, 0.08))

			# 6. Đèn volumetric kiểu map 2 + hàng rào đôi
			for lx in [430, 1080, 1700, 2290]:
				var lpos := Vector2(float(lx), road_y - 16)
				_draw_volumetric_beam(lpos, Color(0.8, 0.9, 1.0), 0.0, 600.0, 240.0)
				_draw_lamp(lpos, Color(0.94, 0.98, 1.0))
				draw_circle(lpos, 14.0, Color(1, 1, 1, 0.14))
			for lx in [320, 700, 1080, 1460, 1840, 2220]:
				_draw_lamp(Vector2(float(lx), 902), Color(0.54, 0.8, 0.98))
			# Chừa 2 cổng hở trên hàng rào: một gần spawn bên trái, một gần cửa Trở về [R]
			var left_spawn_gate_center := 360.0
			var left_spawn_gate_half := 120.0
			var return_gate_gap_half := 100.0
			_draw_electric_fence(0, left_spawn_gate_center - left_spawn_gate_half, 884, Color(0.5, 0.72, 0.9))
			_draw_electric_fence(left_spawn_gate_center + left_spawn_gate_half, return_gate_point.x - return_gate_gap_half, 884, Color(0.5, 0.72, 0.9))
			_draw_electric_fence(return_gate_point.x + return_gate_gap_half, world_size.x, 884, Color(0.5, 0.72, 0.9))
			_draw_electric_fence(0, world_size.x, 1140, Color(0.42, 0.62, 0.8))

			# 7. Foreground clutter dày đặc, cùng ngôn ngữ với map 2
			_draw_chain_link_fence(Rect2(0, world_size.y - 150, world_size.x, 150), Color(0.1, 0.12, 0.15, 0.4))
			for bx2 in range(100, int(world_size.x), 280):
				_draw_concrete_barrier(Vector2(bx2, world_size.y - 65))
			_draw_container_block(Rect2(360, 916, 302, 214), Color(0.24, 0.36, 0.52))
			_draw_container_block(Rect2(690, 900, 294, 228), Color(0.46, 0.3, 0.22))
			_draw_container_block(Rect2(1010, 906, 286, 220), Color(0.3, 0.42, 0.32))
			_draw_container_block(Rect2(1324, 904, 280, 224), Color(0.52, 0.36, 0.22))
			_draw_container_block(Rect2(1630, 920, 292, 208), Color(0.24, 0.38, 0.54))
			_draw_industrial_dumpster(Rect2(446, world_size.y - 120, 90, 60), Color(0.15, 0.28, 0.2))
			_draw_electric_cabinet(Rect2(758, world_size.y - 95, 35, 55))
			_draw_cargo_cluster(Vector2(1440, world_size.y - 104))

			# bóng người canh cảng + haze mặn cuối khung
			_draw_npc_silhouette(Vector2(650, 584), Color(0.82, 0.86, 0.94))
			_draw_npc_silhouette(Vector2(1180, 586), Color(0.72, 0.84, 0.92))
			_draw_npc_silhouette(Vector2(1620, 584), Color(0.84, 0.78, 0.68))
			_draw_npc_silhouette(Vector2(1980, 912), Color(0.78, 0.88, 0.94))
			draw_rect(Rect2(0, 0, world_size.x, world_size.y), Color(0.75, 0.9, 1.0, 0.05), true)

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

			_draw_npc_silhouette(Vector2(1720, 590), Color(0.92, 0.86, 0.78))
		_:
			_draw_street_with_sidewalk(620, 120, Color(0.14, 0.11, 0.18), Color(0.66, 0.36, 0.82), Color(0.95, 0.42, 0.98))
			_draw_building(Rect2(120, 120, 360, 210), Color(0.24, 0.15, 0.31), Color(0.4, 0.22, 0.47))
			_draw_building(Rect2(1780, 130, 430, 230), Color(0.23, 0.14, 0.29), Color(0.37, 0.2, 0.45))


func _draw_detailed_road(rect: Rect2, road_color: Color, lane_color: Color, neon_hint: Color) -> void:
	# Nền nhựa đường trầm
	draw_rect(rect, road_color.darkened(0.1), true)
	
	# SURFACE GRIT (Texture Pass) - Base Noise for all maps
	_draw_grit_texture(rect, 0.05, Color(0, 0, 0, 0.12))
	
	# Vết nứt đường (Cracks)
	for i in range(5):
		var cx := rect.position.x + randf() * rect.size.x
		var cy := rect.position.y + randf() * rect.size.y
		var clen := randf_range(20.0, 80.0)
		draw_line(Vector2(cx, cy), Vector2(cx + clen, cy + randf_range(-10, 10)), Color(0, 0, 0, 0.25), 1.2)
		
	#  INDUSTRIAL GRIT (Warehouse Specific Enhancements)
	if _active_map_id == "kho_hang":
		# Heavy Grain for concrete yard feel
		_draw_grit_texture(rect, 0.12, Color(0, 0, 0, 0.15))
		_draw_grit_texture(rect, 0.04, Color(1, 1, 1, 0.05)) # Light specks
			
		# Metal Plates (Tấm đan sắt/nắp cống)
		for i in range(3):
			var px := rect.position.x + 200 + randf() * (rect.size.x - 400)
			var py := rect.position.y + 40 + randf() * (rect.size.y - 80)
			_draw_metal_plate(Rect2(px, py, 40, 40), Color(0.15, 0.15, 0.18))

		# Vết bánh xe (Tire marks / Skid marks)
		for i in range(8):
			var tx := rect.position.x + randf() * rect.size.x
			var ty := rect.position.y + randf() * rect.size.y
			var tw := randf_range(100.0, 400.0)
			var tire_alpha := randf_range(0.05, 0.18)
			draw_line(Vector2(tx, ty), Vector2(tx + tw, ty + 2), Color(0, 0, 0, tire_alpha), 16.0)
			draw_line(Vector2(tx, ty + 28), Vector2(tx + tw, ty + 30), Color(0, 0, 0, tire_alpha), 16.0)
			
		# Vết dầu loang (Oil spills)
		for i in range(5):
			var ox := rect.position.x + randf() * rect.size.x
			var oy := rect.position.y + randf() * rect.size.y
			var r := randf_range(15, 50)
			draw_circle(Vector2(ox, oy), r, Color(0, 0, 0, 0.22))
			draw_circle(Vector2(ox + 2, oy + 2), r * 0.6, Color(0.05, 0.05, 0.1, 0.15)) # Iridescent center

		# CONCRETE SPLOTCHES (Simulation of uneven concrete - ORGANIC VERSION)
		for i in range(5):
			var sx := rect.position.x + randf() * rect.size.x
			var sy := rect.position.y + randf() * rect.size.y
			var sr := randf_range(50, 120)
			_draw_soft_splotch(Vector2(sx, sy), sr, Color(0, 0, 0, 0.12))
			_draw_soft_splotch(Vector2(sx + 15, sy + 5), sr * 0.7, Color(1, 1, 1, 0.03))

	# Vũng nước phản chiếu Neon
	var puddle_positions := [Vector2(300, 40), Vector2(1000, 70), Vector2(1800, 30)]
	for pos_offset in puddle_positions:
		_draw_neon_puddle(rect.position + pos_offset, neon_hint)

	# Vạch kẻ đường (với hiệu ứng cũ kỹ)
	var center_y: float = rect.position.y + rect.size.y * 0.5 - 3
	for x in range(int(rect.position.x) + 16, int(rect.end.x) - 24, 120):
		var v_rect := Rect2(x, center_y, 50, 6)
		draw_rect(v_rect, Color(lane_color.r, lane_color.g, lane_color.b, 0.6), true)
		# Vết mòn lởm chởm trên vạch kẻ
		for i in range(3):
			var worn_x := x + randf() * 40
			var worn_w := randf() * 10
			draw_rect(Rect2(worn_x, center_y, worn_w, 6), road_color.darkened(0.15), true)

func _draw_road(rect: Rect2, road_color: Color, lane_color: Color) -> void:
	_draw_detailed_road(rect, road_color, lane_color, Color.WHITE)

func _draw_neon_puddle(pos: Vector2, col: Color) -> void:
	var w := randf_range(60.0, 110.0)
	var h := randf_range(15.0, 30.0)
	var puddle_rect := Rect2(pos.x - w/2, pos.y - h/2, w, h)
	
	# Nền vũng nước tối
	_draw_ellipse_rect(puddle_rect, Color(0.05, 0.05, 0.1, 0.4))
	
	# Phản chiếu Neon (Blurry highlight)
	_draw_ellipse_rect(Rect2(pos.x - w*0.3, pos.y - h*0.2, w*0.6, h*0.4), Color(col.r, col.g, col.b, 0.15))
	draw_line(Vector2(pos.x - w*0.2, pos.y), Vector2(pos.x + w*0.2, pos.y), Color(col.r, col.g, col.b, 0.3), 2.0)

func _draw_ellipse_rect(rect: Rect2, color: Color) -> void:
	var points := PackedVector2Array()
	var sides := 16
	for i in range(sides):
		var angle := float(i) / sides * TAU
		points.append(rect.position + rect.size * 0.5 + Vector2(cos(angle), sin(angle)) * rect.size * 0.5)
	draw_colored_polygon(points, color)

func _draw_door_light_spill(pos: Vector2, color: Color) -> void:
	var pts := PackedVector2Array([
		pos,
		pos + Vector2(-60, 140),
		pos + Vector2(60, 140)
	])
	draw_colored_polygon(pts, color)

func _draw_circle_fancy_lamp(pos: Vector2, col: Color) -> void:
	draw_line(pos + Vector2(0, -46), pos + Vector2(0, -10), Color(0.18, 0.18, 0.18), 1.5)
	var glw := Color(col.r, col.g, col.b, 0.2)
	draw_circle(pos, 6.0, col)
	draw_circle(pos, 18.0, glw)
	draw_circle(pos, 32.0, Color(glw.r, glw.g, glw.b, 0.1))

func _draw_building(rect: Rect2, body_color: Color, roof_color: Color) -> void:
	# Ground-contact shadow and soft drop shadow
	draw_rect(Rect2(rect.position + Vector2(6, 10), Vector2(rect.size.x + 10, 12)), Color(0, 0, 0, 0.12), true)
	draw_rect(Rect2(rect.position + Vector2(4, 6), Vector2(rect.size.x + 4, 6)), Color(0, 0, 0, 0.20), true)

	var is_warehouse := _active_map_id == "kho_hang"
	var facade := Rect2(rect.position, rect.size)
	
	# Main facade base (Jittered for Warehouse to look less "vector")
	if is_warehouse:
		_draw_jittered_rect(facade, body_color, 1.5)
	else:
		draw_rect(facade, body_color, true)

	# Vertical subtle gradient for depth
	var grad_step := 8
	for gy in range(0, int(facade.size.y), grad_step):
		var t := float(gy) / float(max(1, facade.size.y))
		var mix_col: Color = body_color.lerp(body_color.darkened(0.25), clamp(t * 1.0, 0.0, 1.0))
		draw_rect(Rect2(facade.position.x, facade.position.y + gy, facade.size.x, grad_step), mix_col, true)

	# EXTREME GRIT (Texture Pass for Warehouse)
	if is_warehouse:
		_draw_grit_texture(facade, 0.08, Color(0, 0, 0, 0.15)) # Dark pits
		_draw_grit_texture(facade, 0.03, Color(1, 1, 1, 0.06)) # Metallic highlights

	# Subtle facade texture: horizontal courses (less noisy)
	var course_h := 10
	# AO Shadow (Grounding)
	_draw_ao_shadow(facade)
	
	for by in range(12, int(facade.size.y) - 12, course_h):
		var line_y := facade.position.y + by + int(course_h * 0.6)
		var line_col := body_color.darkened(0.08)
		if is_warehouse:
			# Dọc (Tôn kẽm) cho nhà kho
			for bx in range(10, int(facade.size.x), 10):
				draw_line(Vector2(facade.position.x + bx, facade.position.y + 10), Vector2(facade.position.x + bx, facade.end.y - 10), body_color.darkened(0.15), 1.0)
			break 
		else:
			draw_line(Vector2(facade.position.x + 8, line_y), Vector2(facade.end.x - 8, line_y), line_col, 1.0)
	
	# Wall mounted props
	if is_warehouse:
		_draw_wall_prop(facade)
		# Add rust patches on the metallic walls
		var rng = RandomNumberGenerator.new()
		rng.seed = int(facade.position.x + facade.position.y)
		for i in range(3):
			var rx := facade.position.x + rng.randf() * facade.size.x
			var ry := facade.position.y + rng.randf() * facade.size.y
			draw_circle(Vector2(rx, ry), rng.randf_range(8, 20), Color(0.4, 0.2, 0.05, 0.15)) # Rusty stain

	# Roof with small parapet and highlights
	var roof_rect := Rect2(facade.position.x - 6, facade.position.y - 18, facade.size.x + 12, 18)
	draw_rect(roof_rect, roof_color, true)
	draw_line(Vector2(roof_rect.position.x, roof_rect.position.y + 2), Vector2(roof_rect.end.x, roof_rect.position.y + 2), roof_color.lightened(0.28), 2.0)

	# Top shadow band (under roof)
	draw_rect(Rect2(facade.position.x, facade.position.y, facade.size.x, int(facade.size.y * 0.15)), body_color.darkened(0.18), true)
	
	# WEATHERING STREAKS (Leaks under the roof)
	if is_warehouse:
		for i in range(4):
			var sx := facade.position.x + 40 + i * (facade.size.x / 4)
			_draw_weathering_streak(Vector2(sx, facade.position.y + 10), 40 + i*10, Color(0, 0, 0, 0.2))

	# Ground floor door
	var door_w: float = float(clamp(facade.size.x * 0.18, 28.0, 80.0))
	var door_h: float = float(clamp(facade.size.y * 0.18, 40.0, 120.0))
	var door_x: float = facade.position.x + (facade.size.x - door_w) * 0.5
	var door_y: float = facade.end.y - door_h - 6.0
	var door_rect := Rect2(door_x, door_y, door_w, door_h)
	
	# Loading Dock (Sàn bốc dỡ hàng - Warehouse focus)
	if is_warehouse:
		var dock_h := 32.0
		var dock_rect := Rect2(facade.position.x - 10, facade.end.y - dock_h, facade.size.x + 20, dock_h)
		# Shadow
		draw_rect(Rect2(dock_rect.position + Vector2(6, 6), dock_rect.size), Color(0, 0, 0, 0.35), true)
		# Deck
		draw_rect(dock_rect, Color(0.14, 0.14, 0.18), true)
		draw_rect(dock_rect, Color(0.22, 0.22, 0.28), false, 1.2)
		# Leg supports
		for lx in [dock_rect.position.x + 20, dock_rect.end.x - 20]:
			draw_rect(Rect2(lx, dock_rect.end.y, 8, 10), Color(0.1, 0.1, 0.1), true)

	draw_rect(door_rect, body_color.darkened(0.35), true)
	draw_rect(door_rect, Color(0.16, 0.12, 0.08), false, 1.5)
	
	# Rolling Door texture (Cửa cuốn)
	if is_warehouse:
		for dy in range(4, int(door_h) - 4, 6):
			draw_line(Vector2(door_x + 2, door_y + dy), Vector2(door_x + door_w - 2, door_y + dy), body_color.darkened(0.5), 1.0)
	
	
	# Industrial Clutter (Ống dẫn, quạt thông gió, hộp điện)
	if is_warehouse:
		# Ống dẫn (Pipes)
		var pipe_color := body_color.darkened(0.25)
		draw_line(Vector2(facade.position.x - 5, facade.position.y + 40), Vector2(facade.end.x + 5, facade.position.y + 40), pipe_color, 4.0)
		draw_line(Vector2(facade.position.x - 5, facade.position.y + 40), Vector2(facade.end.x + 5, facade.position.y + 40), Color.WHITE.lerp(pipe_color, 0.6), 1.0) # Highlight
		
		# Hộp điện (Electrical Boxes)
		draw_rect(Rect2(facade.position.x + 18, facade.position.y + 110, 26, 34), Color(0.12, 0.12, 0.15), true)
		draw_line(Vector2(facade.position.x + 31, facade.position.y + 144), Vector2(facade.position.x + 31, facade.end.y), Color(0.1, 0.1, 0.1), 1.5) # Dây diện
		
		# Quạt thông gió (Ventilation Fans)
		var fan_pos := Vector2(facade.end.x - 45, facade.position.y + 70)
		draw_circle(fan_pos, 22.0, Color(0.05, 0.05, 0.05)) # Viền quạt
		draw_circle(fan_pos, 18.0, body_color.darkened(0.42)) # Hố quạt
		# Cánh quạt (Hiệu ứng xoay)
		var f_t := Time.get_ticks_msec() * 0.008
		for i in 3:
			var ang := f_t + i * TAU / 3.0
			draw_line(fan_pos, fan_pos + Vector2(cos(ang), sin(ang)) * 16, Color(0.1, 0.12, 0.15), 3.5)

	# Window grid (multiple floors) with awnings and balcony details
	var rows: int = max(2, int((facade.size.y - 60.0) / 62.0))
	var cols: int = max(2, int((facade.size.x - 40.0) / 70.0))
	var step_x := (facade.size.x - 40.0) / float(max(1, cols - 1))
	var step_y := (facade.size.y - 80.0) / float(max(1, rows - 1))
	# Window grid (multiple floors) with larger, fewer windows for cleaner look
	# Reduce columns for wider windows when facade is narrow
	if facade.size.x < 240:
		cols = max(1, cols - 1)
	for r in range(rows):
		for c in range(cols):
			var wx := facade.position.x + 24.0 + float(c) * step_x
			var wy: float = facade.position.y + 28.0 + float(r) * step_y
			var w_w: float = float(clamp(facade.size.x / (float(cols) * 1.4), 18.0, 40.0))
			var w_h: float = float(clamp(facade.size.y / (float(rows) * 4.0), 14.0, 30.0))
			
			# SKIP if window overlaps with DOOR
			var current_win_rect := Rect2(wx, wy, w_w, w_h)
			if current_win_rect.intersects(door_rect):
				continue
			var is_lit := randf() < 0.40
			if is_lit:
				# warm lit window + soft glow
				draw_rect(Rect2(wx - 4, wy - 3, w_w + 8, w_h + 6), Color(1.0, 0.92, 0.6, 0.06), true)
				draw_rect(Rect2(wx - 1, wy - 1, w_w + 2, w_h + 2), Color(1.0, 0.9, 0.5, 0.04), true)
				draw_rect(Rect2(wx, wy, w_w, w_h), Color(0.96, 0.86, 0.58, 0.95), true)
			else:
				draw_rect(Rect2(wx, wy, w_w, w_h), body_color.darkened(0.14), true)
			# window frame and mullion (stronger for clarity)
			draw_rect(Rect2(wx, wy, w_w, w_h), body_color.lightened(0.32), false, 1.5)
			# weathering under the window
			if is_warehouse:
				_draw_weathering_streak(Vector2(wx + w_w * 0.5, wy + w_h), 15.0, Color(0, 0, 0, 0.15))

			draw_line(Vector2(wx + w_w * 0.5, wy), Vector2(wx + w_w * 0.5, wy + w_h), body_color.lightened(0.12), 1.0)
			# awning for select windows
			if r % 2 == 0 and c % 2 == 0:
				draw_rect(Rect2(wx - 8, wy - 10, w_w + 16, 8), roof_color.darkened(0.06), true)
				# awning highlight
				draw_line(Vector2(wx - 8, wy - 6), Vector2(wx + w_w + 8, wy - 6), roof_color.lightened(0.12), 1.2)
			# small balcony
			if r == int(rows/2) and facade.size.x > 180:
				draw_rect(Rect2(wx - 8, wy + w_h + 6, w_w + 16, 6), body_color.darkened(0.32), true)
				draw_line(Vector2(wx - 6, wy + w_h + 6), Vector2(wx + w_w + 6, wy + w_h + 6), body_color.lightened(0.05), 2.0)

	# Side trim and plinth to make buildings read as solid objects
	draw_rect(Rect2(facade.position.x - 6, facade.position.y + 8, 6, facade.size.y - 16), body_color.darkened(0.14), true)
	draw_rect(Rect2(facade.end.x, facade.position.y + 8, 6, facade.size.y - 16), body_color.darkened(0.14), true)
	draw_rect(Rect2(facade.position.x, facade.end.y - 12, facade.size.x, 12), body_color.darkened(0.36), true)

	# Small hanging sign near top-left of building
	if facade.size.x > 160:
		var sign_r := Rect2(facade.position.x + 12, facade.position.y + 10, 64, 20)
		draw_rect(sign_r, roof_color.darkened(0.06), true)
		draw_rect(sign_r, roof_color.lightened(0.18), false, 1.0)
		draw_string(ThemeDB.fallback_font, sign_r.position + Vector2(8, 14), "SHOP", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(1,1,1,0.9))

	# Final outline and slight highlight
	draw_rect(facade, body_color.lightened(0.18), false, 1.0)


func _draw_vehicle(rect: Rect2, body_color: Color) -> void:
	var bx  := rect.position.x
	var by  := rect.position.y
	var bw  := rect.size.x
	var bh  := rect.size.y
	var col_bright := body_color.lightened(0.55)
	var col_dark   := body_color.darkened(0.35)

	# === BÓNG ĐỔ + NEON UNDERGLOW ===
	draw_rect(Rect2(bx - 8, by + bh - 2, bw + 16, 18), Color(0, 0, 0, 0.50), true)
	draw_rect(Rect2(bx + 14, by + bh + 2, bw - 28, 8), Color(col_bright.r, col_bright.g, col_bright.b, 0.30), true)

	# === THÂN XE (Jittered for realism) ===
	if _active_map_id == "kho_hang":
		_draw_jittered_rect(Rect2(bx, by, bw, bh * 0.70), body_color, 0.8)
		# Add surface grime to vehicle
		_draw_grit_texture(Rect2(bx, by, bw, bh * 0.70), 0.04, Color(0, 0, 0, 0.2))
	else:
		draw_rect(Rect2(bx, by, bw, bh * 0.70), body_color, true)

	# Gầm tối
	draw_rect(Rect2(bx, by + bh * 0.70, bw, bh * 0.30), col_dark, true)
	
	# Dải highlight ngang thân xe
	draw_rect(Rect2(bx + 8, by + bh * 0.10, bw - 16, 5), Color(1, 1, 1, 0.12), true)
	# Đường chia cửa
	draw_rect(Rect2(bx + bw * 0.50 - 1, by + bh * 0.10, 2, bh * 0.58), col_dark, true)
	# Gờ skirt dưới thân
	draw_rect(Rect2(bx + 6, by + bh * 0.66, bw - 12, 6),  col_dark.darkened(0.15), true)
	draw_rect(Rect2(bx + 6, by + bh * 0.66, bw - 12, 2), Color(col_bright.r, col_bright.g, col_bright.b, 0.40), true)

	# === MUI XE ===
	var rx  := bx + bw * 0.18
	var ry  := by - bh * 0.28
	var rw  := bw * 0.50
	var rh  := bh * 0.36
	draw_rect(Rect2(rx, ry, rw, rh), body_color.darkened(0.20), true)
	# Viền chrome mui
	draw_rect(Rect2(rx, ry, rw, rh), Color(0.55, 0.55, 0.58, 0.40), false, 1.0)

	# === KÍNH XE (tối, phản chiếu mờ) ===
	var gx := rx + 5
	var gy := ry + 5
	var gw := rw - 10
	var gh := rh - 6
	draw_rect(Rect2(gx, gy, gw, gh), Color(0.04, 0.04, 0.08, 0.92), true)
	# Cột giữa kính (A-pillar)
	draw_rect(Rect2(gx + gw * 0.46, gy, 3, gh), body_color.darkened(0.28), true)
	# Phản chiếu chéo
	draw_line(Vector2(gx + 4, gy + 4),    Vector2(gx + gw * 0.28, gy + 3),  Color(1, 1, 1, 0.15), 2.0)
	draw_line(Vector2(gx + gw * 0.54, gy + 5), Vector2(gx + gw - 4, gy + 4), Color(1, 1, 1, 0.12), 1.2)

	# === ĐÈN ĐẦU (neon màu thân) ===
	draw_rect(Rect2(bx,      by + 6,  10, 10), col_bright, true)
	draw_rect(Rect2(bx - 6,  by + 4,  18, 14), Color(col_bright.r, col_bright.g, col_bright.b, 0.22), true)
	draw_rect(Rect2(bx + 2,  by + 8,   6,  6), Color(1, 1, 1, 0.70), true)

	# === ĐÈN HẬU đỏ ===
	draw_rect(Rect2(bx + bw - 10, by + 6,  10, 10), Color(0.85, 0.08, 0.08), true)
	draw_rect(Rect2(bx + bw - 16, by + 4,  18, 14), Color(0.9, 0.10, 0.10, 0.18), true)
	draw_rect(Rect2(bx + bw -  8, by + 8,   6,  6), Color(1.0,  0.50, 0.50, 0.60), true)

	# === GƯƠNG CHIẾU HẬU ===
	draw_rect(Rect2(bx + bw * 0.20 - 4, by - 2, 8, 5), body_color.darkened(0.30), true)
	draw_rect(Rect2(bx + bw * 0.76 - 4, by - 2, 8, 5), body_color.darkened(0.30), true)

	# === SPOILER SAU ===
	draw_rect(Rect2(rx + rw - 4, ry - 4, 10, 4), col_dark, true)
	draw_rect(Rect2(rx + rw - 2, ry - 8,  6, 4), Color(0.26, 0.26, 0.30), true)

	# === VẾT GỈ / BẢN THÂN MẢNG ===
	draw_rect(Rect2(bx + bw * 0.34, by + bh * 0.54, bw * 0.22, 4), Color(0.22, 0.14, 0.10, 0.50), true)

	# === BÁNH XE CHI TIẾT ===
	var tire_r := 11.0
	for wx2 in [bx + 22.0, bx + bw - 22.0]:
		# Lốp
		draw_circle(Vector2(wx2, by + bh), tire_r, Color(0.08, 0.08, 0.09))
		# Vành chrome
		draw_circle(Vector2(wx2, by + bh), tire_r - 3, Color(0.58, 0.58, 0.62))
		# Nan hoa
		for si in 5:
			var sa := float(si) * TAU / 5.0
			draw_line(
				Vector2(wx2, by + bh),
				Vector2(wx2 + cos(sa) * (tire_r - 3.5), (by + bh) + sin(sa) * (tire_r - 3.5)),
				Color(0.28, 0.28, 0.30), 1.5
			)
		# Hub neon nhỏ
		draw_circle(Vector2(wx2, by + bh), 3.5, Color(col_bright.r, col_bright.g, col_bright.b, 0.80))
		draw_circle(Vector2(wx2, by + bh), 2.0, Color(1, 1, 1, 0.90))

	# === VIỀN NGOÀI XE ===
	draw_rect(Rect2(bx, by, bw, bh), col_dark, false, 1.5)


func _draw_market_stall(rect: Rect2, body_color: Color, canopy_color: Color) -> void:
	draw_rect(rect, body_color, true)
	draw_rect(Rect2(rect.position.x, rect.position.y - 14.0, rect.size.x, 16.0), canopy_color, true)
	for i in range(0, int(rect.size.x), 28):
		draw_rect(Rect2(rect.position.x + i, rect.position.y - 14.0, 12, 16), canopy_color.lightened(0.2), true)


func _draw_lamp(position: Vector2, light_color: Color) -> void:
	# Chân đế (Base)
	draw_rect(Rect2(position.x - 6, position.y - 4, 12, 4), Color(0.15, 0.15, 0.18), true)
	
	# Thân cột (Pole)
	var pole_w := 4.0
	var pole_h := 85.0
	draw_rect(Rect2(position.x - pole_w/2, position.y - pole_h, pole_w, pole_h), Color(0.22, 0.22, 0.25), true)
	
	# Đầu đèn (Lamp Head / Reflector)
	var head_y := position.y - pole_h - 4
	var head_rect := Rect2(position.x - 10, head_y, 20, 8)
	draw_rect(head_rect, Color(0.28, 0.28, 0.32), true) # Vỏ đèn
	draw_rect(head_rect, Color(0.1, 0.1, 0.1, 0.3), false, 1.0) # Viền nhẹ
	
	# Ánh sáng (Light)
	var light_pos := Vector2(position.x, head_y + 4)
	# Hào quang (Glow)
	draw_circle(light_pos, 24.0, Color(light_color.r, light_color.g, light_color.b, 0.12))
	draw_circle(light_pos, 12.0, Color(light_color.r, light_color.g, light_color.b, 0.25))
	# Tim đèn (Bulb)
	draw_circle(light_pos, 5.0, light_color)
	draw_circle(light_pos, 2.0, Color(1, 1, 1, 0.8)) # Điểm nhấn sáng trắng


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
	var grid_style: Dictionary = MAP_GRID_STYLES.get(_active_map_id, MAP_GRID_STYLES.get("khu_tu_tri", {}))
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


func _draw_container_block(rect: Rect2, color: Color) -> void:
	# 0. Grounding (AO Shadow)
	_draw_ao_shadow(rect)
	
	# 1. 3D Depth Edges
	var depth_val := 10.0
	var side_col := color.darkened(0.35)
	var top_col := color.darkened(0.15)
	
	# Side Face
	var side_pts := PackedVector2Array([
		rect.end,
		rect.end + Vector2(depth_val, -depth_val),
		Vector2(rect.end.x + depth_val, rect.position.y - depth_val),
		Vector2(rect.end.x, rect.position.y)
	])
	draw_colored_polygon(side_pts, side_col)
	
	# Top Face
	var top_pts := PackedVector2Array([
		rect.position,
		rect.position + Vector2(depth_val, -depth_val),
		Vector2(rect.end.x + depth_val, rect.position.y - depth_val),
		Vector2(rect.end.x, rect.position.y)
	])
	draw_colored_polygon(top_pts, top_col)

	# 2. Main Body with Metal Gradient (Jittered for metal sheet feel)
	_draw_jittered_rect(rect, color, 1.2)
	
	for i in range(0, int(rect.size.y), 6):
		var t := float(i) / rect.size.y
		var stripe_col := color.lerp(color.darkened(0.25), t)
		draw_rect(Rect2(rect.position.x, rect.position.y + i, rect.size.x, 6), stripe_col, true)
	
	# SURFACE NOISE (Rust & Scratches)
	_draw_grit_texture(rect, 0.06, Color(0, 0, 0, 0.18))
	if randf() > 0.5:
		# Rust patch
		draw_circle(rect.position + rect.size * 0.4, 15.0, Color(0.45, 0.25, 0.1, 0.12))

	# Border frame
	draw_rect(rect, color.darkened(0.4), false, 1.2)

	# 3. Horizontal Support Beams (Thanh gia cố)
	var beam_h := 6.0
	for by in [rect.position.y + 10, rect.position.y + rect.size.y * 0.5 - 3, rect.end.y - 12]:
		draw_rect(Rect2(rect.position.x, by, rect.size.x, beam_h), color.lightened(0.08), true)
		draw_rect(Rect2(rect.position.x, by + beam_h, rect.size.x, 1.0), color.darkened(0.5), true)

	# 4. Vertical Corrugation (Dập nổi dọc)
	for x in range(int(rect.position.x) + 12, int(rect.end.x) - 12, 16):
		draw_line(Vector2(x, rect.position.y + 2), Vector2(x, rect.end.y - 2), color.darkened(0.3), 1.0)
		draw_line(Vector2(x + 1, rect.position.y + 2), Vector2(x + 1, rect.end.y - 2), color.lightened(0.06), 1.0)

	# 5. Identification Text (Identifier - RESTORED)
	var text_pos := rect.position + Vector2(15, 30)
	var id_str := "WH-" + str(abs(int(rect.position.x + rect.position.y)) % 99 + 1).pad_zeros(2)
	draw_string(ThemeDB.fallback_font, text_pos + Vector2(1,1), id_str, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0,0,0,0.4)) # Shadow
	draw_string(ThemeDB.fallback_font, text_pos, id_str, HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(1,1,1,0.7)) # Main text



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


func _draw_container_truck(pos: Vector2, container_color: Color, flip: bool) -> void:
	var dir := 1.0 if !flip else -1.0
	var truck_w := 380.0
	var cab_w := 90.0
	var cont_w := 280.0
	var truck_h := 95.0
	
	# 1. Shadow
	draw_rect(Rect2(pos.x - truck_w*0.5, pos.y + 2, truck_w, 15), Color(0, 0, 0, 0.4), true)
	
	# 2. Chassis (Khung gầm)
	draw_rect(Rect2(pos.x - truck_w*0.5, pos.y - 15, truck_w, 15), Color(0.1, 0.1, 0.12), true)
	
	# 3. Cabin (Đầu kéo - Jittered)
	var cab_x := pos.x - truck_w*0.5 if !flip else pos.x + truck_w*0.5 - cab_w
	var cab_rect := Rect2(cab_x, pos.y - truck_h, cab_w, truck_h)
	_draw_jittered_rect(cab_rect, Color(0.15, 0.18, 0.22), 1.0)
	draw_rect(cab_rect, Color(0.05, 0.05, 0.05), false, 1.2)
	
	# Cabin window
	var win_x := cab_x + (cab_w * 0.55 if !flip else 5.0)
	draw_rect(Rect2(win_x, pos.y - truck_h + 12, cab_w * 0.4, 30), Color(0.05, 0.08, 0.15, 0.95), true)
	
	# Grille & Lights
	var grille_x := cab_x + (0.0 if !flip else cab_w - 5.0)
	draw_rect(Rect2(grille_x, pos.y - 40, 5, 25), Color(0.05, 0.05, 0.05), true)
	draw_rect(Rect2(grille_x, pos.y - 15, 8, 8), Color(1, 1, 0.8, 0.8), true) # Headlight
	
	# 4. Container (Thùng hàng)
	var cont_x := pos.x - truck_w*0.5 + (cab_w + 10.0 if !flip else 0.0)
	_draw_container_block(Rect2(cont_x, pos.y - truck_h - 10, cont_w, 90), container_color)
	
	# 5. Wheels
	var wheel_radius := 14.0
	var wheels := [pos.x - truck_w*0.4, pos.x - truck_w*0.1, pos.x + truck_w*0.2, pos.x + truck_w*0.4]
	for wx in wheels:
		draw_circle(Vector2(wx, pos.y), wheel_radius, Color(0.05, 0.05, 0.05))
		draw_circle(Vector2(wx, pos.y), wheel_radius*0.6, Color(0.25, 0.25, 0.25))


func _draw_warehouse_roofline(pos: Vector2, width: float, height: float, color: Color) -> void:
	# Sawtooth roof (Mái răng cưa công nghiệp)
	var pts := PackedVector2Array()
	var teeth := 4
	var tooth_w := width / teeth
	pts.append(pos + Vector2(0, height))
	for i in range(teeth):
		pts.append(pos + Vector2(i * tooth_w, 0))
		pts.append(pos + Vector2((i + 1) * tooth_w, height * 0.4))
	pts.append(pos + Vector2(width, height))
	draw_colored_polygon(pts, color)
	
	# Chimney/Ventilator
	draw_rect(Rect2(pos.x + width * 0.7, pos.y - 40, 30, 60), color.darkened(0.2), true)
	draw_rect(Rect2(pos.x + width * 0.68, pos.y - 42, 34, 10), color.darkened(0.4), true)


func _draw_security_booth(pos: Vector2, color: Color) -> void:
	# Small guard shack (Nhà bảo vệ)
	var booth_w := 60.0
	var booth_h := 80.0
	# Shadow
	draw_rect(Rect2(pos.x + 4, pos.y + booth_h - 4, booth_w, 8), Color(0, 0, 0, 0.4), true)
	# Body
	draw_rect(Rect2(pos, Vector2(booth_w, booth_h)), color, true)
	draw_rect(Rect2(pos, Vector2(booth_w, booth_h)), color.darkened(0.3), false, 1.5)
	# Window
	draw_rect(Rect2(pos.x + 10, pos.y + 10, booth_w - 20, 30), Color(0.1, 0.2, 0.3), true)
	# Roof
	draw_rect(Rect2(pos.x - 6, pos.y - 8, booth_w + 12, 12), color.lightened(0.2), true)
	# Barrier arm (Thanh chắn barrier)
	draw_line(pos + Vector2(booth_w, booth_h - 20), pos + Vector2(booth_w + 120, booth_h - 20), Color(0.8, 0.1, 0.1), 6.0)
	for i in range(0, 120, 20):
		draw_line(pos + Vector2(booth_w + i, booth_h - 20), pos + Vector2(booth_w + i + 10, booth_h - 20), Color.WHITE, 6.0)


func _draw_cargo_stack(pos: Vector2, color: Color) -> void:
	# Stacks of cardboard boxes and sacks (Hàng hóa lưu kho)
	# Large Box
	draw_rect(Rect2(pos + Vector2(0, -50), Vector2(60, 50)), color, true)
	draw_rect(Rect2(pos + Vector2(0, -50), Vector2(60, 50)), color.darkened(0.3), false, 1.0)
	draw_line(pos + Vector2(5, -25), pos + Vector2(55, -25), color.darkened(0.4), 1.0) # Tape
	
	# Sacks (Bao gạo/hàng)
	var sack_col := Color(0.6, 0.55, 0.45)
	for i in range(2):
		var sx := pos.x + 70 + i * 45
		var pts := PackedVector2Array([
			Vector2(sx, pos.y),
			Vector2(sx + 40, pos.y),
			Vector2(sx + 35, pos.y - 40),
			Vector2(sx + 5, pos.y - 40)
		])
		draw_colored_polygon(pts, sack_col)
		draw_circle(Vector2(sx + 20, pos.y - 42), 6.0, sack_col.darkened(0.1)) # Tied top
	
	# Ground Shadow
	draw_rect(Rect2(pos.x, pos.y - 2, 120, 6), Color(0, 0, 0, 0.3), true)


func _draw_gantry_crane(pos: Vector2, color: Color) -> void:
	# Keep helper but we will likely call it less or not at all
	pass


func _draw_industrial_tank(rect: Rect2, color: Color) -> void:
	# Ground shadow
	draw_rect(Rect2(rect.position.x + 5, rect.end.y - 2, rect.size.x - 10, 8), Color(0, 0, 0, 0.4), true)
	# Cylindrical body
	draw_rect(rect, color, true)
	# Highlights/Gradients
	draw_rect(Rect2(rect.position.x + 2, rect.position.y, 4, rect.size.y), Color.WHITE.lerp(color, 0.5), true)
	# Metal bands
	for y in [rect.position.y + 10, rect.end.y - 10]:
		draw_line(Vector2(rect.position.x, y), Vector2(rect.end.x, y), Color(0.1, 0.1, 0.1), 2.0)


func _draw_industrial_skyline(world_size: Vector2) -> void:
	# Far background silhouettes for depth
	var sky_col := Color(0.02, 0.03, 0.05)
	for i in range(5):
		var sx := 100 + i * 500
		var sw := 300.0
		var sh := 400.0 + (i % 3) * 100
		var s_rect := Rect2(sx, 100, sw, sh)
		draw_rect(s_rect, sky_col.lightened(0.02), true)
		# Chimneys on silhouettes
		draw_rect(Rect2(sx + sw * 0.7, 100 - 40, 30, 40), sky_col.lightened(0.02), true)


func _draw_ao_shadow(rect: Rect2) -> void:
	# Soft grounding shadow (Ambient Occlusion) at the base of objects
	var shadow_h := 12.0
	var shadow_rect := Rect2(rect.position.x, rect.end.y - shadow_h * 0.5, rect.size.x, shadow_h)
	for i in range(4):
		var alpha := 0.25 - i * 0.05
		draw_rect(shadow_rect.grow(i * 2), Color(0, 0, 0, alpha), true)


func _draw_grit_texture(rect: Rect2, density: float, color: Color) -> void:
	# Adds sparse grain/noise to break flat surfaces
	var rng = RandomNumberGenerator.new()
	rng.seed = int(rect.position.x + rect.position.y + rect.size.x)
	var area := rect.size.x * rect.size.y
	var count := int(area * density * 0.01)
	for i in range(min(count, 200)): # Cap to avoid performance hit
		var px := rect.position.x + rng.randf() * rect.size.x
		var py := rect.position.y + rng.randf() * rect.size.y
		var psize := rng.randf_range(1.0, 3.0)
		draw_rect(Rect2(px, py, psize, psize), color, true)


func _draw_weathering_streak(pos: Vector2, length: float, color: Color) -> void:
	# Draws a vertical stain/leak streak
	var width := 3.0
	for i in range(3):
		var alpha := color.a * (1.0 - i * 0.3)
		var c := Color(color.r, color.g, color.b, alpha)
		draw_line(pos + Vector2(i*2 - 2, 0), pos + Vector2(i*2 - 2, length * (1.1 - i*0.1)), c, 1.5)


func _draw_jittered_rect(rect: Rect2, color: Color, jitter: float) -> void:
	# Draws a rectangle with slightly irregular corners
	var rng = RandomNumberGenerator.new()
	rng.seed = int(rect.position.x + rect.position.y)
	var pts := PackedVector2Array([
		rect.position + Vector2(rng.randf_range(-jitter, jitter), rng.randf_range(-jitter, jitter)),
		Vector2(rect.end.x, rect.position.y) + Vector2(rng.randf_range(-jitter, jitter), rng.randf_range(-jitter, jitter)),
		rect.end + Vector2(rng.randf_range(-jitter, jitter), rng.randf_range(-jitter, jitter)),
		Vector2(rect.position.x, rect.end.y) + Vector2(rng.randf_range(-jitter, jitter), rng.randf_range(-jitter, jitter))
	])
	draw_colored_polygon(pts, color)


func _draw_hydraulic_piston(rect: Rect2, color: Color) -> void:
	# Outer casing (Painted metal)
	draw_rect(rect, color, true)
	draw_rect(rect, color.darkened(0.4), false, 1.0)
	# Shiny inner rod (Chrome/Silver) - occupying bottom half usually
	var rod_w := rect.size.x * 0.6
	var rod_rect := Rect2(rect.position.x + (rect.size.x - rod_w) * 0.5, rect.position.y + rect.size.y * 0.3, rod_w, rect.size.y * 0.7)
	draw_rect(rod_rect, Color(0.85, 0.88, 0.9), true)
	# Rod highlight
	draw_line(Vector2(rod_rect.position.x + 1, rod_rect.position.y), Vector2(rod_rect.position.x + 1, rod_rect.end.y), Color(1, 1, 1, 0.5), 1.0)


func _draw_caution_stripes(rect: Rect2) -> void:
	# Industrial safety stripes (Yellow/Black)
	draw_rect(rect, Color(0.08, 0.08, 0.08), true) # Base black
	var stripe_w := 10.0
	for i in range(-5, int(rect.size.x / stripe_w) + 5, 2):
		var x := rect.position.x + i * stripe_w
		var pts := PackedVector2Array([
			Vector2(x, rect.position.y),
			Vector2(x + stripe_w, rect.position.y),
			Vector2(x + stripe_w - 10, rect.end.y),
			Vector2(x - 10, rect.end.y)
		])
		# Simple intersection with rect to keep it clean
		var clipped_pts := PackedVector2Array()
		for p in pts:
			clipped_pts.append(Vector2(clamp(p.x, rect.position.x, rect.end.x), clamp(p.y, rect.position.y, rect.end.y)))
		draw_colored_polygon(clipped_pts, Color(0.85, 0.72, 0.05))


func _draw_soft_splotch(pos: Vector2, radius: float, color: Color) -> void:
	# Draws a very soft, blended splotch using concentric circles with decreasing alpha
	for i in range(8):
		var r := radius * (1.0 - i * 0.1)
		var alpha := color.a * (i * 0.15)
		draw_circle(pos, r, Color(color.r, color.g, color.b, alpha))


func _draw_organic_blob(pos: Vector2, radius: float, color: Color, seed_val: int) -> void:
	# Draws an irregular polygon instead of a circle
	var rng = RandomNumberGenerator.new()
	rng.seed = seed_val
	var pts := PackedVector2Array()
	var sides := 8
	for i in range(sides):
		var ang := float(i) / sides * TAU
		var d := radius * (0.8 + rng.randf() * 0.4)
		pts.append(pos + Vector2(cos(ang), sin(ang)) * d)
	
	# Base blob
	draw_colored_polygon(pts, color)
	# Soft edge overlay
	for i in range(3):
		var alpha := color.a * 0.3
		var fade_pts := PackedVector2Array()
		for p in pts:
			fade_pts.append(pos + (p - pos) * (1.0 + i * 0.1))
		draw_polyline(fade_pts, Color(color.r, color.g, color.b, alpha), 2.0)


func _draw_ground_grime(pos: Vector2, size: Vector2) -> void:
	# Oil spills, concrete cracks, and puddles
	var rng = RandomNumberGenerator.new()
	rng.seed = int(pos.x + pos.y)
	
	# Oil stain
	if rng.randf() > 0.5:
		draw_circle(pos, size.x * 0.5, Color(0.02, 0.02, 0.03, 0.45))
		draw_circle(pos + Vector2(2, 2), size.x * 0.3, Color(0.05, 0.05, 0.08, 0.3))
	
	# Concrete crack
	var pts := PackedVector2Array()
	var cur := pos - size * 0.5
	for i in 5:
		pts.append(cur)
		cur += Vector2(rng.randf_range(5, 15), rng.randf_range(-5, 5))
	for i in range(pts.size() - 1):
		draw_line(pts[i], pts[i+1], Color(0.08, 0.08, 0.1, 0.6), 1.2)


func _draw_wall_prop(facade_rect: Rect2) -> void:
	# Add AC units and ladders to building facades
	var ac_col := Color(0.3, 0.32, 0.35)
	# AC Unit
	var ac_rect := Rect2(facade_rect.position.x + facade_rect.size.x * 0.15, facade_rect.position.y + 100, 32, 24)
	draw_rect(ac_rect, ac_col, true)
	draw_rect(ac_rect, ac_col.darkened(0.2), false, 1.2)
	for i in 3:
		draw_line(Vector2(ac_rect.position.x + 4, ac_rect.position.y + 6 + i*6), Vector2(ac_rect.end.x - 4, ac_rect.position.y + 6 + i*6), ac_col.darkened(0.4), 1.0)
	
	# Ladder (External)
	var x_ladder := facade_rect.end.x - 20
	for y in range(int(facade_rect.position.y), int(facade_rect.end.y), 15):
		draw_line(Vector2(x_ladder - 8, y), Vector2(x_ladder + 8, y), Color(0.15, 0.15, 0.18), 2.0)
	draw_line(Vector2(x_ladder - 8, facade_rect.position.y), Vector2(x_ladder - 8, facade_rect.end.y), Color(0.1, 0.1, 0.1), 3.0)
	draw_line(Vector2(x_ladder + 8, facade_rect.position.y), Vector2(x_ladder + 8, facade_rect.end.y), Color(0.1, 0.1, 0.1), 3.0)


func _draw_vn_flag(pos: Vector2, size: float) -> void:
	# Vietnamese National Flag
	var ratio := 2.0 / 3.0
	var flag_rect := Rect2(pos.x - size*0.5, pos.y - (size*ratio)*0.5, size, size*ratio)
	
	# Flag Pole (Simple line)
	draw_line(Vector2(flag_rect.position.x, flag_rect.end.y), Vector2(flag_rect.position.x, flag_rect.end.y + size * 1.5), Color(0.15, 0.15, 0.15), 2.0)
	
	# Red Field
	draw_rect(flag_rect, Color(0.86, 0.08, 0.24), true) # Red
	
	# Yellow Star
	var star_center := flag_rect.get_center()
	var star_r := size * 0.22
	var star_pts := PackedVector2Array()
	for i in range(10):
		var ang := i * PI * 2 / 10.0 - PI/2.0
		var r := star_r if i % 2 == 0 else star_r * 0.4
		star_pts.append(star_center + Vector2(cos(ang), sin(ang)) * r)
	draw_colored_polygon(star_pts, Color(1, 0.84, 0)) # Yellow


func _draw_industrial_dumpster(rect: Rect2, color: Color) -> void:
	# Metal Trash Container
	var bx := rect.position.x
	var by := rect.position.y
	_draw_jittered_rect(rect, color, 1.2)
	# Lids
	draw_rect(Rect2(bx, by - 5, rect.size.x, 8), color.darkened(0.2), true)
	# Metal Side ribs
	for i in range(4, int(rect.size.x) - 4, 15):
		draw_line(Vector2(bx + i, by), Vector2(bx + i, rect.end.y), color.darkened(0.35), 2.0)
	# Rust and Grime
	_draw_soft_splotch(rect.position + Vector2(10, 15), 15.0, Color(0.4, 0.2, 0.05, 0.15))
	_draw_grit_texture(rect, 0.08, Color(0, 0, 0, 0.15))
	# Ground shadow
	_draw_soft_splotch(Vector2(bx + rect.size.x * 0.5, rect.end.y + 2), rect.size.x * 0.6, Color(0, 0, 0, 0.15))


func _draw_concrete_barrier(pos: Vector2) -> void:
	# Jersey Barrier (Concrete traffic block)
	var bw := 80.0
	var bh := 35.0
	var pts := PackedVector2Array([
		pos,
		pos + Vector2(bw, 0),
		pos + Vector2(bw - 15, -bh),
		pos + Vector2(15, -bh)
	])
	draw_colored_polygon(pts, Color(0.25, 0.25, 0.28))
	draw_polyline(pts, Color(0.15, 0.15, 0.18), 1.2)
	# Concrete weathering
	_draw_soft_splotch(pos + Vector2(bw * 0.5, -bh * 0.5), 25.0, Color(0, 0, 0, 0.08))
	# Striped hazard marking (subtle)
	for i in range(2):
		draw_line(pos + Vector2(20 + i*30, -10), pos + Vector2(30 + i*30, -25), Color(0.7, 0.6, 0.1, 0.4), 4.0)


func _draw_electric_cabinet(rect: Rect2) -> void:
	# Detailed Power Box
	var grey := Color(0.2, 0.22, 0.25)
	_draw_jittered_rect(rect, grey, 0.8)
	# Door panel
	draw_rect(rect.grow(-4), grey.darkened(0.15), true)
	# Warning Sign (Yellow triangle hint)
	var tx := rect.position.x + rect.size.x * 0.5
	var ty := rect.position.y + rect.size.y * 0.4
	var tri := PackedVector2Array([Vector2(tx, ty - 8), Vector2(tx - 8, ty + 6), Vector2(tx + 8, ty + 6)])
	draw_colored_polygon(tri, Color(0.8, 0.7, 0.1))
	# Vents
	for i in 3:
		draw_line(Vector2(rect.position.x + 8, rect.end.y - 15 + i*4), Vector2(rect.end.x - 8, rect.end.y - 15 + i*4), Color(0,0,0,0.3), 1.0)
	# Grounding cables
	draw_line(Vector2(rect.position.x + 10, rect.end.y), Vector2(rect.position.x + 10, rect.end.y + 12), Color(0.05, 0.05, 0.05), 1.5)


func _draw_hi_fi_forklift(rect: Rect2, color: Color) -> void:
	# PRESTIGE OVERHAUL - No more plastic geometry
	var bx := rect.position.x
	var by := rect.position.y
	var bw := rect.size.x
	var bh := rect.size.y
	var col_dark := color.darkened(0.4)
	var col_bright := color.lightened(0.2)
	
	# 0. Grounding Shadow
	draw_rect(Rect2(bx - 10, by + bh - 4, bw + 20, 12), Color(0, 0, 0, 0.45), true)
	
	# 1. Main Chassis & Counterweight (High Grit)
	var chassis_rect := Rect2(bx + 10, by + bh * 0.35, bw - 20, bh * 0.55)
	_draw_jittered_rect(chassis_rect, color, 1.2)
	_draw_grit_texture(chassis_rect, 0.15, Color(0, 0, 0, 0.25)) # Dirty surface
	
	# Back Counterweight (Thanh đối trọng phía sau)
	var cw_rect := Rect2(bx, by + bh * 0.25, 20, bh * 0.65)
	draw_rect(cw_rect, col_dark, true)
	_draw_caution_stripes(Rect2(cw_rect.position.x, cw_rect.position.y + 10, cw_rect.size.x, 30))
	
	# 2. Operator Cabin (Detailed)
	# Roll Cage (Khung bảo vệ)
	var cage_col := Color(0.12, 0.12, 0.15)
	var cage_x1 := bx + 18
	var cage_x2 := bx + 55
	var cage_top := by + 5
	var cage_base := by + bh * 0.35
	# Main pillars
	draw_line(Vector2(cage_x1, cage_top), Vector2(cage_x1, cage_base), cage_col, 3.5)
	draw_line(Vector2(cage_x2, cage_top), Vector2(cage_x2, cage_base), cage_col, 3.5)
	draw_line(Vector2(cage_x1, cage_top), Vector2(cage_x2, cage_top), cage_col, 3.5)
	# Seat & Steering
	draw_rect(Rect2(bx + 20, by + bh * 0.28, 22, 10), Color(0.1, 0.1, 0.1), true) # Seat
	draw_rect(Rect2(bx + 25, by + bh * 0.18, 5, 20), Color(0.15, 0.15, 0.15), true) # Backrest
	draw_line(Vector2(bx + 48, by + bh * 0.25), Vector2(bx + 52, by + bh * 0.35), Color(0.1, 0.1, 0.1), 2.0) # Column
	draw_circle(Vector2(bx + 48, by + bh * 0.25), 6.0, Color(0.05, 0.05, 0.05)) # Wheel
	
	# 3. Hydraulics & Mast (The "Machine" core)
	var mast_x := bx + bw - 18
	var mast_rect1 := Rect2(mast_x, by - 5, 10, bh * 0.95)
	var mast_rect2 := Rect2(mast_x + 12, by - 5, 10, bh * 0.95)
	draw_rect(mast_rect1, Color(0.2, 0.2, 0.22), true)
	draw_rect(mast_rect2, Color(0.2, 0.2, 0.22), true)
	
	# Hydraulic Pistons (Thanh thủy lực sáng bóng)
	_draw_hydraulic_piston(Rect2(mast_x + 2, by + bh * 0.4, 6, bh * 0.4), Color(0.15, 0.15, 0.18))
	_draw_hydraulic_piston(Rect2(mast_x + 14, by + bh * 0.4, 6, bh * 0.4), Color(0.15, 0.15, 0.18))
	
	# 4. Forks (Càng nâng - Weathered Metal)
	var forks_y := by + bh * 0.85
	var forks_pts := PackedVector2Array([
		Vector2(mast_x - 5, forks_y),
		Vector2(bx + bw + 45, forks_y),
		Vector2(bx + bw + 45, forks_y + 6),
		Vector2(mast_x - 5, forks_y + 8)
	])
	draw_colored_polygon(forks_pts, Color(0.18, 0.18, 0.2))
	# Metal Edge Wear (Highlights on the tip of the forks)
	draw_line(Vector2(bx + bw + 10, forks_y + 1), Vector2(bx + bw + 43, forks_y + 1), Color(1, 1, 1, 0.25), 1.5)
	_draw_caution_stripes(Rect2(mast_x - 4, forks_y - 20, 8, 20)) # Warning zone on fork base
	
	# 5. Engine & Wheels
	# Exhaust pipe (Ốp ống xả)
	draw_rect(Rect2(bx + 5, by + 15, 8, 20), Color(0.1, 0.1, 0.1), true)
	draw_rect(Rect2(bx + 7, by + 5, 4, 15), Color(0.05, 0.05, 0.05), true)
	
	# Beacon light (Orange)
	draw_rect(Rect2(cage_x2 - 5, cage_top - 8, 10, 8), Color(0.8, 0.4, 0.05), true)
	draw_circle(Vector2(cage_x2, cage_top - 4), 6.0, Color(1, 0.6, 0.1, 0.2)) # Glow
	
	# Heavy Duty Wheels
	for wx in [bx + 25, bx + bw - 25]:
		draw_circle(Vector2(wx, by + bh), 14.0, Color(0.06, 0.06, 0.08)) # Tire
		draw_circle(Vector2(wx, by + bh), 8.0, Color(0.2, 0.22, 0.25)) # Hub
		# Bolts on hub
		for i in 4:
			var ang := i * TAU / 4.0
			draw_circle(Vector2(wx, by + bh) + Vector2(cos(ang), sin(ang)) * 5, 1.5, Color(0.1, 0.1, 0.1))
	
	# 6. Final Dithering/Grease Pass
	_draw_grit_texture(chassis_rect, 0.05, Color(0.4, 0.2, 0.05, 0.12)) # Rust/Grease spots


func _draw_cargo_cluster(pos: Vector2) -> void:
	# ORGANIC CARGO - No more geometric patterns or radiating lines
	var rng = RandomNumberGenerator.new()
	rng.seed = int(pos.x + pos.y)
	
	# 1. Pallet (Painterly Wood)
	var pallet_rect := Rect2(pos.x, pos.y + 5, 120, 15)
	_draw_jittered_rect(pallet_rect, Color(0.38, 0.28, 0.18), 1.0)
	# Continuous, irregular grain instead of bars
	for i in range(4):
		var gy := pos.y + 7 + i * 3
		var pts := PackedVector2Array()
		for x in range(0, 121, 20):
			pts.append(Vector2(pos.x + x, gy + rng.randf_range(-1, 1)))
		draw_polyline(pts, Color(0.2, 0.15, 0.1, 0.3), 1.0)
	
	# 2. Cardboard Box (Soft-edged wear)
	var box_rect := Rect2(pos.x + 10, pos.y - 70, 80, 70)
	var box_col := Color(0.65, 0.55, 0.42)
	_draw_jittered_rect(box_rect, box_col, 1.5)
	# Soft edge scuffing (using blobs, not circles)
	_draw_soft_splotch(box_rect.position + Vector2(5, 5), 12.0, Color(1.0, 0.9, 0.8, 0.15))
	_draw_soft_splotch(Vector2(box_rect.end.x, box_rect.position.y) + Vector2(-5, 5), 10.0, Color(1.0, 0.9, 0.8, 0.12))
	# Subtle dirt
	_draw_grit_texture(box_rect, 0.08, Color(0, 0, 0, 0.1))
	
	# 3. Sacks (Organic lumpy forms)
	for i in 2:
		var s_pos := pos + Vector2(-30 + i*20, -18 - i*10)
		var s_col := Color(0.82, 0.78, 0.7)
		# No more circles or radiating lines!
		_draw_organic_blob(s_pos, 22.0, s_col, int(s_pos.x + s_pos.y))
		# Blended shading layers
		_draw_soft_splotch(s_pos + Vector2(-4, -4), 10.0, Color(1, 1, 1, 0.1))
		_draw_soft_splotch(s_pos + Vector2(4, 4), 12.0, Color(0, 0, 0, 0.08))
		# Tiny tie knot
		draw_circle(s_pos + Vector2(0, -22), 5.0, s_col.darkened(0.2))

	# 4. Ground Blending (Soft AO)
	_draw_soft_splotch(pos + Vector2(40, 10), 100.0, Color(0, 0, 0, 0.12))


func _draw_industrial_puddle(rect: Rect2) -> void:
	# Reflective ground puddle with dark edges
	var puddle_col := Color(0.08, 0.1, 0.15, 0.4)
	draw_rect(rect, puddle_col, true)
	draw_rect(rect, Color(0.02, 0.02, 0.05, 0.5), false, 1.5) # Dark edge
	# Subtle light streak reflection
	draw_line(Vector2(rect.position.x + 5, rect.position.y + 5), Vector2(rect.end.x - 5, rect.position.y + 8), Color(0.5, 0.6, 0.8, 0.12), 2.0)


func _draw_hi_fi_building(rect: Rect2, color: Color) -> void:
	# Specialized building with weathering and industrial add-ons
	_draw_building(rect, color, color.darkened(0.2))
	
	# 1. Weathering (Vertical streaks)
	for i in range(5):
		var sx := rect.position.x + 50 + i * 80
		var grad_rect := Rect2(sx, rect.position.y, 4, rect.size.y * 0.7)
		draw_rect(grad_rect, Color(0, 0, 0, 0.08), true)
	
	# 2. Pipe network on wall
	var pipe_col := Color(0.2, 0.22, 0.25)
	var px := rect.position.x - 5
	draw_line(Vector2(px, rect.position.y + 40), Vector2(rect.end.x + 5, rect.position.y + 40), pipe_col, 4.0)
	draw_line(Vector2(px + 40, rect.position.y + 40), Vector2(px + 40, rect.end.y), pipe_col, 4.0)
	
	# 3. Electrical Transformer box
	var e_rect := Rect2(rect.position.x + 20, rect.end.y - 100, 40, 60)
	draw_rect(e_rect, Color(0.15, 0.15, 0.18), true)
	draw_rect(e_rect, Color(0.8, 0.8, 0.1, 0.6), false, 1.2) # High voltage symbol hint
	
	# 4. Roof Ventilators (Spinning turbine)
	for vx in [rect.position.x + 60, rect.position.x + rect.size.x - 60]:
		draw_circle(Vector2(vx, rect.position.y - 20), 12.0, Color(0.1, 0.1, 0.12))
		draw_rect(Rect2(vx - 14, rect.position.y - 25, 28, 6), Color(0.25, 0.25, 0.28), true)


func _draw_overhead_wires(p1: Vector2, p2: Vector2, color: Color) -> void:
	# Drawing sagging wires (Bezier curves)
	var mid := (p1 + p2) * 0.5 + Vector2(0, 30.0)
	var pts := PackedVector2Array()
	var steps := 10
	for i in range(steps + 1):
		var t := i / float(steps)
		var q0 := p1.lerp(mid, t)
		var q1 := mid.lerp(p2, t)
		pts.append(q0.lerp(q1, t))
	
	for i in range(pts.size() - 1):
		draw_line(pts[i], pts[i+1], color, 1.2)


func _draw_chain_link_fence(rect: Rect2, color: Color) -> void:
	# 1. Main Posts (Cọc hàng rào)
	for x in range(int(rect.position.x), int(rect.end.x) + 1, 200):
		var post_rect := Rect2(x - 4, rect.position.y, 8, rect.size.y)
		draw_rect(post_rect, color.darkened(0.2), true)
		draw_rect(post_rect, Color.WHITE.lerp(color, 0.7), false, 1.0) # Side highlight
	
	# 2. Horizontal Rails
	draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, 6), color.darkened(0.1), true)
	draw_rect(Rect2(rect.position.x, rect.end.y - 6, rect.size.x, 6), color.darkened(0.1), true)
	
	# 3. Chain Link Mesh (Lưới thép)
	var step := 15.0
	for x in range(int(rect.position.x), int(rect.end.x), int(step)):
		for y in range(int(rect.position.y), int(rect.end.y), int(step)):
			# Draw diamond pattern
			draw_line(Vector2(x, y), Vector2(x + step, y + step), color, 0.5)
			draw_line(Vector2(x + step, y), Vector2(x, y + step), color, 0.5)


func _draw_metal_plate(rect: Rect2, color: Color) -> void:
	# Metal base
	draw_rect(rect, color, true)
	# Structural frame
	draw_rect(rect, color.darkened(0.2), false, 1.0)
	# Rivets/Bolts
	var bolt_col := color.lightened(0.3)
	for offset in [Vector2(4, 4), Vector2(rect.size.x-4, 4), Vector2(4, rect.size.y-4), Vector2(rect.size.x-4, rect.size.y-4)]:
		draw_circle(rect.position + offset, 1.5, bolt_col)
	# Grip texture (Cross-hatch)
	for i in range(2, int(rect.size.x), 6):
		draw_line(rect.position + Vector2(i, 2), rect.position + Vector2(i, rect.size.y-2), color.darkened(0.15), 0.5)


func _draw_volumetric_beam(pos: Vector2, color: Color, angle: float = 0.0, length: float = 400.0, width: float = 120.0) -> void:
	var beam_color := Color(color.r, color.g, color.b, 0.15)
	var end_color := Color(color.r, color.g, color.b, 0.0)
	
	var dir := Vector2.DOWN.rotated(angle)
	var perp := dir.rotated(PI/2)
	
	var pts := PackedVector2Array([
		pos - perp * width * 0.15,
		pos + perp * width * 0.15,
		pos + dir * length + perp * width * 0.5,
		pos + dir * length - perp * width * 0.5
	])
	
	var colors := PackedColorArray([beam_color, beam_color, end_color, end_color])
	draw_primitive(pts, colors, PackedVector2Array())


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
	var palette: Dictionary = MAP_ZONE_COLORS.get(_active_map_id, MAP_ZONE_COLORS.get("khu_tu_tri", {}))
	var bg_color: Color = palette.get("bg", Color(0.1, 0.08, 0.14))
	var uses_bespoke_background: bool = ["khu_tu_tri", "kho_hang", "ben_cang_den"].has(_active_map_id)
	draw_rect(Rect2(Vector2.ZERO, world_size), bg_color, true)
	var background_texture: Texture2D = _get_map_background_texture(_active_map_id)
	if background_texture != null and _active_map_id != "ben_cang_den":
		draw_texture_rect(background_texture, Rect2(Vector2.ZERO, world_size), false)
	if !uses_bespoke_background:
		_draw_map_grid()
	_draw_map_environment(palette)
	if !uses_bespoke_background:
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
	if !uses_bespoke_background:
		for zone_index in zone_rects.size():
			var zone_title: String = "Zone %d" % (zone_index + 1)
			if zone_index < zone_titles.size():
				zone_title = String(zone_titles[zone_index])
			var zone_tex: Texture2D = null
			if zone_index < zone_textures_raw.size():
				var tex_path: String = zone_textures_raw[zone_index] as String
				zone_tex = _get_prop_tex(tex_path)
			_draw_zone(zone_rects[zone_index], zone_title, zone_tex)

	var portal_tex: Texture2D = load("res://assets/art/hub/portal_door_original.svg")
	if portal_tex != null:
		draw_texture_rect(portal_tex, Rect2(return_gate_point - Vector2(45, 65), Vector2(90, 130)), false)
	else:
		draw_rect(Rect2(return_gate_point - Vector2(40, 75), Vector2(80, 150)), Color(0.25, 0.7, 1.0), false, 4.0)
	draw_string(ThemeDB.fallback_font, return_gate_point + Vector2(-45, 90), "Trở về [R]", HORIZONTAL_ALIGNMENT_LEFT, -1, 22, Color(0.85, 0.95, 1.0))

	for profile_data in _spawn_profiles:
		# (Removed circle markers for spawns)
		pass


## Tải texture (có cache) cho prop nhà địa bàn băng đảng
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
		"khu_tu_tri":         [Rect2(450, 70, 220, 300),  Rect2(1310, 70, 220, 300)],
		"kho_hang":         [Rect2(4, 54,  220, 240),   Rect2(1460, 100, 220, 240)],
		"song_bai":         [Rect2(510, 148, 230, 290),  Rect2(1490, 148, 230, 290)],
		"ben_cang_den":     [Rect2(0, 296,  190, 240),   Rect2(920, 316, 190, 240)],
		"pho_bao_ke":       [Rect2(484, 164, 210, 260),  Rect2(1430, 184, 210, 260)],
	}.get(_active_map_id, []) as Array

	for slot_rect in positions_sizes:
		if slot_rect is Rect2:
			var r: Rect2 = slot_rect as Rect2
			# Bóng đổ sau ảnh (không nền đặc)
			draw_rect(Rect2(r.position + Vector2(6, 6), r.size), Color(0, 0, 0, 0.55), true)
			# Ảnh nhà rõ nét, không nền
			draw_texture_rect(tex, r, false, Color(1.0, 1.0, 1.0, 0.97))


func _draw_zone(rect: Rect2, title: String, zone_tex: Texture2D = null) -> void:
	if _active_map_id == "song_bai":
		return
	var palette: Dictionary = MAP_ZONE_COLORS.get(_active_map_id, MAP_ZONE_COLORS.get("khu_tu_tri", {}))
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
