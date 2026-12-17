"""Sinh tài nguyên giao diện của Rain OS 6.1: ảnh nền Aurora và Dusk, thanh chọn bo tròn của GRUB.
Chạy: python3 tools/make_ui_assets.py <thư mục gốc>  (build.sh gọi sau make_assets.py)"""
import os
import random
import sys

from PIL import Image, ImageChops, ImageDraw, ImageFilter

ROOT = sys.argv[1] if len(sys.argv) > 1 else "."
WALL = os.path.join(ROOT, "config/includes.chroot/usr/share/backgrounds/rainos")
GRUB = os.path.join(ROOT, "config/includes.chroot/usr/share/grub/themes/rainos")
os.makedirs(WALL, exist_ok=True)
os.makedirs(GRUB, exist_ok=True)


def gradient(size, top, bottom):
    w, h = size
    col = Image.new("RGB", (1, h))
    px = col.load()
    for y in range(h):
        t = y / max(1, h - 1)
        px[0, y] = tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
    return col.resize((w, h))


def glow(base, blobs, blur):
    """Vẽ các đốm sáng mờ (x, y, rx, ry, màu, độ đậm) rồi cộng vào ảnh nền."""
    w, h = base.size
    layer = Image.new("RGB", (w, h), (0, 0, 0))
    d = ImageDraw.Draw(layer)
    for x, y, rx, ry, color, power in blobs:
        c = tuple(int(v * power) for v in color)
        d.ellipse([x - rx, y - ry, x + rx, y + ry], fill=c)
    layer = layer.filter(ImageFilter.GaussianBlur(blur))
    return ImageChops.add(base, layer)


def rain(img, count, seed, color=(150, 205, 255)):
    w, h = img.size
    rnd = random.Random(seed)
    layer = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    for _ in range(count):
        x = rnd.randint(-100, w)
        y = rnd.randint(-100, h)
        ln = rnd.randint(50, 150)
        a = rnd.randint(25, 95)
        d.line([(x, y), (x - ln * 0.18, y + ln)], fill=color + (a,), width=rnd.choice([1, 2, 2]))
    layer = layer.filter(ImageFilter.GaussianBlur(0.8))
    base = img.convert("RGBA")
    base.alpha_composite(layer)
    return base.convert("RGB")


def dither(img, amount=1.6):
    """Thêm nhiễu rất nhẹ để gradient không bị vằn bậc."""
    noise = Image.effect_noise(img.size, 20).convert("RGB")
    return Image.blend(img, ImageChops.add(img, noise, scale=1, offset=-128), amount / 20)


W, H = 2560, 1440
S = 2  # dựng ở nửa độ phân giải cho nhanh, phóng lên sau

# Aurora: xanh đêm, vệt sáng lục lam và chàm
a = gradient((W // S, H // S), (3, 8, 20), (6, 22, 48))
a = glow(a, [
    (260, 150, 330, 120, (20, 200, 190), 0.55),
    (700, 120, 380, 100, (40, 120, 255), 0.60),
    (1050, 210, 300, 120, (110, 80, 255), 0.50),
    (640, 700, 700, 200, (10, 60, 140), 0.45),
], 70)
a = a.resize((W, H), Image.LANCZOS)
a = rain(a, 700, 11)
dither(a).save(os.path.join(WALL, "rain-aurora.png"), optimize=True)

# Dusk: hoàng hôn mưa, tím chuyển lam
b = gradient((W // S, H // S), (14, 10, 38), (10, 40, 78))
b = glow(b, [
    (320, 560, 520, 170, (255, 110, 140), 0.45),
    (930, 540, 480, 150, (40, 150, 210), 0.34),
    (640, 120, 640, 140, (90, 60, 200), 0.50),
], 80)
b = b.resize((W, H), Image.LANCZOS)
b = rain(b, 900, 12, color=(200, 190, 255))
dither(b).save(os.path.join(WALL, "rain-dusk.png"), optimize=True)


# Thanh chọn bo tròn của menu GRUB (3 mảnh: trái, giữa, phải), cao 36 px
def select_pieces(h=36, cap=18, fill=(30, 144, 255, 95), line=(77, 184, 255, 230)):
    k = 4  # siêu lấy mẫu để mép mịn
    big = Image.new("RGBA", (cap * k * 2, h * k), (0, 0, 0, 0))
    d = ImageDraw.Draw(big)
    d.rounded_rectangle([0, 0, cap * k * 2 - 1, h * k - 1], radius=h * k // 2,
                        fill=fill, outline=line, width=2 * k)
    small = big.resize((cap * 2, h), Image.LANCZOS)
    west = small.crop((0, 0, cap, h))
    east = small.crop((cap, 0, cap * 2, h))
    center = Image.new("RGBA", (8, h), (0, 0, 0, 0))
    cd = ImageDraw.Draw(center)
    cd.rectangle([0, 0, 7, h - 1], fill=fill)
    cd.line([(0, 0), (7, 0)], fill=line, width=2)
    cd.line([(0, h - 1), (7, h - 1)], fill=line, width=2)
    return west, center, east


west, center, east = select_pieces()
west.save(os.path.join(GRUB, "select_w.png"))
center.save(os.path.join(GRUB, "select_c.png"))
east.save(os.path.join(GRUB, "select_e.png"))
print("ok: rain-aurora, rain-dusk, select_*")
