## DinoSprite — Control node that draws the cute animated dino using _draw().
## Attach to a Control node; set `state` from outside.
extends Control

const FPS := 8.0

## "run" | "jump" | "idle"
var state: String = "run"
var _frame: int = 0
var _timer: float = 0.0

# ── Palette ────────────────────────────────────────────────────────────────
const C_DARK  := Color(0.102, 0.369, 0.102)
const C_MID   := Color(0.267, 0.600, 0.267)
const C_LIGHT := Color(0.400, 0.800, 0.400)
const C_PALE  := Color(0.878, 0.980, 0.878)
const C_WHITE := Color(1.0,   1.0,   1.0)
const C_IRIS  := Color(0.188, 0.251, 0.627)
const C_PUPIL := Color(0.031, 0.031, 0.031)
const C_BLUSH := Color(1.000, 0.533, 0.533, 0.40)
const C_TOOTH := Color(0.980, 0.980, 0.980)
const C_SHADE := Color(0.0,   0.0,   0.0,   0.18)
const C_SPEED := Color(0.80,  0.80,  0.80,  0.45)

# ── Lifecycle ──────────────────────────────────────────────────────────────
func _process(delta: float) -> void:
	_timer += delta
	if _timer >= 1.0 / FPS:
		_timer = 0.0
		_frame = (_frame + 1) % 2
		queue_redraw()

func set_dino_state(new_state: String) -> void:
	if state != new_state:
		state = new_state
		queue_redraw()

# ── Draw helpers ──────────────────────────────────────────────────────────
func _ep(cx: float, cy: float, rx: float, ry: float, n: int = 30) -> PackedVector2Array:
	var pts := PackedVector2Array()
	for i in n:
		var a := float(i) * TAU / float(n)
		pts.append(Vector2(cx + rx * cos(a), cy + ry * sin(a)))
	return pts

func _fe(cx: float, cy: float, rx: float, ry: float, c: Color) -> void:
	draw_polygon(_ep(cx, cy, rx, ry), PackedColorArray([c]))

func _se(cx: float, cy: float, rx: float, ry: float, c: Color, w: float = 1.5) -> void:
	var pts := _ep(cx, cy, rx, ry)
	pts.append(pts[0])
	draw_polyline(pts, c, w, true)

func _fp(vecs: Array, c: Color) -> void:
	var pts := PackedVector2Array()
	for v in vecs:
		pts.append(v)
	draw_polygon(pts, PackedColorArray([c]))

# ── Main draw ─────────────────────────────────────────────────────────────
func _draw() -> void:
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(size.x / 100.0, size.y / 120.0))
	match state:
		"jump":  _draw_jump()
		"idle":  _draw_idle()
		_:       _draw_run(_frame == 1)

# ─────────────────────────────────────────────────────── RUN ──────────────
func _draw_run(alt: bool) -> void:
	var body_y  := 63.0 if alt else 66.0
	var head_y  := 40.0 if alt else 43.0
	var neck_yo := -3.0 if alt else 0.0

	# Shadow
	_fe(46, 117, 28, 4.5, C_SHADE)

	# Tail
	_fp([Vector2(25, 70 if !alt else 67),
		 Vector2(8,  84 if !alt else 81),
		 Vector2(20, 88 if !alt else 85),
		 Vector2(24, 80 if !alt else 77)], C_DARK)

	# Body
	_fe(46, body_y, 24, 20, C_MID)
	_se(46, body_y, 24, 20, C_DARK, 2.0)
	_fe(48, body_y + 2, 13, 13, C_PALE)

	# Belly spots
	_fe(45, body_y - 4, 3.5, 3.5, Color(0.75, 0.94, 0.75, 0.5))
	_fe(52, body_y + 2, 3.0, 3.0, Color(0.75, 0.94, 0.75, 0.5))
	_fe(45, body_y + 7, 2.5, 2.5, Color(0.75, 0.94, 0.75, 0.5))

	# Dorsal spines
	for si in [36.0, 42.0, 48.0]:
		_fp([Vector2(si,     body_y - 17),
			 Vector2(si - 4, body_y - 27),
			 Vector2(si + 4, body_y - 16)], C_DARK)

	# Neck
	_fp([Vector2(52, 49 + neck_yo), Vector2(71, 50 + neck_yo),
		 Vector2(67, 61 + neck_yo), Vector2(51, 59 + neck_yo)], C_LIGHT)

	# Head
	_fe(74, head_y, 18, 14, C_MID)
	_se(74, head_y, 18, 14, C_DARK, 2.0)

	# Snout
	_fp([Vector2(78, head_y + 3), Vector2(92, head_y - 1),
		 Vector2(90, head_y + 8), Vector2(82, head_y + 11),
		 Vector2(76, head_y + 7)], C_LIGHT)
	draw_line(Vector2(76, head_y + 8), Vector2(90, head_y + 4), C_DARK, 1.5, true)

	# Teeth
	for tx in [80.0, 83.0, 86.0]:
		_fp([Vector2(tx, head_y + 7), Vector2(tx + 1, head_y + 11),
			 Vector2(tx + 2, head_y + 7)], C_TOOTH)

	# Nostril
	draw_circle(Vector2(91, head_y + 4), 1.7, C_DARK)

	# Eye
	draw_circle(Vector2(72, head_y - 5), 8.0, C_WHITE)
	draw_circle(Vector2(72, head_y - 5), 8.0, C_DARK, false, 1.5)
	draw_circle(Vector2(74, head_y - 4), 5.5, C_IRIS)
	draw_circle(Vector2(74.5, head_y - 3.5), 3.5, C_PUPIL)
	draw_circle(Vector2(72, head_y - 6), 2.0, C_WHITE)
	draw_circle(Vector2(77.5, head_y - 1.0), 0.8, C_WHITE)
	draw_line(Vector2(65, head_y - 12), Vector2(79, head_y - 6), C_DARK, 2.5, true)

	# Blush
	_fe(77, head_y + 6, 5.0, 2.8, C_BLUSH)

	# Tiny arm
	draw_line(Vector2(61, 58 if !alt else 55), Vector2(67, 64 if !alt else 61), C_DARK, 5.0, true)
	draw_line(Vector2(67, 64 if !alt else 61), Vector2(64, 69 if !alt else 66), C_DARK, 5.0, true)

	# Legs (alternate between frames)
	if !alt:
		draw_line(Vector2(38, 83), Vector2(33, 103), C_DARK,  11.0, true)
		_fp([Vector2(27, 103), Vector2(35, 107), Vector2(42, 103)], C_DARK)
		draw_line(Vector2(27, 103), Vector2(25, 110), C_DARK, 1.8, true)
		draw_line(Vector2(35, 107), Vector2(33, 113), C_DARK, 1.8, true)
		draw_line(Vector2(42, 103), Vector2(42, 109), C_DARK, 1.8, true)

		draw_line(Vector2(51, 84), Vector2(57, 106), C_LIGHT, 11.0, true)
		_fp([Vector2(51, 106), Vector2(59, 110), Vector2(66, 106)], C_MID)
		draw_line(Vector2(52, 105), Vector2(50, 112), C_DARK, 1.8, true)
		draw_line(Vector2(59, 110), Vector2(57, 116), C_DARK, 1.8, true)
		draw_line(Vector2(66, 106), Vector2(66, 112), C_DARK, 1.8, true)
	else:
		draw_line(Vector2(38, 80), Vector2(44, 104), C_LIGHT, 11.0, true)
		_fp([Vector2(38, 104), Vector2(46, 108), Vector2(53, 104)], C_MID)
		draw_line(Vector2(39, 103), Vector2(37, 110), C_DARK, 1.8, true)
		draw_line(Vector2(46, 108), Vector2(44, 114), C_DARK, 1.8, true)
		draw_line(Vector2(53, 104), Vector2(53, 110), C_DARK, 1.8, true)

		draw_line(Vector2(51, 81), Vector2(46, 101), C_DARK,  11.0, true)
		_fp([Vector2(40, 101), Vector2(48, 105), Vector2(55, 101)], C_DARK)
		draw_line(Vector2(41, 100), Vector2(39, 107), C_DARK, 1.8, true)
		draw_line(Vector2(48, 105), Vector2(46, 111), C_DARK, 1.8, true)
		draw_line(Vector2(55, 101), Vector2(55, 107), C_DARK, 1.8, true)

	# Speed lines
	draw_line(Vector2(4, 55), Vector2(17, 55), C_SPEED, 1.5, true)
	draw_line(Vector2(2, 62), Vector2(13, 62), C_SPEED, 1.0, true)
	draw_line(Vector2(5, 69), Vector2(16, 69), C_SPEED, 1.5, true)

# ─────────────────────────────────────────────────────── JUMP ─────────────
func _draw_jump() -> void:
	var body_y := 52.0
	var head_y := 29.0

	# Very small shadow (midair)
	_fe(46, 117, 15, 2.5, C_SHADE)

	# Tail angled up
	_fp([Vector2(22, 57), Vector2(6, 70), Vector2(18, 74), Vector2(22, 66)], C_DARK)

	# Body
	_fe(46, body_y, 24, 20, C_MID)
	_se(46, body_y, 24, 20, C_DARK, 2.0)
	_fe(48, body_y + 2, 13, 13, C_PALE)
	_fe(45, body_y - 4, 3.5, 3.5, Color(0.75, 0.94, 0.75, 0.5))
	_fe(52, body_y + 2, 3.0, 3.0, Color(0.75, 0.94, 0.75, 0.5))

	# Spines
	for si in [36.0, 42.0, 48.0]:
		_fp([Vector2(si, body_y - 17), Vector2(si - 4, body_y - 27),
			 Vector2(si + 4, body_y - 16)], C_DARK)

	# Neck
	_fp([Vector2(52, 35), Vector2(71, 36), Vector2(67, 47), Vector2(51, 45)], C_LIGHT)

	# Head
	_fe(74, head_y, 18, 14, C_MID)
	_se(74, head_y, 18, 14, C_DARK, 2.0)

	# Snout (mouth open — excited!)
	_fp([Vector2(78, head_y + 2), Vector2(93, head_y - 2), Vector2(93, head_y + 6),
		 Vector2(85, head_y + 12), Vector2(76, head_y + 8)], C_LIGHT)
	draw_line(Vector2(76, head_y + 9), Vector2(92, head_y + 3), C_DARK, 1.5, true)
	# Mouth interior
	_fp([Vector2(79, head_y + 9), Vector2(91, head_y + 4),
		 Vector2(90, head_y + 9), Vector2(80, head_y + 12)], Color(0.8, 0.18, 0.18, 0.7))
	# Teeth top
	for tx in [80.0, 83.0, 86.0]:
		_fp([Vector2(tx, head_y + 9), Vector2(tx + 1, head_y + 13),
			 Vector2(tx + 2, head_y + 9)], C_TOOTH)

	# Nostril
	draw_circle(Vector2(91, head_y + 1), 1.7, C_DARK)

	# Eye (wide)
	draw_circle(Vector2(72, head_y - 5), 8.5, C_WHITE)
	draw_circle(Vector2(72, head_y - 5), 8.5, C_DARK, false, 1.5)
	draw_circle(Vector2(74.5, head_y - 4), 6.0, C_IRIS)
	draw_circle(Vector2(75, head_y - 3.5), 4.0, C_PUPIL)
	draw_circle(Vector2(72.5, head_y - 6), 2.2, C_WHITE)
	draw_circle(Vector2(78, head_y - 1), 1.0, C_WHITE)
	# Raised excited eyebrow
	draw_line(Vector2(64, head_y - 13), Vector2(80, head_y - 7), C_DARK, 2.5, true)
	_fe(77, head_y + 6, 6.0, 3.2, C_BLUSH)

	# Arm raised
	draw_line(Vector2(60, 45), Vector2(63, 38), C_DARK, 5.0, true)
	draw_line(Vector2(63, 38), Vector2(68, 42), C_DARK, 5.0, true)

	# Legs tucked
	draw_line(Vector2(39, 68), Vector2(34, 86), C_DARK,  11.0, true)
	_fp([Vector2(28, 86), Vector2(36, 90), Vector2(42, 84)], C_DARK)
	draw_line(Vector2(51, 69), Vector2(55, 87), C_LIGHT, 11.0, true)
	_fp([Vector2(49, 87), Vector2(57, 91), Vector2(63, 85)], C_MID)

	# Jump sparkles
	_fp([Vector2(8,35), Vector2(10,29), Vector2(12,35), Vector2(17,33),
		 Vector2(12,36), Vector2(14,42), Vector2(10,38), Vector2(6,42),
		 Vector2(8,36),  Vector2(3,33)], Color(1.0, 0.84, 0.0, 0.75))

# ─────────────────────────────────────────────────────── IDLE ─────────────
func _draw_idle() -> void:
	var head_y := 37.0

	_fe(46, 117, 30, 4.5, C_SHADE)

	# Tail
	_fp([Vector2(23, 73), Vector2(7, 86), Vector2(19, 90), Vector2(23, 82)], C_DARK)

	# Body (upright, larger ry)
	_fe(46, 65, 22, 22, C_MID)
	_se(46, 65, 22, 22, C_DARK, 2.0)
	_fe(48, 67, 13, 14, C_PALE)
	_fe(45, 62, 3.5, 3.5, Color(0.75, 0.94, 0.75, 0.5))
	_fe(52, 69, 3.0, 3.0, Color(0.75, 0.94, 0.75, 0.5))

	for si in [36.0, 42.0, 48.0]:
		_fp([Vector2(si, 44), Vector2(si - 3, 33), Vector2(si + 4, 45)], C_DARK)

	# Neck
	_fp([Vector2(52, 45), Vector2(67, 42), Vector2(64, 54), Vector2(50, 54)], C_LIGHT)

	# Head
	_fe(72, head_y, 18, 14, C_MID)
	_se(72, head_y, 18, 14, C_DARK, 2.0)
	_fp([Vector2(76, head_y + 3), Vector2(90, head_y - 1), Vector2(88, head_y + 8),
		 Vector2(80, head_y + 11), Vector2(74, head_y + 7)], C_LIGHT)
	draw_line(Vector2(78, head_y + 8), Vector2(87, head_y + 8), C_DARK, 1.5, true)
	for tx in [80.0, 83.0]:
		_fp([Vector2(tx, head_y + 8), Vector2(tx + 1, head_y + 11),
			 Vector2(tx + 2, head_y + 8)], C_TOOTH)
	draw_circle(Vector2(89, head_y + 4), 1.7, C_DARK)

	# Eye (relaxed)
	draw_circle(Vector2(70, head_y - 5), 8.0, C_WHITE)
	draw_circle(Vector2(70, head_y - 5), 8.0, C_DARK, false, 1.5)
	draw_circle(Vector2(72, head_y - 4), 5.5, C_IRIS)
	draw_circle(Vector2(72.5, head_y - 3.5), 3.5, C_PUPIL)
	draw_circle(Vector2(70, head_y - 6), 2.0, C_WHITE)
	draw_circle(Vector2(75.5, head_y - 1.0), 0.8, C_WHITE)
	draw_line(Vector2(63, head_y - 11), Vector2(77, head_y - 5), C_DARK, 2.5, true)
	_fe(75, head_y + 6, 5.5, 3.0, C_BLUSH)
	draw_circle(Vector2(89, head_y + 4), 1.7, C_DARK)

	# Arm
	draw_line(Vector2(58, 56), Vector2(63, 62), C_DARK, 5.0, true)
	draw_line(Vector2(63, 62), Vector2(60, 67), C_DARK, 5.0, true)

	# Legs straight
	draw_line(Vector2(37, 84), Vector2(35, 110), C_DARK,  11.0, true)
	_fp([Vector2(29, 110), Vector2(37, 114), Vector2(44, 110)], C_DARK)
	draw_line(Vector2(52, 85), Vector2(54, 110), C_LIGHT, 11.0, true)
	_fp([Vector2(48, 110), Vector2(56, 114), Vector2(63, 110)], C_MID)
