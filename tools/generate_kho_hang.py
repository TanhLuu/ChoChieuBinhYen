#!/usr/bin/env python3
"""
generate_kho_hang.py  —  Kho Hang (Warehouse) 2D assets

Theo lore: kho công nghiệp bỏ hoang, công nhân bị đồng hóa,
           Boss = Trưởng kho Sắt Gỉ (người-máy lai).

Generates:
  assets/art/darkworld_chars/kho_hang_guard_{pose}.png   (56×80)
  assets/art/darkworld_chars/kho_hang_loader_{pose}.png  (48×64)
  assets/art/darkworld_chars/boss_kho_hang_{pose}.png    (72×96)
  assets/art/darkworld_maps/kho_hang_bg.svg              (2400×1400)

Run: python tools/generate_kho_hang.py
"""

from __future__ import annotations
from pathlib import Path
from PIL import Image, ImageDraw, ImageFilter

ROOT  = Path(__file__).resolve().parents[1]
CHARS = ROOT / "assets" / "art" / "darkworld_chars"
MAPS  = ROOT / "assets" / "art" / "darkworld_maps"
SCALE = 4   # logical px  →  canvas px


# ── helpers ────────────────────────────────────────────────────────────────
def rgba(h: str, a: int = 255) -> tuple[int, int, int, int]:
    h = h.lstrip("#")
    return (int(h[0:2], 16), int(h[2:4], 16), int(h[4:6], 16), a)


def sx(v: float) -> int:
    return int(round(v * SCALE))


def pt(x: float, y: float) -> tuple[int, int]:
    return sx(x), sx(y)


# ── colour palette ─────────────────────────────────────────────────────────
SKIN       = rgba("#BA9272")
SKIN_D     = rgba("#8B6445")
HAIR       = rgba("#1C1610")
HAIR_GRAY  = rgba("#5C5650")   # boss grey hair

OVR_GD     = rgba("#1E2638")   # guard   dark navy
OVR_GD2    = rgba("#2C3A56")   # guard   mid  navy
OVR_LD     = rgba("#3B2E1A")   # loader  dark khaki
OVR_LD2    = rgba("#5A4428")   # loader  mid  khaki

HARD_HAT   = rgba("#D4A010")   # yellow safety hat
HARD_HAT_D = rgba("#A07808")

METAL_PL   = rgba("#565668")   # corroded steel plate
METAL_PL_L = rgba("#7A7C96")

RUST       = rgba("#9B3E18")
RUST_L     = rgba("#C45828")

AMB_EYE    = rgba("#FF8C00")   # amber corrupt eye
AMB_EYE_L  = rgba("#FFCC66")
AMB_EYE_DIM = rgba("#CC6A00")  # loader (less corrupted)

CROWBAR    = rgba("#5C6068")
CROWBAR_L  = rgba("#9298A0")

BOX_WOOD   = rgba("#8C6C3A")   # wooden crate on loader
BOX_DARK   = rgba("#5A4020")
BOX_LIGHT  = rgba("#B08848")

BOOT       = rgba("#1E1A14")
BOLT       = rgba("#C8CAD8")

B_IRON     = rgba("#3C3C4E")   # boss iron plate
B_IRON_L   = rgba("#5E6078")
B_RUST     = rgba("#B94A14")
B_RUST_L   = rgba("#E06030")
B_UNI      = rgba("#2E2418")   # boss foreman uniform
B_UNI2     = rgba("#4A3A28")
B_EYE_RED  = rgba("#CC0808")
B_EYE_GLOW = rgba("#FF4828")
STEAM_COL  = rgba("#B8BAC8", 130)

OL         = rgba("#0C0A08")   # outline


# ── drawing primitives ─────────────────────────────────────────────────────
def draw_poly(
    draw: ImageDraw.ImageDraw,
    points: list[tuple[float, float]],
    fill,
    outline=OL,
    lw: float = 1.1,
) -> None:
    draw.polygon([pt(x, y) for x, y in points], fill=fill)
    draw.line(
        [pt(x, y) for x, y in points + [points[0]]],
        fill=outline,
        width=max(1, sx(lw)),
    )


def draw_limb(
    draw: ImageDraw.ImageDraw,
    pts: tuple[tuple[float, float], ...],
    color,
    outline=OL,
    width: float = 3.8,
) -> None:
    scaled = [pt(x, y) for x, y in pts]
    draw.line(scaled, fill=outline, width=sx(width + 1.6), joint="curve")
    draw.line(scaled, fill=color,   width=sx(width),       joint="curve")


def draw_shoe(
    draw: ImageDraw.ImageDraw,
    x: float, y: float,
    flip: float,          # 1.0 = right shoe, -1.0 = left shoe
    fill,
    outline=OL,
) -> None:
    body = [
        (x - 3.2 * flip, y - 0.8),
        (x + 4.5 * flip, y - 1.0),
        (x + 5.2 * flip, y + 2.4),
        (x - 2.4 * flip, y + 2.5),
    ]
    if flip < 0:
        body = [(x - (bx - x), by) for bx, by in body]
    draw_poly(draw, body, fill, outline, 0.9)


# ══════════════════════════════════════════════════════════════════════════
#  GUARD  (56 × 80)
#  Công nhân bảo vệ bị đồng hóa: mũ bảo hộ vàng, áo liền quần navy,
#  vai phải = tấm thép gỉ, tay cầm xà beng.
# ══════════════════════════════════════════════════════════════════════════
POSES_GUARD: dict[str, dict] = {
    "idle": {
        "bob": 0.0, "lean": 0.0,
        "l_arm": ((19.0, 29.0), (15.5, 40.0), (14.0, 51.0)),
        "r_arm": ((37.0, 29.0), (40.5, 40.0), (42.0, 51.0)),
        "l_leg": ((24.5, 47.0), (23.0, 60.0), (22.0, 72.5)),
        "r_leg": ((31.5, 47.0), (33.0, 60.0), (34.0, 72.5)),
    },
    "walk1": {
        "bob": -1.5, "lean": -2.5,
        "l_arm": ((19.0, 28.0), (22.0, 39.0), (24.0, 50.0)),
        "r_arm": ((37.0, 28.0), (34.5, 39.0), (32.5, 48.5)),
        "l_leg": ((24.5, 46.0), (20.0, 59.0), (17.5, 73.5)),
        "r_leg": ((31.5, 46.0), (34.5, 58.5), (35.5, 71.0)),
    },
    "walk2": {
        "bob": -0.5, "lean": 2.5,
        "l_arm": ((19.0, 28.5), (15.5, 39.5), (14.0, 49.0)),
        "r_arm": ((37.0, 28.5), (40.5, 39.5), (42.5, 52.0)),
        "l_leg": ((24.5, 46.0), (21.5, 59.5), (20.5, 72.0)),
        "r_leg": ((31.5, 46.0), (35.5, 58.0), (37.5, 73.5)),
    },
    "attack": {
        "bob": -3.0, "lean": -5.0,
        "l_arm": ((19.0, 28.0), (19.5, 38.0), (20.0, 47.0)),
        "r_arm": ((37.0, 26.0), (43.0, 15.0), (47.0,  6.0)),   # xà beng giơ cao
        "l_leg": ((24.5, 47.5), (21.0, 60.5), (18.5, 75.0)),
        "r_leg": ((31.5, 47.5), (33.5, 60.0), (34.5, 73.0)),
    },
}


def draw_guard(pose_name: str) -> Image.Image:
    W, H  = 56, 80
    pose  = POSES_GUARD[pose_name]
    bob   = pose["bob"]
    lean  = pose["lean"]
    canvas = Image.new("RGBA", (sx(W), sx(H)), (0, 0, 0, 0))
    draw   = ImageDraw.Draw(canvas)

    # ground shadow (blurred separately)
    shadow = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    scx = 28.0 + lean * 0.2
    sd.ellipse([pt(scx - 11, 74), pt(scx + 11, 77.5)], fill=(0, 0, 0, 100))
    shadow = shadow.filter(ImageFilter.GaussianBlur(radius=sx(1.0)))
    canvas.alpha_composite(shadow)

    cx = 28.0 + lean * 0.25
    torso_t = 21.5 + bob
    torso_b = 46.5 + bob

    # ── back leg (right) ──────────────────────────────────────────────────
    rl = [(p[0], p[1] + bob) for p in pose["r_leg"]]
    draw_limb(draw, rl, OVR_GD, OL, 4.2)
    draw_shoe(draw, rl[-1][0], rl[-1][1], 1.0, BOOT)

    # ── back arm (left): sleeve upper, skin forearm ───────────────────────
    la = [(p[0], p[1] + bob) for p in pose["l_arm"]]
    draw_limb(draw, la[:2], OVR_GD, OL, 3.5)
    draw_limb(draw, la[1:], SKIN,   OL, 3.0)
    draw.ellipse(
        [pt(la[-1][0] - 2.0, la[-1][1] - 2.0),
         pt(la[-1][0] + 2.0, la[-1][1] + 2.0)],
        fill=SKIN, outline=OL, width=sx(0.8),
    )

    # ── torso ─────────────────────────────────────────────────────────────
    draw.rounded_rectangle(
        [pt(cx - 9.5, torso_t), pt(cx + 9.5, torso_b)],
        radius=sx(3.0), fill=OVR_GD2, outline=OL, width=sx(1.0),
    )
    # tool belt line
    draw.line(
        [pt(cx - 8.5, torso_t + 17.0), pt(cx + 8.5, torso_t + 17.0)],
        fill=METAL_PL, width=sx(1.5),
    )
    # belt buckle
    draw.ellipse(
        [pt(cx - 1.2, torso_t + 14.8), pt(cx + 1.2, torso_t + 18.0)],
        fill=RUST, outline=OL, width=sx(0.6),
    )

    # ── mechanical right shoulder plate ───────────────────────────────────
    spx = cx + 4.5
    spy = torso_t + 0.5
    plate_pts = [
        (spx,       spy),
        (spx + 8.5, spy + 1.5),
        (spx + 9.5, spy + 9.0),
        (spx + 3.0, spy + 11.5),
        (spx - 1.0, spy + 6.5),
    ]
    draw_poly(draw, plate_pts, METAL_PL, OL, 0.9)
    # highlight
    draw.line(
        [pt(plate_pts[0][0], plate_pts[0][1]),
         pt(plate_pts[1][0], plate_pts[1][1])],
        fill=METAL_PL_L, width=sx(0.6),
    )
    # rust streaks on plate
    draw.line([pt(spx + 4.0, spy + 3.0), pt(spx + 4.5, spy + 8.5)],
              fill=RUST_L, width=sx(0.6))
    draw.line([pt(spx + 6.5, spy + 4.0), pt(spx + 7.0, spy + 7.5)],
              fill=RUST, width=sx(0.5))
    # rivets
    for rvx, rvy in [(spx + 1.5, spy + 1.5),
                     (spx + 7.0, spy + 2.8),
                     (spx + 4.5, spy + 9.2)]:
        draw.ellipse(
            [pt(rvx - 0.8, rvy - 0.8), pt(rvx + 0.8, rvy + 0.8)],
            fill=BOLT,
        )

    # ── front arm (right): metal sleeve, skin hand, crowbar ───────────────
    ra = [(p[0], p[1] + bob) for p in pose["r_arm"]]
    draw_limb(draw, ra[:2], METAL_PL, OL, 3.5)
    draw_limb(draw, ra[1:], SKIN,     OL, 3.0)
    draw.ellipse(
        [pt(ra[-1][0] - 2.0, ra[-1][1] - 2.0),
         pt(ra[-1][0] + 2.0, ra[-1][1] + 2.0)],
        fill=SKIN, outline=OL, width=sx(0.8),
    )
    # crowbar prop
    hx, hy = ra[-1]
    if pose_name == "attack":
        draw.line([pt(hx, hy), pt(hx - 2.0, hy - 15.0)],
                  fill=OL,     width=sx(2.4))
        draw.line([pt(hx, hy), pt(hx - 2.0, hy - 15.0)],
                  fill=CROWBAR, width=sx(1.5))
        # crowbar open end (prongs)
        draw.line([pt(hx - 2.0, hy - 15.0), pt(hx - 5.5, hy - 12.5)],
                  fill=CROWBAR, width=sx(1.4))
        draw.line([pt(hx - 2.0, hy - 15.0), pt(hx + 2.5, hy - 16.5)],
                  fill=CROWBAR_L, width=sx(1.2))
    else:
        draw.line([pt(hx + 2.0, hy + 2.0), pt(hx + 6.5, hy - 10.0)],
                  fill=OL,      width=sx(2.4))
        draw.line([pt(hx + 2.0, hy + 2.0), pt(hx + 6.5, hy - 10.0)],
                  fill=CROWBAR, width=sx(1.5))
        draw.line([pt(hx + 6.5, hy - 10.0), pt(hx + 3.5, hy - 12.0)],
                  fill=CROWBAR, width=sx(1.4))
        draw.line([pt(hx + 6.5, hy - 10.0), pt(hx + 9.5, hy - 11.5)],
                  fill=CROWBAR_L, width=sx(1.2))

    # ── front leg (left) ──────────────────────────────────────────────────
    ll = [(p[0], p[1] + bob) for p in pose["l_leg"]]
    draw_limb(draw, ll, OVR_GD2, OL, 4.2)
    draw_shoe(draw, ll[-1][0], ll[-1][1], -1.0, BOOT)

    # ── head ──────────────────────────────────────────────────────────────
    hcx = cx
    hcy = 11.5 + bob
    draw.ellipse(
        [pt(hcx - 7.5, hcy - 7.5), pt(hcx + 7.5, hcy + 8.5)],
        fill=SKIN, outline=OL, width=sx(1.0),
    )
    # hair
    hair_pts = [
        (hcx - 7.2, hcy - 1.5),
        (hcx - 6.2, hcy - 8.0),
        (hcx - 1.5, hcy - 9.8),
        (hcx + 4.5, hcy - 8.3),
        (hcx + 7.5, hcy - 2.5),
        (hcx + 5.5, hcy - 1.0),
        (hcx + 0.5, hcy - 4.2),
        (hcx - 4.0, hcy - 3.8),
    ]
    draw_poly(draw, hair_pts, HAIR, OL, 0.7)

    # amber eyes (glow)
    for ex in (-2.8, 2.8):
        ecx, ecy = hcx + ex, hcy - 0.5
        draw.ellipse(
            [pt(ecx - 2.2, ecy - 1.8), pt(ecx + 2.2, ecy + 1.8)],
            fill=(*AMB_EYE_L[:3], 70),
        )
        draw.ellipse(
            [pt(ecx - 1.4, ecy - 1.2), pt(ecx + 1.4, ecy + 1.2)],
            fill=AMB_EYE,
        )
        draw.ellipse(
            [pt(ecx - 0.6, ecy - 0.5), pt(ecx + 0.6, ecy + 0.5)],
            fill=AMB_EYE_L,
        )
    # mouth (tight grimace)
    draw.line(
        [pt(hcx - 2.0, hcy + 4.2), pt(hcx + 2.0, hcy + 4.6)],
        fill=rgba("#5A3828"), width=sx(0.9),
    )

    # hard hat (dome + brim)
    hpx, hpy = hcx, hcy - 6.5
    draw.ellipse(
        [pt(hpx - 9.5, hpy + 2.5), pt(hpx + 9.5, hpy + 5.5)],
        fill=HARD_HAT_D,
    )
    draw.rounded_rectangle(
        [pt(hpx - 7.8, hpy - 3.5), pt(hpx + 7.8, hpy + 4.5)],
        radius=sx(4.0), fill=HARD_HAT, outline=OL, width=sx(0.7),
    )
    # dent
    draw.line(
        [pt(hpx + 2.0, hpy - 2.0), pt(hpx + 5.0, hpy + 1.5)],
        fill=HARD_HAT_D, width=sx(0.7),
    )

    return canvas.resize((W, H), Image.Resampling.LANCZOS)


# ══════════════════════════════════════════════════════════════════════════
#  LOADER  (48 × 64)
#  Crate runner: áo khoác nâu, không mũ, khom người mang thùng hàng,
#  mắt hổ phách mờ (ít bị đồng hóa hơn).
# ══════════════════════════════════════════════════════════════════════════
POSES_LOADER: dict[str, dict] = {
    "idle": {
        "bob": 0.0, "lean": 0.0,
        "l_arm": ((16.0, 25.0), (12.0, 35.5), (10.0, 45.5)),
        "r_arm": ((32.0, 25.0), (36.0, 35.5), (38.0, 45.5)),
        "l_leg": ((20.0, 41.0), (19.0, 51.5), (18.0, 62.0)),
        "r_leg": ((28.0, 41.0), (29.0, 51.5), (30.0, 62.0)),
    },
    "walk1": {
        "bob": -1.2, "lean": -2.0,
        "l_arm": ((16.0, 24.0), (18.5, 34.5), (20.5, 45.0)),
        "r_arm": ((32.0, 24.0), (29.5, 34.5), (27.5, 43.5)),
        "l_leg": ((20.0, 40.0), (16.0, 51.5), (13.5, 63.5)),
        "r_leg": ((28.0, 40.0), (31.0, 51.0), (32.0, 63.0)),
    },
    "walk2": {
        "bob": -0.3, "lean": 2.0,
        "l_arm": ((16.0, 24.5), (13.0, 34.5), (11.5, 44.0)),
        "r_arm": ((32.0, 24.5), (35.5, 35.0), (37.5, 46.0)),
        "l_leg": ((20.0, 40.0), (18.5, 52.0), (17.5, 63.5)),
        "r_leg": ((28.0, 40.0), (31.5, 50.5), (33.5, 63.5)),
    },
    "attack": {
        "bob": -2.5, "lean": -4.0,
        "l_arm": ((16.0, 23.5), (12.5, 33.0), (10.0, 38.5)),
        "r_arm": ((32.0, 21.5), (38.5, 12.0), (42.0,  5.0)),   # ném thùng
        "l_leg": ((20.0, 40.5), (17.0, 52.5), (14.5, 65.0)),
        "r_leg": ((28.0, 40.5), (30.5, 52.0), (31.5, 64.0)),
    },
}


def draw_loader(pose_name: str) -> Image.Image:
    W, H  = 48, 64
    pose  = POSES_LOADER[pose_name]
    bob   = pose["bob"]
    lean  = pose["lean"]
    canvas = Image.new("RGBA", (sx(W), sx(H)), (0, 0, 0, 0))
    draw   = ImageDraw.Draw(canvas)

    shadow = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    scx = 24.0 + lean * 0.2
    sd.ellipse([pt(scx - 9, 60), pt(scx + 9, 63)], fill=(0, 0, 0, 90))
    shadow = shadow.filter(ImageFilter.GaussianBlur(radius=sx(0.8)))
    canvas.alpha_composite(shadow)

    cx = 24.0 + lean * 0.22
    torso_t = 16.5 + bob
    torso_b = 38.5 + bob

    # back leg
    rl = [(p[0], p[1] + bob) for p in pose["r_leg"]]
    draw_limb(draw, rl, OVR_LD, OL, 3.8)
    draw_shoe(draw, rl[-1][0], rl[-1][1], 1.0, BOOT)

    # back arm
    la = [(p[0], p[1] + bob) for p in pose["l_arm"]]
    draw_limb(draw, la[:2], OVR_LD,  OL, 3.2)
    draw_limb(draw, la[1:], SKIN,    OL, 2.8)
    draw.ellipse(
        [pt(la[-1][0] - 1.8, la[-1][1] - 1.8),
         pt(la[-1][0] + 1.8, la[-1][1] + 1.8)],
        fill=SKIN, outline=OL, width=sx(0.7),
    )

    # torso (slightly hunched — torso shifted forward)
    draw.rounded_rectangle(
        [pt(cx - 8.5, torso_t), pt(cx + 8.5, torso_b)],
        radius=sx(2.5), fill=OVR_LD2, outline=OL, width=sx(1.0),
    )
    # collar
    draw.arc(
        [pt(cx - 5.0, torso_t - 1.0), pt(cx + 5.0, torso_t + 5.0)],
        start=200, end=340, fill=OVR_LD, width=sx(1.4),
    )

    # front arm (right): swings crate in attack, normal otherwise
    ra = [(p[0], p[1] + bob) for p in pose["r_arm"]]
    draw_limb(draw, ra[:2], OVR_LD2, OL, 3.2)
    draw_limb(draw, ra[1:], SKIN,    OL, 2.8)
    draw.ellipse(
        [pt(ra[-1][0] - 1.8, ra[-1][1] - 1.8),
         pt(ra[-1][0] + 1.8, ra[-1][1] + 1.8)],
        fill=SKIN, outline=OL, width=sx(0.7),
    )

    # crate prop
    if pose_name == "attack":
        # crate flying forward (near right hand launch point)
        bx, by = ra[-1][0] + 3.0, ra[-1][1] - 8.0
        draw_poly(draw, [
            (bx - 6.0, by - 4.5), (bx + 6.0, by - 4.5),
            (bx + 6.0, by + 4.5), (bx - 6.0, by + 4.5),
        ], BOX_WOOD, OL, 0.9)
        draw.line([pt(bx, by - 4.5), pt(bx, by + 4.5)],
                  fill=BOX_DARK, width=sx(0.6))
        draw.line([pt(bx - 6.0, by), pt(bx + 6.0, by)],
                  fill=BOX_DARK, width=sx(0.6))
        draw.line([pt(bx - 6.0, by - 4.5), pt(bx + 6.0, by + 4.5)],
                  fill=(*BOX_LIGHT[:3], 60), width=sx(0.5))
    else:
        # crate held at chest in idle/walk
        bx, by = cx, torso_t + 9.0
        draw_poly(draw, [
            (bx - 7.0, by - 5.0), (bx + 7.0, by - 5.0),
            (bx + 7.0, by + 5.0), (bx - 7.0, by + 5.0),
        ], BOX_WOOD, OL, 0.9)
        draw.line([pt(bx, by - 5.0), pt(bx, by + 5.0)],
                  fill=BOX_DARK, width=sx(0.7))
        draw.line([pt(bx - 7.0, by), pt(bx + 7.0, by)],
                  fill=BOX_DARK, width=sx(0.7))
        draw.line([pt(bx - 7.0, by - 5.0), pt(bx + 7.0, by + 5.0)],
                  fill=(*BOX_LIGHT[:3], 70), width=sx(0.5))

    # front leg
    ll = [(p[0], p[1] + bob) for p in pose["l_leg"]]
    draw_limb(draw, ll, OVR_LD2, OL, 3.8)
    draw_shoe(draw, ll[-1][0], ll[-1][1], -1.0, BOOT)

    # head
    hcx, hcy = cx, 9.5 + bob
    draw.ellipse(
        [pt(hcx - 6.5, hcy - 6.5), pt(hcx + 6.5, hcy + 7.5)],
        fill=SKIN, outline=OL, width=sx(1.0),
    )
    # short messy hair
    hair_pts = [
        (hcx - 6.3, hcy - 1.0),
        (hcx - 5.5, hcy - 7.0),
        (hcx - 0.5, hcy - 8.8),
        (hcx + 4.0, hcy - 7.2),
        (hcx + 6.5, hcy - 2.0),
        (hcx + 4.5, hcy - 0.8),
        (hcx + 1.0, hcy - 3.8),
        (hcx - 3.5, hcy - 3.2),
    ]
    draw_poly(draw, hair_pts, HAIR, OL, 0.7)

    # dim amber eyes
    for ex in (-2.5, 2.5):
        ecx, ecy = hcx + ex, hcy - 0.3
        draw.ellipse(
            [pt(ecx - 1.8, ecy - 1.5), pt(ecx + 1.8, ecy + 1.5)],
            fill=(*AMB_EYE_DIM[:3], 80),
        )
        draw.ellipse(
            [pt(ecx - 1.1, ecy - 0.9), pt(ecx + 1.1, ecy + 0.9)],
            fill=AMB_EYE_DIM,
        )

    # mouth
    draw.line(
        [pt(hcx - 1.8, hcy + 3.8), pt(hcx + 1.8, hcy + 4.2)],
        fill=rgba("#5A3828"), width=sx(0.9),
    )

    return canvas.resize((W, H), Image.Resampling.LANCZOS)


# ══════════════════════════════════════════════════════════════════════════
#  BOSS — Trưởng kho Sắt Gỉ  (72 × 96)
#  Người–máy lai: nửa trái = công nhân, nửa phải = tấm giáp sắt gỉ.
#  Vũ khí: búa tạ khổng lồ. Mắt phải = đèn đỏ.
# ══════════════════════════════════════════════════════════════════════════
POSES_BOSS: dict[str, dict] = {
    "idle": {
        "bob": 0.0, "lean": 0.0,
        "l_arm": ((26.0, 38.0), (20.0, 53.0), (16.0, 66.0)),
        "r_arm": ((46.0, 38.0), (53.0, 53.0), (57.0, 66.0)),
        "l_leg": ((30.0, 63.0), (28.5, 77.0), (27.0, 91.0)),
        "r_leg": ((42.0, 63.0), (43.5, 77.0), (45.0, 91.0)),
    },
    "walk1": {
        "bob": -2.0, "lean": -3.0,
        "l_arm": ((26.0, 37.0), (29.0, 52.0), (32.5, 65.0)),
        "r_arm": ((46.0, 37.0), (43.0, 51.5), (40.0, 62.5)),
        "l_leg": ((30.0, 62.0), (24.0, 75.5), (21.0, 90.5)),
        "r_leg": ((42.0, 62.0), (45.5, 75.0), (47.5, 90.0)),
    },
    "walk2": {
        "bob": -0.5, "lean": 3.0,
        "l_arm": ((26.0, 37.5), (21.0, 52.5), (17.5, 65.5)),
        "r_arm": ((46.0, 37.5), (52.5, 52.5), (56.5, 66.5)),
        "l_leg": ((30.0, 62.0), (27.5, 76.5), (26.0, 91.0)),
        "r_leg": ((42.0, 62.0), (45.5, 76.0), (48.5, 91.5)),
    },
    "attack": {
        "bob": -4.0, "lean": -6.0,
        "l_arm": ((26.0, 37.0), (25.0, 49.0), (24.0, 60.0)),
        "r_arm": ((46.0, 35.0), (56.0, 20.5), (63.0,  8.0)),   # búa tạ giơ cao
        "l_leg": ((30.0, 63.5), (26.0, 77.0), (22.5, 91.5)),
        "r_leg": ((42.0, 63.5), (44.5, 77.0), (45.5, 91.0)),
    },
}


def draw_boss(pose_name: str) -> Image.Image:
    W, H  = 72, 96
    pose  = POSES_BOSS[pose_name]
    bob   = pose["bob"]
    lean  = pose["lean"]
    canvas = Image.new("RGBA", (sx(W), sx(H)), (0, 0, 0, 0))
    draw   = ImageDraw.Draw(canvas)

    shadow = Image.new("RGBA", canvas.size, (0, 0, 0, 0))
    sd = ImageDraw.Draw(shadow)
    scx = 36.0 + lean * 0.2
    sd.ellipse([pt(scx - 16, 91), pt(scx + 16, 95)], fill=(0, 0, 0, 130))
    shadow = shadow.filter(ImageFilter.GaussianBlur(radius=sx(1.5)))
    canvas.alpha_composite(shadow)

    cx = 36.0 + lean * 0.25
    torso_t = 28.0 + bob
    torso_b = 62.0 + bob

    # ── back leg (right) — iron-plated ────────────────────────────────────
    rl = [(p[0], p[1] + bob) for p in pose["r_leg"]]
    draw_limb(draw, rl, B_IRON, OL, 6.0)
    # boot (heavy iron plate)
    bx, by = rl[-1]
    draw_poly(draw, [
        (bx - 6.0, by - 1.0), (bx + 7.5, by - 0.5),
        (bx + 8.5, by + 4.0), (bx - 4.5, by + 4.0),
    ], B_IRON, OL, 0.9)

    # ── back arm (left) — human side, foreman uniform ──────────────────────
    la = [(p[0], p[1] + bob) for p in pose["l_arm"]]
    draw_limb(draw, la[:2], B_UNI,  OL, 5.0)
    draw_limb(draw, la[1:], SKIN_D, OL, 4.2)
    draw.ellipse(
        [pt(la[-1][0] - 2.8, la[-1][1] - 2.8),
         pt(la[-1][0] + 2.8, la[-1][1] + 2.8)],
        fill=SKIN_D, outline=OL, width=sx(0.9),
    )

    # ── torso (boss is half and half) ─────────────────────────────────────
    # left half (human)
    draw.rounded_rectangle(
        [pt(cx - 14.0, torso_t), pt(cx + 2.0, torso_b)],
        radius=sx(3.5), fill=B_UNI2, outline=OL, width=sx(1.0),
    )
    # right half (iron plate)
    draw.rounded_rectangle(
        [pt(cx - 2.0, torso_t), pt(cx + 14.0, torso_b)],
        radius=sx(3.5), fill=B_IRON, outline=OL, width=sx(1.0),
    )
    # iron plate highlight + rivets
    draw.line(
        [pt(cx - 2.0, torso_t + 1.5), pt(cx + 13.5, torso_t + 1.5)],
        fill=B_IRON_L, width=sx(0.7),
    )
    for rvx, rvy in [(cx + 2.0, torso_t + 4.0), (cx + 8.5, torso_t + 4.0),
                     (cx + 2.0, torso_t + 14.0), (cx + 8.5, torso_t + 14.0),
                     (cx + 2.0, torso_t + 24.0), (cx + 8.5, torso_t + 24.0)]:
        draw.ellipse(
            [pt(rvx - 1.0, rvy - 1.0), pt(rvx + 1.0, rvy + 1.0)], fill=BOLT,
        )
    # rust on iron side
    draw.line([pt(cx + 5.0, torso_t + 6.0), pt(cx + 6.0, torso_t + 18.0)],
              fill=B_RUST_L, width=sx(0.7))
    draw.line([pt(cx + 10.0, torso_t + 8.0), pt(cx + 11.0, torso_t + 20.0)],
              fill=B_RUST, width=sx(0.6))
    # steam venting from right shoulder joint
    for sx_off, sy_off, sr in [
        (cx + 15.0, torso_t + 2.0, 3.5),
        (cx + 18.0, torso_t - 3.0, 2.8),
        (cx + 20.5, torso_t - 7.5, 2.2),
    ]:
        draw.ellipse(
            [pt(sx_off - sr, sy_off - sr), pt(sx_off + sr, sy_off + sr)],
            fill=STEAM_COL,
        )

    # ── front arm (right) — iron machine arm + sledgehammer ───────────────
    ra = [(p[0], p[1] + bob) for p in pose["r_arm"]]
    draw_limb(draw, ra[:2], B_IRON,   OL, 6.5)
    draw_limb(draw, ra[1:], B_IRON_L, OL, 5.5)
    # iron plate over elbow joint
    draw.ellipse(
        [pt(ra[1][0] - 5.0, ra[1][1] - 5.0),
         pt(ra[1][0] + 5.0, ra[1][1] + 5.0)],
        fill=B_IRON, outline=OL, width=sx(0.8),
    )

    # sledgehammer
    hx, hy = ra[-1]
    if pose_name == "attack":
        # handle raised diagonally
        he_x, he_y = hx + 1.5, hy - 22.0
        draw.line([pt(hx, hy), pt(he_x, he_y)],
                  fill=OL, width=sx(3.5))
        draw.line([pt(hx, hy), pt(he_x, he_y)],
                  fill=B_UNI, width=sx(2.5))
        # hammer head at top
        draw_poly(draw, [
            (he_x - 7.0, he_y - 6.0), (he_x + 7.0, he_y - 6.0),
            (he_x + 7.0, he_y + 2.5), (he_x - 7.0, he_y + 2.5),
        ], B_IRON, OL, 1.0)
        # rust on hammer
        draw.line([pt(he_x - 3.0, he_y - 5.5), pt(he_x - 2.0, he_y + 2.0)],
                  fill=B_RUST_L, width=sx(0.7))
    else:
        # hammer resting at side
        he_x, he_y = hx + 2.0, hy + 14.0
        draw.line([pt(hx, hy), pt(he_x, he_y)],
                  fill=OL,     width=sx(3.5))
        draw.line([pt(hx, hy), pt(he_x, he_y)],
                  fill=B_UNI,  width=sx(2.5))
        draw_poly(draw, [
            (he_x - 7.5, he_y - 1.0), (he_x + 7.5, he_y - 1.0),
            (he_x + 7.5, he_y + 8.0), (he_x - 7.5, he_y + 8.0),
        ], B_IRON, OL, 1.0)
        draw.line([pt(he_x - 3.0, he_y), pt(he_x - 2.0, he_y + 7.0)],
                  fill=B_RUST_L, width=sx(0.7))

    # ── front leg (left) — bulky foreman pants ────────────────────────────
    ll = [(p[0], p[1] + bob) for p in pose["l_leg"]]
    draw_limb(draw, ll, B_UNI2, OL, 6.0)
    # boot
    bx2, by2 = ll[-1]
    draw_poly(draw, [
        (bx2 - 7.5, by2 - 1.0), (bx2 + 6.0, by2 - 0.5),
        (bx2 + 7.0, by2 + 4.0), (bx2 - 5.5, by2 + 4.0),
    ], BOOT, OL, 0.9)

    # ── neck ──────────────────────────────────────────────────────────────
    draw.rounded_rectangle(
        [pt(cx - 3.5, torso_t - 3.5), pt(cx + 3.5, torso_t + 3.5)],
        radius=sx(1.5), fill=SKIN_D,
    )

    # ── head ──────────────────────────────────────────────────────────────
    hcx, hcy = cx, 15.5 + bob
    draw.ellipse(
        [pt(hcx - 9.5, hcy - 9.0), pt(hcx + 9.5, hcy + 10.5)],
        fill=SKIN, outline=OL, width=sx(1.1),
    )
    # graying foreman hair
    hair_pts = [
        (hcx - 9.2, hcy - 1.8),
        (hcx - 8.0, hcy - 9.5),
        (hcx - 2.0, hcy - 12.0),
        (hcx + 5.5, hcy - 10.0),
        (hcx + 9.5, hcy - 3.0),
        (hcx + 7.0, hcy - 1.2),
        (hcx + 1.0, hcy - 5.5),
        (hcx - 5.0, hcy - 5.0),
    ]
    draw_poly(draw, hair_pts, HAIR_GRAY, OL, 0.8)

    # left eye: human, slightly glazed
    draw.ellipse(
        [pt(hcx - 4.5, hcy - 1.5), pt(hcx - 0.5, hcy + 2.5)],
        fill=SKIN_D, outline=OL, width=sx(0.6),
    )
    draw.ellipse(
        [pt(hcx - 3.8, hcy - 0.8), pt(hcx - 1.2, hcy + 1.8)],
        fill=rgba("#3A3260"),
    )

    # right eye: machine (red glow)
    draw.ellipse(
        [pt(hcx + 0.5, hcy - 2.5), pt(hcx + 5.5, hcy + 3.5)],
        fill=(*B_EYE_GLOW[:3], 100),
    )
    draw.ellipse(
        [pt(hcx + 1.2, hcy - 1.8), pt(hcx + 4.8, hcy + 2.8)],
        fill=B_EYE_RED,
    )
    draw.ellipse(
        [pt(hcx + 2.0, hcy - 0.8), pt(hcx + 4.0, hcy + 1.8)],
        fill=B_EYE_GLOW,
    )

    # iron jaw plate (right side of face, bolted on)
    jaw_pts = [
        (hcx + 1.0, hcy + 3.0),
        (hcx + 9.5, hcy + 0.5),
        (hcx + 9.5, hcy + 9.5),
        (hcx + 2.0, hcy + 10.0),
    ]
    draw_poly(draw, jaw_pts, B_IRON, OL, 0.8)
    # rivets on jaw plate
    for rvx, rvy in [(hcx + 3.0, hcy + 4.5), (hcx + 7.5, hcy + 2.5),
                     (hcx + 7.0, hcy + 7.5)]:
        draw.ellipse(
            [pt(rvx - 0.9, rvy - 0.9), pt(rvx + 0.9, rvy + 0.9)], fill=BOLT,
        )

    # human mouth (grimace, left side)
    draw.line(
        [pt(hcx - 5.0, hcy + 6.0), pt(hcx + 0.5, hcy + 6.5)],
        fill=rgba("#5A3828"), width=sx(1.0),
    )
    # cigarette
    draw.line(
        [pt(hcx - 3.5, hcy + 6.2), pt(hcx - 7.5, hcy + 5.0)],
        fill=rgba("#E8D8C0"), width=sx(0.8),
    )
    draw.ellipse(
        [pt(hcx - 8.2, hcy + 4.2), pt(hcx - 7.0, hcy + 6.0)],
        fill=rgba("#FF6020"),
    )

    return canvas.resize((W, H), Image.Resampling.LANCZOS)


# ══════════════════════════════════════════════════════════════════════════
#  BACKGROUND SVG  (2400 × 1400)
#  Kho công nghiệp bỏ hoang: kệ sắt vô tận, bóng tối di chuyển,
#  ánh đèn huỳnh quang leo lét, nền bê-tông vết dầu + rỉ sét.
# ══════════════════════════════════════════════════════════════════════════
def make_bg_svg() -> str:
    return """<svg width="2400" height="1400" viewBox="0 0 2400 1400" xmlns="http://www.w3.org/2000/svg">
<defs>
  <linearGradient id="bg_g" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#07060C"/>
    <stop offset="40%"  stop-color="#0C0B16"/>
    <stop offset="70%"  stop-color="#10101A"/>
    <stop offset="100%" stop-color="#14110C"/>
  </linearGradient>
  <linearGradient id="floor_g" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#1E1A14"/>
    <stop offset="55%"  stop-color="#15120E"/>
    <stop offset="100%" stop-color="#0E0C09"/>
  </linearGradient>
  <radialGradient id="lp1" cx="15%" cy="0%" r="60%">
    <stop offset="0%"   stop-color="#D4920A" stop-opacity="0.28"/>
    <stop offset="100%" stop-color="#D4920A" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="lp2" cx="50%" cy="0%" r="60%">
    <stop offset="0%"   stop-color="#C87E06" stop-opacity="0.22"/>
    <stop offset="100%" stop-color="#C87E06" stop-opacity="0"/>
  </radialGradient>
  <radialGradient id="lp3" cx="82%" cy="0%" r="55%">
    <stop offset="0%"   stop-color="#B86A04" stop-opacity="0.18"/>
    <stop offset="100%" stop-color="#B86A04" stop-opacity="0"/>
  </radialGradient>
  <linearGradient id="rust_drip" x1="0" y1="0" x2="0" y2="1">
    <stop offset="0%"   stop-color="#7A3212" stop-opacity="0.85"/>
    <stop offset="100%" stop-color="#7A3212" stop-opacity="0"/>
  </linearGradient>
  <radialGradient id="vignette" cx="50%" cy="50%" r="70%">
    <stop offset="0%"   stop-color="#000000" stop-opacity="0"/>
    <stop offset="100%" stop-color="#000000" stop-opacity="0.72"/>
  </radialGradient>
  <filter id="glow_warm">
    <feGaussianBlur stdDeviation="16" result="b"/>
    <feMerge><feMergeNode in="b"/><feMergeNode in="SourceGraphic"/></feMerge>
  </filter>
</defs>

<!-- ── BASE ─────────────────────────────────────────────────────────── -->
<rect width="2400" height="1400" fill="url(#bg_g)"/>

<!-- ── CEILING (y 0-480) ────────────────────────────────────────────── -->
<rect x="0" y="0" width="2400" height="480" fill="#09081A"/>

<!-- I-Beams — perspective depth (front to back, getting thinner) -->
<!-- Beam 1 (front, y=54) -->
<rect x="0" y="48"  width="2400" height="9"  fill="#201E2E" rx="1"/>
<rect x="0" y="55"  width="2400" height="20" fill="#16142A" rx="1"/>
<rect x="0" y="73"  width="2400" height="9"  fill="#201E2E" rx="1"/>
<line x1="0" y1="55"  x2="2400" y2="55"  stroke="#2E2C42" stroke-width="1"/>
<line x1="0" y1="73"  x2="2400" y2="73"  stroke="#12102A" stroke-width="1"/>
<!-- Beam 2 -->
<rect x="0" y="132" width="2400" height="7"  fill="#1C1A2A" rx="1"/>
<rect x="0" y="137" width="2400" height="16" fill="#12101E" rx="1"/>
<rect x="0" y="151" width="2400" height="7"  fill="#1C1A2A" rx="1"/>
<!-- Beam 3 -->
<rect x="0" y="210" width="2400" height="6"  fill="#181620" rx="1"/>
<rect x="0" y="214" width="2400" height="13" fill="#10101C" rx="1"/>
<rect x="0" y="225" width="2400" height="6"  fill="#181620" rx="1"/>
<!-- Beam 4 -->
<rect x="0" y="278" width="2400" height="5"  fill="#141220" rx="1"/>
<rect x="0" y="281" width="2400" height="11" fill="#0E0C1A" rx="1"/>
<rect x="0" y="290" width="2400" height="5"  fill="#141220" rx="1"/>
<!-- Beam 5 (far) -->
<rect x="0" y="340" width="2400" height="4"  fill="#10101E" rx="1"/>
<rect x="0" y="342" width="2400" height="9"  fill="#0C0A18" rx="1"/>
<rect x="0" y="349" width="2400" height="4"  fill="#10101E" rx="1"/>

<!-- Hanging chains from Beam 1 -->
<g fill="none" stroke="#28263A" stroke-width="2.5">
  <path d="M 370 82 Q 371 200 369 320 Q 368 400 370 478"/>
  <path d="M 1200 82 Q 1200 200 1201 340 Q 1202 420 1200 480"/>
  <path d="M 2030 82 Q 2028 200 2030 300 Q 2032 380 2030 478"/>
</g>
<g fill="#1E1C2E" stroke="#2E2C44" stroke-width="1">
  <ellipse cx="370"  cy="148" rx="4" ry="8"/>
  <ellipse cx="370"  cy="170" rx="4" ry="8"/>
  <ellipse cx="370"  cy="192" rx="4" ry="8"/>
  <ellipse cx="1200" cy="145" rx="4" ry="8"/>
  <ellipse cx="1200" cy="167" rx="4" ry="8"/>
  <ellipse cx="1200" cy="189" rx="4" ry="8"/>
  <ellipse cx="2030" cy="160" rx="4" ry="8"/>
  <ellipse cx="2030" cy="182" rx="4" ry="8"/>
</g>

<!-- ── FLUORESCENT LIGHTS ────────────────────────────────────────────── -->
<!-- Light 1 (x=360, working) -->
<rect x="300"  y="82" width="120" height="16" fill="#181626" rx="2"/>
<rect x="303"  y="83" width="114" height="12" fill="#EEC870" rx="1" opacity="0.9" filter="url(#glow_warm)"/>
<rect x="303"  y="83" width="114" height="12" fill="#FFE8A0" rx="1" opacity="0.55"/>
<!-- Light 2 (x=760, half-dead) -->
<rect x="700"  y="82" width="120" height="16" fill="#181626" rx="2"/>
<rect x="703"  y="83" width="55"  height="12" fill="#C89018" rx="0" opacity="0.45"/>
<rect x="758"  y="83" width="62"  height="12" fill="#181624" rx="1"/>
<!-- Light 3 (x=1160, working) -->
<rect x="1100" y="82" width="120" height="16" fill="#181626" rx="2"/>
<rect x="1103" y="83" width="114" height="12" fill="#EEC870" rx="1" opacity="0.9" filter="url(#glow_warm)"/>
<rect x="1103" y="83" width="114" height="12" fill="#FFE8A0" rx="1" opacity="0.5"/>
<!-- Light 4 (x=1560, dead) -->
<rect x="1500" y="82" width="120" height="16" fill="#181626" rx="2"/>
<rect x="1503" y="83" width="114" height="12" fill="#131120" rx="1"/>
<!-- Light 5 (x=1960, dim warm) -->
<rect x="1900" y="82" width="120" height="16" fill="#181626" rx="2"/>
<rect x="1903" y="83" width="114" height="12" fill="#C28A14" rx="1" opacity="0.6"/>

<!-- ── LEFT SHELF BANK  (x 0–560) ────────────────────────────────────── -->
<rect x="0"   y="0"   width="560" height="1400" fill="#080714"/>
<!-- shelf bays -->
<rect x="0"   y="480" width="140" height="920"  fill="#09081A"/>
<rect x="140" y="480" width="140" height="920"  fill="#0B0A1C"/>
<rect x="280" y="480" width="140" height="920"  fill="#09081A"/>
<rect x="420" y="480" width="140" height="920"  fill="#0B0A1C"/>
<!-- steel uprights -->
<g fill="#1A1828" stroke="#22203A" stroke-width="1">
  <rect x="0"   y="0" width="12" height="1400"/>
  <rect x="136" y="0" width="12" height="1400"/>
  <rect x="276" y="0" width="12" height="1400"/>
  <rect x="416" y="0" width="12" height="1400"/>
  <rect x="548" y="0" width="12" height="1400"/>
</g>
<!-- horizontal shelf boards (5 levels) -->
<g fill="#181626" stroke="#282438" stroke-width="1">
  <rect x="0"   y="295" width="560" height="11" rx="1"/>
  <rect x="0"   y="455" width="560" height="11" rx="1"/>
  <rect x="0"   y="622" width="560" height="11" rx="1"/>
  <rect x="0"   y="790" width="560" height="11" rx="1"/>
  <rect x="0"   y="958" width="560" height="11" rx="1"/>
</g>
<!-- rust drips from shelf brackets -->
<g fill="url(#rust_drip)" opacity="0.65">
  <rect x="130" y="306"  width="4" height="148"/>
  <rect x="134" y="466"  width="3" height="155"/>
  <rect x="270" y="306"  width="4" height="148"/>
  <rect x="274" y="466"  width="3" height="150"/>
  <rect x="410" y="306"  width="4" height="150"/>
  <rect x="413" y="466"  width="3" height="157"/>
</g>
<!-- crates on shelves (level 1) -->
<g fill="#28201A" stroke="#1A140C" stroke-width="1">
  <rect x="8"   y="267" width="44" height="28" rx="2"/>
  <rect x="60"  y="271" width="36" height="24" rx="2"/>
  <rect x="150" y="264" width="52" height="31" rx="2"/>
  <rect x="212" y="270" width="36" height="25" rx="2"/>
  <rect x="294" y="268" width="42" height="27" rx="2"/>
  <rect x="440" y="266" width="46" height="29" rx="2"/>
</g>
<!-- box plank lines -->
<g stroke="#362A1E" stroke-width="0.8" fill="none">
  <line x1="30"  y1="267" x2="30"  y2="295"/>
  <line x1="176" y1="264" x2="176" y2="295"/>
  <line x1="315" y1="268" x2="315" y2="295"/>
</g>
<!-- metal containers level 3 -->
<g fill="#222232" stroke="#16141E" stroke-width="1">
  <rect x="6"   y="591" width="56" height="31" rx="2"/>
  <rect x="68"  y="597" width="40" height="25" rx="2"/>
  <rect x="154" y="589" width="64" height="33" rx="2"/>
  <rect x="296" y="592" width="52" height="29" rx="2"/>
  <rect x="434" y="591" width="46" height="31" rx="2"/>
</g>
<rect x="10"  y="594" width="8"  height="24" fill="#6A2E0C" opacity="0.5" rx="1"/>
<rect x="160" y="592" width="6"  height="28" fill="#5C2808" opacity="0.6" rx="1"/>
<!-- separator line shelf/corridor -->
<line x1="560" y1="0" x2="560" y2="1400" stroke="#201E34" stroke-width="2"/>

<!-- ── RIGHT SHELF BANK  (x 1840–2400) ──────────────────────────────── -->
<rect x="1840" y="0"   width="560" height="1400" fill="#080714"/>
<rect x="1840" y="480" width="140" height="920"  fill="#09081A"/>
<rect x="1980" y="480" width="140" height="920"  fill="#0B0A1C"/>
<rect x="2120" y="480" width="140" height="920"  fill="#09081A"/>
<rect x="2260" y="480" width="140" height="920"  fill="#0B0A1C"/>
<g fill="#1A1828" stroke="#22203A" stroke-width="1">
  <rect x="1838" y="0" width="12" height="1400"/>
  <rect x="1978" y="0" width="12" height="1400"/>
  <rect x="2118" y="0" width="12" height="1400"/>
  <rect x="2258" y="0" width="12" height="1400"/>
  <rect x="2388" y="0" width="12" height="1400"/>
</g>
<g fill="#181626" stroke="#282438" stroke-width="1">
  <rect x="1850" y="295" width="540" height="11" rx="1"/>
  <rect x="1850" y="455" width="540" height="11" rx="1"/>
  <rect x="1850" y="622" width="540" height="11" rx="1"/>
  <rect x="1850" y="790" width="540" height="11" rx="1"/>
  <rect x="1850" y="958" width="540" height="11" rx="1"/>
</g>
<g fill="url(#rust_drip)" opacity="0.6">
  <rect x="1974" y="306" width="4" height="148"/>
  <rect x="1978" y="466" width="3" height="152"/>
  <rect x="2114" y="306" width="4" height="148"/>
  <rect x="2118" y="466" width="3" height="155"/>
</g>
<g fill="#26201A" stroke="#1A140C" stroke-width="1">
  <rect x="1854" y="267" width="44" height="28" rx="2"/>
  <rect x="1906" y="271" width="36" height="24" rx="2"/>
  <rect x="1994" y="264" width="52" height="31" rx="2"/>
  <rect x="2142" y="268" width="42" height="27" rx="2"/>
  <rect x="2272" y="269" width="40" height="26" rx="2"/>
</g>
<!-- metal drum right side level 3 -->
<g stroke="#14141E" stroke-width="1">
  <ellipse cx="1876" cy="606" rx="28" ry="13" fill="#212032"/>
  <rect x="1848" y="590" width="56" height="30" fill="#1E1C2C" rx="4"/>
  <ellipse cx="1876" cy="590" rx="28" ry="11" fill="#2A293C"/>
  <line x1="1848" y1="605" x2="1904" y2="605" stroke="#2A2840" stroke-width="1"/>
  <rect x="1878" y="590" width="5"  height="30" fill="#7A3212" opacity="0.4" rx="2"/>
</g>
<line x1="1840" y1="0" x2="1840" y2="1400" stroke="#201E34" stroke-width="2"/>

<!-- ── CORRIDOR FAR WALL ───────────────────────────────────────────── -->
<polygon points="560,300 1840,300 1840,540 560,540" fill="#09080E"/>
<polygon points="760,360 1640,360 1640,480 760,480" fill="#070608"/>
<!-- hint of deeper darkness -->
<ellipse cx="1200" cy="420" rx="360" ry="80" fill="#04040A" opacity="0.8"/>

<!-- ── FLOOR (y 880–1400) ─────────────────────────────────────────── -->
<rect x="0" y="880" width="2400" height="520" fill="url(#floor_g)"/>
<rect x="0" y="878" width="2400" height="8"   fill="#0A0808" opacity="0.9"/>
<!-- perspective tiles: horizontal -->
<g stroke="#221E18" stroke-width="1" fill="none" opacity="0.45">
  <line x1="0" y1="924"  x2="2400" y2="924"/>
  <line x1="0" y1="975"  x2="2400" y2="975"/>
  <line x1="0" y1="1038" x2="2400" y2="1038"/>
  <line x1="0" y1="1115" x2="2400" y2="1115"/>
  <line x1="0" y1="1210" x2="2400" y2="1210"/>
  <line x1="0" y1="1325" x2="2400" y2="1325"/>
</g>
<!-- perspective tiles: vertical (converging) -->
<g stroke="#1E1A14" stroke-width="1" fill="none" opacity="0.35">
  <line x1="560"  y1="880" x2="475"  y2="1400"/>
  <line x1="760"  y1="880" x2="680"  y2="1400"/>
  <line x1="960"  y1="880" x2="900"  y2="1400"/>
  <line x1="1200" y1="880" x2="1200" y2="1400"/>
  <line x1="1440" y1="880" x2="1500" y2="1400"/>
  <line x1="1640" y1="880" x2="1720" y2="1400"/>
  <line x1="1840" y1="880" x2="1924" y2="1400"/>
</g>
<!-- floor cracks -->
<path d="M 430 942 Q 465 985 448 1062 L 466 1145" stroke="#0C0A08" stroke-width="2" fill="none"/>
<path d="M 1560 1025 Q 1598 1074 1578 1152 Q 1558 1204 1590 1265" stroke="#0E0C0A" stroke-width="2" fill="none"/>
<path d="M 1095 1182 L 1138 1243 Q 1158 1272 1130 1325" stroke="#0C0A08" stroke-width="1.5" fill="none"/>
<!-- oil stains -->
<ellipse cx="785"  cy="1105" rx="122" ry="46" fill="#0A0810" opacity="0.68"/>
<ellipse cx="1400" cy="1282" rx="164" ry="56" fill="#08060E" opacity="0.62"/>
<ellipse cx="2045" cy="988"  rx="90"  ry="32" fill="#0A0810" opacity="0.58"/>
<!-- rust water puddles -->
<ellipse cx="648"  cy="1044" rx="80"  ry="28" fill="#5C2A0A" opacity="0.35"/>
<ellipse cx="1685" cy="1185" rx="102" ry="36" fill="#4A1E06" opacity="0.30"/>
<ellipse cx="906"  cy="1345" rx="72"  ry="23" fill="#521E04" opacity="0.28"/>
<!-- light pools on floor -->
<ellipse cx="360"  cy="1180" rx="175" ry="82" fill="url(#lp1)" opacity="0.9"/>
<ellipse cx="1200" cy="1100" rx="200" ry="90" fill="url(#lp2)" opacity="0.8"/>
<ellipse cx="1960" cy="1220" rx="160" ry="70" fill="url(#lp3)" opacity="0.75"/>

<!-- ── FOREGROUND OBJECTS ─────────────────────────────────────────── -->
<!-- stacked crates left (corridor entrance) -->
<rect x="578" y="802" width="112" height="78"  fill="#3A2C18" stroke="#261E10" stroke-width="2" rx="3"/>
<line x1="578"  y1="841" x2="690"  y2="841" stroke="#4C3A22" stroke-width="1"/>
<line x1="634"  y1="802" x2="634"  y2="880" stroke="#4C3A22" stroke-width="1"/>
<rect x="590" y="726" width="90"  height="76"  fill="#443018" stroke="#2C201A" stroke-width="2" rx="3"/>
<line x1="590"  y1="764" x2="680"  y2="764" stroke="#524022" stroke-width="1"/>
<line x1="635"  y1="726" x2="635"  y2="802" stroke="#524022" stroke-width="1"/>
<rect x="652" y="695" width="55"  height="48"  fill="#382A10" stroke="#221A0A" stroke-width="1.5" rx="2"/>
<line x1="652"  y1="719" x2="707"  y2="719" stroke="#46341A" stroke-width="1"/>
<!-- right drums (corridor entrance right) -->
<ellipse cx="1830" cy="888" rx="44" ry="15" fill="#282638"/>
<rect x="1786" y="855" width="88"  height="49" fill="#22202E" stroke="#18161E" stroke-width="1.5" rx="4"/>
<ellipse cx="1830" cy="855" rx="44" ry="14" fill="#2E2C3C"/>
<line x1="1786" y1="879" x2="1874" y2="879" stroke="#303042" stroke-width="1"/>
<line x1="1786" y1="866" x2="1874" y2="866" stroke="#2A283A" stroke-width="1"/>
<rect x="1836" y="855" width="5"   height="48" fill="#7A3212" opacity="0.45" rx="2"/>
<ellipse cx="1892" cy="893" rx="40" ry="13" fill="#201E2C"/>
<rect x="1852" y="860" width="80"  height="47" fill="#1E1C2A" stroke="#12101A" stroke-width="1.5" rx="4"/>
<ellipse cx="1892" cy="860" rx="40" ry="12" fill="#2A2838"/>

<!-- ── ATMOSPHERE ─────────────────────────────────────────────────── -->
<!-- living shadow pools on floor -->
<ellipse cx="1005" cy="1065" rx="238" ry="62" fill="#050410" opacity="0.82"/>
<ellipse cx="1605" cy="952"  rx="198" ry="52" fill="#060510" opacity="0.72"/>
<ellipse cx="400"  cy="1198" rx="160" ry="44" fill="#050410" opacity="0.66"/>
<ellipse cx="1900" cy="1305" rx="220" ry="58" fill="#060510" opacity="0.62"/>
<!-- ground mist -->
<rect x="0" y="1282" width="2400" height="118" fill="#0C0B1A" opacity="0.38"/>
<rect x="0" y="1345" width="2400" height="55"  fill="#08071A" opacity="0.52"/>
<!-- dust particles near lights -->
<g fill="#C8A855" opacity="0.15">
  <circle cx="382"  cy="210" r="2"/>   <circle cx="416"  cy="268" r="1.5"/>
  <circle cx="345"  cy="330" r="2"/>   <circle cx="1148" cy="188" r="2"/>
  <circle cx="1185" cy="248" r="1.5"/> <circle cx="1220" cy="308" r="2"/>
  <circle cx="1104" cy="385" r="1.5"/> <circle cx="1958" cy="226" r="2"/>
  <circle cx="1992" cy="305" r="1.5"/> <circle cx="368"  cy="155" r="1.5"/>
</g>
<!-- vignette overlay -->
<rect width="2400" height="1400" fill="url(#vignette)"/>
<!-- top darkening -->
<rect x="0" y="0"    width="2400" height="60"  fill="#000000" opacity="0.45"/>
<!-- bottom darkening -->
<rect x="0" y="1305" width="2400" height="95"  fill="#000000" opacity="0.52"/>
</svg>"""


# ══════════════════════════════════════════════════════════════════════════
#  MAIN
# ══════════════════════════════════════════════════════════════════════════
CHARACTERS = [
    ("kho_hang_guard",  draw_guard,  POSES_GUARD),
    ("kho_hang_loader", draw_loader, POSES_LOADER),
    ("boss_kho_hang",   draw_boss,   POSES_BOSS),
]


def main() -> None:
    CHARS.mkdir(parents=True, exist_ok=True)
    MAPS.mkdir(parents=True,  exist_ok=True)

    # character sprites
    poses = ("idle", "walk1", "walk2", "attack")
    for stem, draw_fn, _ in CHARACTERS:
        for pose_name in poses:
            img  = draw_fn(pose_name)
            path = CHARS / f"{stem}_{pose_name}.png"
            img.save(path)
            print(f"  wrote {path.name}")

    # background SVG
    bg_path = MAPS / "kho_hang_bg.svg"
    bg_path.write_text(make_bg_svg(), encoding="utf-8")
    print(f"  wrote {bg_path.name}")

    print("\nDone — Kho Hang assets generated.")


if __name__ == "__main__":
    main()
