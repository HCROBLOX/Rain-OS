"""Sinh ảnh nền Rain Bloom (cánh hoa mờ, gợi nhớ ảnh nền mặc định của Windows 11) cho Rain OS 6.1.
Chạy: python3 tools/make_bloom.py <thư mục gốc>  (build.sh gọi sau make_ui_assets.py)
Cho ra rain-bloom-dark.png và rain-bloom-light.png, 2560x1440."""
import math
import os
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = sys.argv[1] if len(sys.argv) > 1 else "."
WALL = os.path.join(ROOT, "config/includes.chroot/usr/share/backgrounds/rainos")
os.makedirs(WALL, exist_ok=True)

W, H = 2560, 1440
S = 2  # dựng ở nửa độ phân giải cho nhanh, phóng lên sau
w, h = W // S, H // S
CX, CY = int(w * 0.52), int(h * 0.56)


def gradient(top, bottom):
    col = Image.new("RGB", (1, h))
    px = col.load()
    for y in range(h):
        t = y / max(1, h - 1)
        px[0, y] = tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
    return col.resize((w, h))


def petal_mask(length, width, angle, blur):
    """Một cánh hoa hình elip, gốc nằm ở tâm, hướng theo góc angle (radian)."""
    pts = []
    for k in range(160):
        t = 2 * math.pi * k / 160
        x = math.cos(t) * length / 2 + length / 2
        y = math.sin(t) * width / 2
        pts.append((CX + x * math.cos(angle) - y * math.sin(angle),
                    CY + x * math.sin(angle) + y * math.cos(angle)))
    m = Image.new("L", (w, h), 0)
    ImageDraw.Draw(m).polygon(pts, fill=255)
    return m.filter(ImageFilter.GaussianBlur(blur))


def bloom(base, palette, ring, mode):
    """ring: danh sách (số cánh, dài, rộng, lệch góc, độ mờ, độ đậm)."""
    out = base
    n_col = len(palette)
    for ring_i, (count, length, width, offset, blur, power) in enumerate(ring):
        for i in range(count):
            ang = offset + 2 * math.pi * i / count
            mask = petal_mask(length, width, ang, blur).point(lambda v, p=power: int(v * p))
            color = palette[(i + ring_i) % n_col]
            layer = Image.new("RGB", (w, h), color)
            if mode == "dark":
                # cộng sáng: cánh chồng lên nhau sáng dần như đèn
                out = ImageChops.add(out, Image.composite(layer, Image.new("RGB", (w, h)), mask))
            else:
                out = Image.composite(layer, out, mask)
    return out


def vignette(img, strength):
    mask = Image.new("L", (w, h), 0)
    ImageDraw.Draw(mask).ellipse([-w * 0.15, -h * 0.25, w * 1.15, h * 1.25], fill=255)
    mask = mask.filter(ImageFilter.GaussianBlur(w // 5))
    dark = Image.new("RGB", (w, h), (0, 0, 0))
    return Image.composite(img, Image.blend(img, dark, strength), mask)


def dither(img, amount=1.2):
    noise = Image.effect_noise(img.size, 20).convert("RGB")
    return Image.blend(img, ImageChops.add(img, noise, scale=1, offset=-128), amount / 20)


L = h * 0.50
RING = [
    (8, L, h * 0.22, 0.15, 12, 0.50),
    (8, L * 0.72, h * 0.17, 0.15 + math.pi / 8, 9, 0.38),
    (5, L * 0.40, h * 0.11, 0.6, 6, 0.30),
]

# Tối: xanh đêm, cánh hoa lam, cyan và chàm phát sáng
dark = gradient((3, 8, 24), (6, 18, 50))
dark = bloom(dark, [(18, 60, 200), (28, 110, 230), (90, 70, 215), (20, 120, 200)], RING, "dark")
dark = vignette(dark, 0.45).filter(ImageFilter.GaussianBlur(2))
dark = dark.resize((W, H), Image.LANCZOS)
dither(dark).save(os.path.join(WALL, "rain-bloom-dark.png"), optimize=True)

# Sáng: nền trắng xanh, cánh hoa lam nhạt chồng lớp
light = gradient((232, 242, 255), (200, 222, 252))
light = bloom(light, [(70, 130, 235), (110, 170, 250), (150, 130, 240), (90, 200, 235)],
              [(r[0], r[1], r[2], r[3], r[4], r[5] * 1.15) for r in RING], "light")
light = vignette(light, 0.10).filter(ImageFilter.GaussianBlur(2))
light = light.resize((W, H), Image.LANCZOS)
dither(light).save(os.path.join(WALL, "rain-bloom-light.png"), optimize=True)
print("ok: rain-bloom-dark, rain-bloom-light")
