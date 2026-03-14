"""
Regenerate all lower-park NPC sprite sheets (humans + animals).
Run from project root:

  "C:\\Program Files\\PostgreSQL\\18\\pgAdmin 4\\python\\python.exe" tools/regenerate_park_npc_sheets.py
"""

from __future__ import annotations

from pathlib import Path
from typing import Iterable

from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
OUT_DIR = ROOT / "assets" / "art" / "hub"

FRAME_W = 56
FRAME_H = 80
FRAMES = 4


class CharSpec:
    def __init__(
        self,
        name: str,
        shirt: tuple[int, int, int, int],
        pants: tuple[int, int, int, int],
        hair: tuple[int, int, int, int],
        skin: tuple[int, int, int, int],
        accent: tuple[int, int, int, int],
        style: str,
    ) -> None:
        self.name = name
        self.shirt = shirt
        self.pants = pants
        self.hair = hair
        self.skin = skin
        self.accent = accent
        self.style = style


class AnimalSpec:
    def __init__(
        self,
        name: str,
        body: tuple[int, int, int, int],
        patch: tuple[int, int, int, int],
        eye: tuple[int, int, int, int],
        style: str,
    ) -> None:
        self.name = name
        self.body = body
        self.patch = patch
        self.eye = eye
        self.style = style


def _new_sheet() -> Image.Image:
    return Image.new("RGBA", (FRAME_W * FRAMES, FRAME_H), (0, 0, 0, 0))


def _draw_human_frame(draw: ImageDraw.ImageDraw, spec: CharSpec, x0: int, i: int) -> None:
    arm_shift = (-2, -1, 1, 2)[i]
    leg_shift = (-1, 1, 1, -1)[i]
    body_shift = (0, -1, 0, 1)[i]

    # Shadow
    draw.ellipse((x0 + 16, 73, x0 + 40, 78), fill=(0, 0, 0, 70))

    # Legs
    draw.rounded_rectangle((x0 + 21 + leg_shift, 48, x0 + 27 + leg_shift, 73), 2, fill=spec.pants)
    draw.rounded_rectangle((x0 + 29 - leg_shift, 48, x0 + 35 - leg_shift, 73), 2, fill=spec.pants)
    draw.rounded_rectangle((x0 + 19 + leg_shift, 72, x0 + 29 + leg_shift, 76), 2, fill=(30, 30, 30, 240))
    draw.rounded_rectangle((x0 + 27 - leg_shift, 72, x0 + 37 - leg_shift, 76), 2, fill=(30, 30, 30, 240))

    # Arms
    draw.rounded_rectangle((x0 + 13 + arm_shift, 30, x0 + 20 + arm_shift, 50), 3, fill=spec.skin)
    draw.rounded_rectangle((x0 + 36 - arm_shift, 30, x0 + 43 - arm_shift, 50), 3, fill=spec.skin)

    # Body
    draw.rounded_rectangle((x0 + 19, 26 + body_shift, x0 + 37, 51 + body_shift), 4, fill=spec.shirt)
    draw.line((x0 + 28, 28 + body_shift, x0 + 28, 50 + body_shift), fill=(255, 255, 255, 40), width=1)

    if spec.style == "vendor":
        draw.rounded_rectangle((x0 + 21, 35 + body_shift, x0 + 35, 57 + body_shift), 3, fill=spec.accent)
        draw.rectangle((x0 + 24, 26 + body_shift, x0 + 26, 35 + body_shift), fill=spec.accent)
        draw.rectangle((x0 + 30, 26 + body_shift, x0 + 32, 35 + body_shift), fill=spec.accent)
    elif spec.style == "oldman":
        draw.rectangle((x0 + 42, 28, x0 + 44, 74), fill=(105, 72, 42, 255))
        draw.rounded_rectangle((x0 + 20, 35, x0 + 36, 38), 1, fill=(240, 240, 240, 180))
    elif spec.style == "citizen":
        draw.rounded_rectangle((x0 + 23, 30 + body_shift, x0 + 33, 34 + body_shift), 2, fill=spec.accent)
    elif spec.style == "customer":
        draw.rounded_rectangle((x0 + 22, 29 + body_shift, x0 + 34, 33 + body_shift), 2, fill=spec.accent)

    # Neck + head
    draw.rectangle((x0 + 25, 21, x0 + 31, 26), fill=spec.skin)
    draw.rounded_rectangle((x0 + 20, 6, x0 + 36, 24), 6, fill=spec.skin)

    # Hair and face accents
    draw.rounded_rectangle((x0 + 19, 4, x0 + 37, 14), 5, fill=spec.hair)
    if spec.style == "oldman":
        draw.rounded_rectangle((x0 + 20, 4, x0 + 37, 10), 5, fill=(220, 220, 220, 240))
        draw.rectangle((x0 + 22, 12, x0 + 27, 16), outline=(130, 95, 55, 255), width=1)
        draw.rectangle((x0 + 29, 12, x0 + 34, 16), outline=(130, 95, 55, 255), width=1)
    elif spec.style == "vendor":
        draw.polygon([(x0 + 28, 1), (x0 + 10, 12), (x0 + 46, 12)], fill=(235, 202, 123, 255))

    # Eyes and mouth
    blink = i == 1
    if blink:
        draw.line((x0 + 24, 15, x0 + 26, 15), fill=(40, 30, 20, 255), width=1)
        draw.line((x0 + 30, 15, x0 + 32, 15), fill=(40, 30, 20, 255), width=1)
    else:
        draw.ellipse((x0 + 24, 14, x0 + 26, 16), fill=(30, 20, 20, 255))
        draw.ellipse((x0 + 30, 14, x0 + 32, 16), fill=(30, 20, 20, 255))

    mouth_y = 19 + (1 if i == 2 else 0)
    draw.line((x0 + 25, mouth_y, x0 + 31, mouth_y), fill=(150, 80, 70, 255), width=1)


def _draw_animal_frame(draw: ImageDraw.ImageDraw, spec: AnimalSpec, x0: int, i: int) -> None:
    bounce = (-1, 0, 1, 0)[i]
    tail = (-3, -1, 2, 4)[i]
    ear_y = (0, -1, 0, 1)[i]

    draw.ellipse((x0 + 15, 67, x0 + 41, 73), fill=(0, 0, 0, 60))

    if spec.style == "dog":
        draw.rounded_rectangle((x0 + 16, 38 + bounce, x0 + 40, 60 + bounce), 8, fill=spec.body)
        draw.rounded_rectangle((x0 + 34, 30 + bounce, x0 + 48, 45 + bounce), 6, fill=spec.body)
        draw.rounded_rectangle((x0 + 30, 42 + bounce, x0 + 36, 48 + bounce), 2, fill=spec.patch)
        draw.polygon([(x0 + 35, 30 + bounce + ear_y), (x0 + 39, 22 + bounce + ear_y), (x0 + 41, 32 + bounce + ear_y)], fill=spec.patch)
        draw.polygon([(x0 + 45, 30 + bounce + ear_y), (x0 + 47, 23 + bounce + ear_y), (x0 + 49, 32 + bounce + ear_y)], fill=spec.patch)
        draw.line((x0 + 16, 48 + bounce, x0 + 8 + tail, 44 + bounce), fill=spec.body, width=4)
        draw.ellipse((x0 + 41, 35 + bounce, x0 + 43, 37 + bounce), fill=spec.eye)
        draw.ellipse((x0 + 45, 35 + bounce, x0 + 47, 37 + bounce), fill=spec.eye)
    elif spec.style == "cat":
        draw.rounded_rectangle((x0 + 18, 40 + bounce, x0 + 38, 61 + bounce), 8, fill=spec.body)
        draw.rounded_rectangle((x0 + 32, 29 + bounce, x0 + 46, 42 + bounce), 6, fill=spec.body)
        draw.polygon([(x0 + 34, 30 + bounce + ear_y), (x0 + 37, 22 + bounce + ear_y), (x0 + 39, 31 + bounce + ear_y)], fill=spec.patch)
        draw.polygon([(x0 + 42, 30 + bounce + ear_y), (x0 + 45, 22 + bounce + ear_y), (x0 + 47, 31 + bounce + ear_y)], fill=spec.patch)
        draw.arc((x0 + 10 + tail, 32 + bounce, x0 + 25 + tail, 56 + bounce), 260, 40, fill=spec.body, width=3)
        draw.ellipse((x0 + 36, 34 + bounce, x0 + 38, 36 + bounce), fill=spec.eye)
        draw.ellipse((x0 + 41, 34 + bounce, x0 + 43, 36 + bounce), fill=spec.eye)
    else:  # bird
        draw.ellipse((x0 + 18, 42 + bounce, x0 + 40, 62 + bounce), fill=spec.body)
        draw.ellipse((x0 + 30, 30 + bounce, x0 + 45, 44 + bounce), fill=spec.body)
        draw.polygon([(x0 + 45, 36 + bounce), (x0 + 52, 39 + bounce), (x0 + 45, 42 + bounce)], fill=(245, 176, 77, 255))
        wing_shift = (-1, 0, 1, 0)[i]
        draw.ellipse((x0 + 22 + wing_shift, 46 + bounce, x0 + 33 + wing_shift, 56 + bounce), fill=spec.patch)
        draw.line((x0 + 18, 48 + bounce, x0 + 12 + tail, 46 + bounce), fill=spec.body, width=2)
        draw.ellipse((x0 + 35, 35 + bounce, x0 + 37, 37 + bounce), fill=spec.eye)


def _render_human_sheet(spec: CharSpec) -> Image.Image:
    img = _new_sheet()
    draw = ImageDraw.Draw(img)
    for i in range(FRAMES):
        _draw_human_frame(draw, spec, i * FRAME_W, i)
    return img


def _render_animal_sheet(spec: AnimalSpec) -> Image.Image:
    img = _new_sheet()
    draw = ImageDraw.Draw(img)
    for i in range(FRAMES):
        _draw_animal_frame(draw, spec, i * FRAME_W, i)
    return img


def _save(name: str, image: Image.Image) -> None:
    OUT_DIR.mkdir(parents=True, exist_ok=True)
    path = OUT_DIR / name
    image.save(path)
    print(f"generated {path}")


def _build() -> Iterable[tuple[str, Image.Image]]:
    humans = [
        CharSpec("npc_customer_sheet.png", (235, 239, 245, 255), (64, 84, 98, 255), (25, 20, 18, 255), (231, 186, 152, 255), (118, 142, 166, 255), "customer"),
        CharSpec("npc_female_citizen_sheet.png", (240, 143, 178, 255), (106, 74, 136, 255), (40, 28, 24, 255), (239, 197, 171, 255), (255, 229, 151, 255), "citizen"),
        CharSpec("npc_vendor_sheet.png", (37, 109, 180, 255), (58, 77, 40, 255), (20, 18, 15, 255), (224, 173, 139, 255), (37, 88, 45, 255), "vendor"),
        CharSpec("npc_oldman_sheet.png", (206, 219, 179, 255), (105, 105, 105, 255), (205, 205, 205, 255), (210, 163, 130, 255), (180, 146, 116, 255), "oldman"),
    ]
    animals = [
        AnimalSpec("dog_park_sheet.png", (173, 119, 82, 255), (101, 73, 52, 255), (20, 14, 14, 255), "dog"),
        AnimalSpec("cat_park_sheet.png", (117, 127, 138, 255), (245, 236, 219, 255), (18, 18, 18, 255), "cat"),
        AnimalSpec("bird_park_sheet.png", (92, 136, 187, 255), (227, 247, 182, 255), (24, 24, 24, 255), "bird"),
    ]

    for spec in humans:
        yield spec.name, _render_human_sheet(spec)
    for spec in animals:
        yield spec.name, _render_animal_sheet(spec)


if __name__ == "__main__":
    for filename, image in _build():
        _save(filename, image)
    print("park npc sheets regenerated")
