import os

filepath = r"scripts/world/dark_world.gd"

with open(filepath, "r", encoding="utf-8") as f:
    text = f.read()

alley_wall_old = '''func _draw_alley_wall(rect: Rect2, wall_color: Color, accent: Color) -> void:
draw_rect(rect, wall_color, true)
# du?ng chân tu?ng
draw_rect(Rect2(rect.position.x, rect.end.y - 8, rect.size.x, 8), wall_color.darkened(0.25), true)
# c?a s?
var cols: int = maxi(2, int(rect.size.x / 80))
for c in cols:
var wx: float = rect.position.x + 20 + float(c) * ((rect.size.x - 40) / float(cols))
var wy: float = rect.position.y + rect.size.y * 0.28
draw_rect(Rect2(wx, wy, 18, 14), Color(0.95, 0.88, 0.52, 0.75), true)
draw_rect(Rect2(wx, wy, 18, 14), accent, false, 1.5)
# graffiti tag (m?ng màu)
var gx: float = rect.position.x + rect.size.x * 0.6
var gy: float = rect.position.y + rect.size.y * 0.62
draw_rect(Rect2(gx, gy, 28, 8), accent.lightened(0.3), true)
draw_rect(Rect2(gx + 4, gy + 10, 20, 5), accent, true)'''

alley_wall_new = '''func _draw_alley_wall(rect: Rect2, wall_color: Color, accent: Color) -> void:
# Ð? bóng c?a tòa nhà ra n?n
draw_rect(Rect2(rect.position + Vector2(10, 10), rect.size), Color(0, 0, 0, 0.55), true)
# Thân tu?ng gradient
draw_rect(rect, wall_color, true)
draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, rect.size.y * 0.4), wall_color.darkened(0.15), true)

# Vi?n du?i và trên
draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, 14), wall_color.darkened(0.3), true)
draw_rect(Rect2(rect.position.x, rect.end.y - 12, rect.size.x, 12), wall_color.darkened(0.4), true)

# K? các rãnh g?ch/tôn xu?c
var lines: int = int(rect.size.x / 50.0)
for i in range(1, lines):
var lx: float = rect.position.x + i * 50.0
draw_line(Vector2(lx, rect.position.y), Vector2(lx, rect.end.y), wall_color.darkened(0.2), 2.0)

# Ðu?ng ?ng nu?c g? sét
var pipe_x: float = rect.position.x + rect.size.x * 0.15
draw_rect(Rect2(pipe_x, rect.position.y, 8, rect.size.y), Color(0.25, 0.28, 0.3), true)
# Các dai n?p du?ng ?ng g?n vào tu?ng
for i in range(1, int(rect.size.y / 60)):
draw_rect(Rect2(pipe_x - 3, rect.position.y + i * 60, 14, 5), Color(0.12, 0.12, 0.12), true)

# Cáp di?n treo lo?ng ngo?ng
draw_line(Vector2(rect.position.x, rect.position.y + rect.size.y * 0.10), Vector2(rect.end.x, rect.position.y + rect.size.y * 0.16), Color(0.08, 0.08, 0.08), 3.0)
draw_line(Vector2(rect.position.x, rect.position.y + rect.size.y * 0.13), Vector2(rect.end.x, rect.position.y + rect.size.y * 0.11), Color(0.08, 0.08, 0.08), 2.0)

# C?c nóng di?u hoà (AC units) gi? l?p cyberpunk
var ac_x: float = rect.position.x + rect.size.x * 0.70
var ac_y: float = rect.position.y + rect.size.y * 0.40
# Ð? bóng c?c AC
draw_rect(Rect2(ac_x + 6, ac_y + 6, 44, 34), Color(0, 0, 0, 0.6), true)
draw_rect(Rect2(ac_x, ac_y, 44, 34), Color(0.7, 0.75, 0.8), true)
draw_rect(Rect2(ac_x, ac_y, 44, 34), Color(0.15, 0.15, 0.15), false, 2.0)
draw_circle(Vector2(ac_x + 15, ac_y + 17), 11.0, Color(0.2, 0.2, 0.2)) # qu?t
draw_line(Vector2(ac_x + 30, ac_y + 8), Vector2(ac_x + 40, ac_y + 8), Color(0.2, 0.2, 0.2), 2.0)
draw_line(Vector2(ac_x + 30, ac_y + 15), Vector2(ac_x + 40, ac_y + 15), Color(0.2, 0.2, 0.2), 2.0)
draw_line(Vector2(ac_x + 30, ac_y + 22), Vector2(ac_x + 40, ac_y + 22), Color(0.2, 0.2, 0.2), 2.0)
draw_circle(Vector2(ac_x + 35, ac_y + 30), 2.0, Color(0.9, 0.2, 0.2)) # dèn báo nh?

# C?a s? ng?u nhiên (sáng lên)
var cols: int = maxi(2, int(rect.size.x / 90))
for c in cols:
var wx: float = rect.position.x + 40.0 + float(c) * ((rect.size.x - 50.0) / float(cols))
var wy: float = rect.position.y + rect.size.y * 0.22
# Khung c?a
draw_rect(Rect2(wx - 4, wy - 4, 32, 40), wall_color.darkened(0.4), true)
# Halo sáng m? phát ra
draw_rect(Rect2(wx - 10, wy - 10, 44, 52), Color(0.1, 0.9, 0.8, 0.08), true)
# Kính
draw_rect(Rect2(wx, wy, 10, 14), Color(0.85, 0.98, 0.92, 0.9), true)
draw_rect(Rect2(wx + 14, wy, 10, 14), Color(0.85, 0.98, 0.92, 0.9), true)
draw_rect(Rect2(wx, wy + 18, 10, 14), accent.lightened(0.4), true)
draw_rect(Rect2(wx + 14, wy + 18, 10, 14), Color(0.4, 0.95, 0.8, 0.9), true)
# Ph?n chi?u chéo trên kính (hi?u ?ng bóng loáng)
draw_line(Vector2(wx + 2, wy + 2), Vector2(wx + 8, wy + 8), Color(1,1,1,0.5), 2.0)
draw_line(Vector2(wx + 2, wy + 20), Vector2(wx + 8, wy + 26), Color(1,1,1,0.5), 2.0)
# Vi?n ngoài c?a 
draw_rect(Rect2(wx - 4, wy - 4, 32, 40), Color(0.1, 0.1, 0.1), false, 2.0)

# Graffiti r?c r? (mô ph?ng ch? x?t son neon phát sáng)
var gx: float = rect.position.x + rect.size.x * 0.45
var gy: float = rect.position.y + rect.size.y * 0.75
# Vòng sáng hào quang gi? m? bao quanh graffiti
draw_circle(Vector2(gx + 15, gy + 5), 28.0, Color(accent.r, accent.g, accent.b, 0.15))
# Nét graffiti
draw_line(Vector2(gx, gy), Vector2(gx + 25, gy - 12), accent, 4.5)
draw_line(Vector2(gx + 5, gy - 10), Vector2(gx + 20, gy + 15), accent.lightened(0.3), 3.5)
draw_line(Vector2(gx + 12, gy + 2), Vector2(gx + 40, gy + 6), accent.lightened(0.5), 2.5)
draw_line(Vector2(gx + 22, gy - 6), Vector2(gx + 32, gy - 16), accent, 3.5)
draw_circle(Vector2(gx + 45, gy - 2), 4.0, accent.lightened(0.2))'''

road_old = '''func _draw_road(rect: Rect2, road_color: Color, lane_color: Color) -> void:
draw_rect(rect, road_color, true)
for x in range(int(rect.position.x) + 16, int(rect.end.x) - 24, 64):
draw_rect(Rect2(x, rect.position.y + rect.size.y * 0.45, 36, 6), lane_color, true)'''

road_new = '''func _draw_road(rect: Rect2, road_color: Color, lane_color: Color) -> void:
# Lòng du?ng chính (màu nh?a du?ng hoi ánh)
draw_rect(rect, road_color, true)
# Gradient lan m? t? l? v?a hè ra gi?a du?ng
draw_rect(Rect2(rect.position.x, rect.position.y, rect.size.x, 8), road_color.darkened(0.2), true)
draw_rect(Rect2(rect.position.x, rect.end.y - 8, rect.size.x, 8), road_color.darkened(0.2), true)

# H?t nhi?u gi? l?p nh?a du?ng (Texture dots m?t du?ng)
for i in range(120):
var dx: float = rect.position.x + randf() * rect.size.x
var dy: float = rect.position.y + randf() * rect.size.y
draw_rect(Rect2(dx, dy, randf() * 3, randf() * 2), Color(0.1, 0.1, 0.1, 0.3), true)

# V?t bánh xe tru?t xu?c (Tire tracks m?)
var track_y1: float = rect.position.y + rect.size.y * 0.25
var track_y2: float = rect.position.y + rect.size.y * 0.75
draw_line(Vector2(rect.position.x, track_y1), Vector2(rect.end.x, track_y1), Color(0.05, 0.05, 0.05, 0.35), 8.0)
draw_line(Vector2(rect.position.x, track_y2), Vector2(rect.end.x, track_y2), Color(0.05, 0.05, 0.05, 0.35), 8.0)

# V?t ph?n chi?u ánh neon ?m u?t trên m?t du?ng (Wet puddles glow)
for i in range(15):
var px: float = rect.position.x + randf() * rect.size.x
var py: float = rect.position.y + randf() * rect.size.y
var pradius: float = randf_range(15.0, 45.0)
draw_circle(Vector2(px, py), pradius, Color(lane_color.r, lane_color.g, lane_color.b, 0.06))

# V?ch k? d?t gi?a du?ng
var center_y: float = rect.position.y + rect.size.y * 0.5 - 3
for x in range(int(rect.position.x) + 16, int(rect.end.x) - 24, 80):
# V? v?ch sáng
draw_rect(Rect2(x, center_y, 45, 6), lane_color, true)
# Halo phát quang cho v?ch
draw_rect(Rect2(x - 2, center_y - 2, 49, 10), Color(lane_color.r, lane_color.g, lane_color.b, 0.2), true)'''

sidewalk_old = '''func _draw_street_with_sidewalk(y_road: float, road_h: float, road_col: Color, lane_col: Color, lamp_col: Color) -> void:
# v?a hè trên
draw_rect(Rect2(0, y_road - 24, world_size.x, 24), road_col.darkened(0.12), true)
# lòng du?ng
_draw_road(Rect2(0, y_road, world_size.x, road_h), road_col, lane_col)
# v?a hè du?i
draw_rect(Rect2(0, y_road + road_h, world_size.x, 24), road_col.darkened(0.12), true)
# dèn du?ng m?i 340px
var lx := 180.0
while lx < world_size.x - 100:
_draw_lamp(Vector2(lx, y_road), lamp_col)
lx += 340'''

sidewalk_new = '''func _draw_street_with_sidewalk(y_road: float, road_h: float, road_col: Color, lane_col: Color, lamp_col: Color) -> void:
var sw_h: float = 30.0
# --- V?a hè trên ---
var top_sw_rect := Rect2(0, y_road - sw_h, world_size.x, sw_h)
draw_rect(top_sw_rect, road_col.darkened(0.15), true)
draw_rect(Rect2(0, y_road - 4, world_size.x, 4), Color(0.2, 0.2, 0.22), true) # Vi?n bê tông/curb
# Grid ch? g?ch trên v?a hè
for x in range(0, int(world_size.x), 24):
draw_line(Vector2(x, y_road - sw_h), Vector2(x, y_road), road_col.darkened(0.3), 1.5)
draw_line(Vector2(0, y_road - sw_h * 0.5), Vector2(world_size.x, y_road - sw_h * 0.5), road_col.darkened(0.3), 1.5)

# --- Lòng du?ng ---
_draw_road(Rect2(0, y_road, world_size.x, road_h), road_col, lane_col)

# --- V?a hè du?i ---
var bottom_sw_rect := Rect2(0, y_road + road_h, world_size.x, sw_h)
draw_rect(bottom_sw_rect, road_col.darkened(0.15), true)
draw_rect(Rect2(0, y_road + road_h, world_size.x, 4), Color(0.2, 0.2, 0.22), true) # Vi?n bê tông/curb 2
for x in range(0, int(world_size.x), 24):
draw_line(Vector2(x, y_road + road_h), Vector2(x, y_road + road_h + sw_h), road_col.darkened(0.3), 1.5)
draw_line(Vector2(0, y_road + road_h + sw_h * 0.5), Vector2(world_size.x, y_road + road_h + sw_h * 0.5), road_col.darkened(0.3), 1.5)

# N?p c?ng ng?u nhiên g?n l? (Sewer grates)
var sw_holes := [200, 560, 920, 1400, 1900, 2300]
for tx in sw_holes:
# V? du?i
draw_circle(Vector2(tx, y_road + road_h + 16), 10.0, Color(0.15, 0.15, 0.15))
draw_circle(Vector2(tx, y_road + road_h + 16), 10.0, road_col.darkened(0.4), false, 2.0)
draw_line(Vector2(tx - 6, y_road + road_h + 12), Vector2(tx + 6, y_road + road_h + 12), road_col.darkened(0.4), 1.5)
draw_line(Vector2(tx - 8, y_road + road_h + 16), Vector2(tx + 8, y_road + road_h + 16), road_col.darkened(0.4), 1.5)
draw_line(Vector2(tx - 6, y_road + road_h + 20), Vector2(tx + 6, y_road + road_h + 20), road_col.darkened(0.4), 1.5)

# --- Ðèn du?ng m?i 340px ---
var lx := 180.0
while lx < world_size.x - 100:
_draw_lamp(Vector2(lx, y_road), lamp_col)
lx += 340'''


text = text.replace(alley_wall_old, alley_wall_new)
text = text.replace(road_old, road_new)
text = text.replace(sidewalk_old, sidewalk_new)

with open(filepath, "w", encoding="utf-8") as f:
    f.write(text)

print("Update Dark World visual functions!")
