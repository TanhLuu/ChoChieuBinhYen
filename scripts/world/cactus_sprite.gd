## CactusSprite — Control node that draws a realistic cactus obstacle using _draw().
extends Control

# ── Palette ────────────────────────────────────────────────────────────────
const C_DARK  := Color(0.106, 0.369, 0.125)
const C_MID   := Color(0.173, 0.490, 0.196)
const C_LIGHT := Color(0.263, 0.667, 0.282)
const C_SPINE := Color(0.506, 0.784, 0.522)
const C_SHADE := Color(0.0,   0.0,   0.0,   0.22)

# ── Draw helpers ──────────────────────────────────────────────────────────
func _ep(cx: float, cy: float, rx: float, ry: float, n: int = 28) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in n:
		var a := float(i) * TAU / float(n)
		pts.append(Vector2(cx + rx * cos(a), cy + ry * sin(a)))
	return pts

func _fe(cx: float, cy: float, rx: float, ry: float, c: Color) -> void:
	draw_polygon(_ep(cx, cy, rx, ry), PackedColorArray([c]))

func _rounded_vbar(cx: float, y_top: float, y_bot: float, rw: float, c: Color) -> void:
	# Build a rounded-cap vertical bar polygon (like a rounded rect, caps on top+bottom)
	var pts := PackedVector2Array()
	var steps := 10
	for i in range(steps + 1):
		var a := PI + float(i) * PI / float(steps)
		pts.append(Vector2(cx + rw * cos(a), y_top + rw * sin(a)))
	for i in range(steps + 1):
		var a := float(i) * PI / float(steps)
		pts.append(Vector2(cx + rw * cos(a), y_bot + rw * sin(a)))
	draw_polygon(pts, PackedColorArray([c]))

func _rounded_hbar(x_left: float, x_right: float, cy: float, rh: float, c: Color) -> void:
	var pts := PackedVector2Array()
	var steps := 8
	for i in range(steps + 1):
		var a := -PI / 2.0 + float(i) * PI / float(steps)
		pts.append(Vector2(x_right + rh * cos(a), cy + rh * sin(a)))
	for i in range(steps + 1):
		var a := PI / 2.0 + float(i) * PI / float(steps)
		pts.append(Vector2(x_left + rh * cos(a), cy + rh * sin(a)))
	draw_polygon(pts, PackedColorArray([c]))

# ── Main draw ─────────────────────────────────────────────────────────────
func _draw() -> void:
	# Virtual canvas: 44 × 88 (matching cactus_small SVG viewBox)
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(size.x / 44.0, size.y / 88.0))
	_draw_cactus()

func _draw_cactus() -> void:
	# Shadow
	_fe(22, 85, 13, 4.0, C_SHADE)

	# ── Main stem ──
	_rounded_vbar(22, 18, 80, 7.0, C_MID)

	# Highlight sheen (left stripe)
	var shine_pts := PackedVector2Array([
		Vector2(16, 20), Vector2(19, 20), Vector2(19, 80), Vector2(16, 80)
	])
	draw_polygon(shine_pts, PackedColorArray([Color(0.40, 0.75, 0.42, 0.28)]))

	# Rib lines on stem
	draw_line(Vector2(18, 22), Vector2(18, 80), C_DARK, 0.9, true)
	draw_line(Vector2(22, 19), Vector2(22, 80), Color(0.4, 0.8, 0.42, 0.35), 0.8, true)
	draw_line(Vector2(26, 22), Vector2(26, 80), C_DARK, 0.9, true)

	# Horizontal band rings
	for ry in [35.0, 52.0, 68.0]:
		var rpts := PackedVector2Array()
		for i in 20:
			var a := float(i) * TAU / 20.0
			rpts.append(Vector2(22.0 + 7.0 * cos(a), ry + 2.0 * sin(a)))
		rpts.append(rpts[0])
		draw_polyline(rpts, Color(C_DARK, 0.30), 0.7, true)

	# Stem outline
	var out_pts := _ep(22, 49, 7.0, 31.0, 36)
	out_pts.append(out_pts[0])
	draw_polyline(out_pts, C_DARK, 1.5, true)

	# ── Left spines (long) ──
	for sy in [30.0, 44.0, 58.0, 72.0]:
		draw_line(Vector2(15, sy), Vector2(7,  sy - 3.0), C_SPINE, 1.3, true)
	# Left spines (short fill-in)
	for sy in [37.0, 51.0, 65.0, 79.0]:
		draw_line(Vector2(15, sy), Vector2(10, sy - 2.0), Color(C_SPINE, 0.8), 1.0, true)

	# ── Right spines (long) ──
	for sy in [30.0, 44.0, 58.0, 72.0]:
		draw_line(Vector2(29, sy), Vector2(37, sy - 3.0), C_SPINE, 1.3, true)
	# Right spines (short fill-in)
	for sy in [37.0, 51.0, 65.0, 79.0]:
		draw_line(Vector2(29, sy), Vector2(34, sy - 2.0), Color(C_SPINE, 0.8), 1.0, true)

	# ── Top spines ──
	draw_line(Vector2(22, 12), Vector2(22, 5),  C_SPINE, 1.3, true)
	draw_line(Vector2(18, 14), Vector2(14, 8),  Color(C_SPINE, 0.85), 1.0, true)
	draw_line(Vector2(26, 14), Vector2(30, 8),  Color(C_SPINE, 0.85), 1.0, true)
	draw_line(Vector2(16, 16), Vector2(11, 11), Color(C_SPINE, 0.65), 0.9, true)
	draw_line(Vector2(28, 16), Vector2(33, 11), Color(C_SPINE, 0.65), 0.9, true)
