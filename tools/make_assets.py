import base64
import io
import os
import random
import sys

from PIL import Image, ImageDraw, ImageFilter

ROOT = sys.argv[1] if len(sys.argv) > 1 else "."
SRC = os.path.join(ROOT, "config/includes.chroot/usr/share/backgrounds/rainos.png")

share = os.path.join(ROOT, "config/includes.chroot/usr/share/rainos")
plym = os.path.join(ROOT, "config/includes.chroot/usr/share/plymouth/themes/rainos")
brand = os.path.join(ROOT, "branding")
for d in (share, plym, brand):
    os.makedirs(d, exist_ok=True)

wall = Image.open(SRC).convert("RGB")
W, H = wall.size


def with_alpha(img):
    img = img.convert("RGB")
    r, g, b = img.split()
    mx = Image.merge("RGB", (r, g, b)).convert("L")
    px = list(zip(*[iter(list(img.getdata()))] * 1))
    out = Image.new("RGBA", img.size)
    data = []
    for (rr, gg, bb), in px:
        m = max(rr, gg, bb)
        a = max(0, min(255, (m - 95) * 5))
        data.append((rr, gg, bb, a))
    out.putdata(data)
    return out


def contain_square(img, size):
    w, h = img.size
    s = max(w, h)
    canvas = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    canvas.paste(img, ((s - w) // 2, (s - h) // 2))
    return canvas.resize((size, size), Image.LANCZOS)


# Wide logo: mark + wordmark
wide = with_alpha(wall.crop((430, 205, 1245, 670)))
wide.save(os.path.join(share, "logo.png"))

# Square icon: R mark with ring
mark = with_alpha(wall.crop((520, 212, 1110, 535)))
_px = mark.load()
for _x in range(1040 - 520, 1110 - 520):
    for _y in range(335 - 212, 455 - 212):
        _px[_x, _y] = (0, 0, 0, 0)
icon = contain_square(mark, 256)
icon.save(os.path.join(share, "icon.png"))
contain_square(mark, 128).save(os.path.join(share, "icon-128.png"))

# Calamares slide and welcome image
Image.open(os.path.join(ROOT, "config/includes.chroot/usr/share/backgrounds/rainos/rain-ripple-dark.png")).convert("RGB").resize((1280, 720), Image.LANCZOS).save(os.path.join(share, "slide.png"))

# Boot splash 640x480 (cover crop of the centre)
target_ratio = 640 / 480
cw = int(H * target_ratio)
left = (W - cw) // 2
splash = wall.crop((left, 0, left + cw, H)).resize((640, 480), Image.LANCZOS)
splash.save(os.path.join(brand, "splash.png"))

buf = io.BytesIO()
splash.save(buf, format="PNG", optimize=True)
b64 = base64.b64encode(buf.getvalue()).decode()
svg = (
    '<?xml version="1.0" encoding="UTF-8"?>\n'
    '<svg xmlns="http://www.w3.org/2000/svg" '
    'xmlns:xlink="http://www.w3.org/1999/xlink" width="640" height="480" viewBox="0 0 640 480">\n'
    '<image x="0" y="0" width="640" height="480" '
    'xlink:href="data:image/png;base64,' + b64 + '"/>\n</svg>\n'
)
with open(os.path.join(brand, "splash.svg"), "w") as f:
    f.write(svg)

for p in (
    "logo.png",
    "icon.png",
    "icon-128.png",
    "slide.png",
):
    fp = os.path.join(share, p)
    print(p, Image.open(fp).size, os.path.getsize(fp))
print("splash", splash.size)

site = os.path.join(ROOT, "site")
os.makedirs(site, exist_ok=True)
wide.save(os.path.join(site, "logo.png"))
contain_square(mark, 128).save(os.path.join(site, "favicon.png"))



out_dir = os.path.join(ROOT, "config/includes.chroot/usr/share/backgrounds/rainos")
os.makedirs(out_dir, exist_ok=True)
logo = wide.convert("RGBA")
RW, RH = 1920, 1080


def gradient(top, bottom):
    img = Image.new("RGB", (RW, RH))
    d = ImageDraw.Draw(img)
    for y in range(RH):
        t = y / (RH - 1)
        c = tuple(int(top[i] + (bottom[i] - top[i]) * t) for i in range(3))
        d.line([(0, y), (RW, y)], fill=c)
    return img


def rain(img, count, seed, length=(40, 110), alpha=(40, 120), color=(120, 190, 255)):
    rnd = random.Random(seed)
    layer = Image.new("RGBA", (RW, RH), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    for _ in range(count):
        x = rnd.randint(-100, RW)
        y = rnd.randint(-100, RH)
        ln = rnd.randint(*length)
        a = rnd.randint(*alpha)
        d.line([(x, y), (x - ln * 0.18, y + ln)], fill=color + (a,), width=rnd.choice([1, 1, 2]))
    layer = layer.filter(ImageFilter.GaussianBlur(0.6))
    base = img.convert("RGBA")
    base.alpha_composite(layer)
    return base


def put_logo(img, scale, ypos):
    w = int(logo.width * scale)
    h = int(logo.height * scale)
    lg = logo.resize((w, h), Image.LANCZOS)
    img.alpha_composite(lg, ((RW - w) // 2, ypos))
    return img


# 1. Rain night: mưa đêm có logo
a = gradient((3, 8, 20), (8, 32, 70))
a = rain(a, 900, 1)
a = put_logo(a, 0.55, 330)
a.convert("RGB").save(os.path.join(out_dir, "rain-night.png"), optimize=True)

# 2. Rain storm: mưa dày, không logo
b = gradient((2, 5, 14), (10, 40, 90))
b = rain(b, 1800, 2, length=(50, 140), alpha=(30, 140))
b.convert("RGB").save(os.path.join(out_dir, "rain-storm.png"), optimize=True)

# 3. Rain mist: mưa nhẹ, sáng hơn
c = gradient((10, 30, 60), (40, 100, 170))
c = rain(c, 500, 3, length=(30, 80), alpha=(30, 90), color=(190, 225, 255))
c = put_logo(c, 0.35, 760)
c.convert("RGB").save(os.path.join(out_dir, "rain-mist.png"), optimize=True)

# 4. Rain minimal: nền tối phẳng, logo nhỏ ở góc
d = gradient((3, 6, 12), (3, 6, 12))
d = rain(d, 250, 4, alpha=(25, 70))
d = put_logo(d, 0.22, RH - 180)
d.convert("RGB").save(os.path.join(out_dir, "rain-minimal.png"), optimize=True)

for f in sorted(os.listdir(out_dir)):
    print(f, os.path.getsize(os.path.join(out_dir, f)))


# Âm thanh đăng nhập: ba giọt mưa rơi
import math
import struct
import wave

sound_dir = os.path.join(ROOT, "config/includes.chroot/usr/share/sounds/rainos")
os.makedirs(sound_dir, exist_ok=True)
RATE = 44100
total = int(RATE * 1.8)
samples = [0.0] * total


def add_drop(start, freq, gain):
    """Tiếng "tõm": cao độ vút lên rất nhanh rồi tắt."""
    first = int(start * RATE)
    phase = 0.0
    for i in range(int(RATE * 0.35)):
        idx = first + i
        if idx >= total:
            break
        tt = i / RATE
        phase += 2 * math.pi * freq * (1 + 0.9 * min(1.0, tt / 0.06)) / RATE
        env = math.exp(-tt * 16.0) * min(1.0, tt * 500.0)
        samples[idx] += gain * env * math.sin(phase)


add_drop(0.00, 520.0, 0.30)
add_drop(0.24, 700.0, 0.26)
add_drop(0.52, 930.0, 0.22)

# vang nhe
echo = samples[:]
delay = int(RATE * 0.17)
for i in range(delay, total):
    echo[i] += samples[i - delay] * 0.28

peak = max(1e-9, max(abs(x) for x in echo))
with wave.open(os.path.join(sound_dir, "login.wav"), "wb") as w:
    w.setnchannels(1)
    w.setsampwidth(2)
    w.setframerate(RATE)
    w.writeframes(b"".join(struct.pack("<h", int(x / peak * 0.8 * 32767)) for x in echo))
print("login.wav", os.path.getsize(os.path.join(sound_dir, "login.wav")))

# Tiếng thông báo: một giọt, và khai báo bộ âm thanh "rainos"
stereo = os.path.join(sound_dir, "stereo")
os.makedirs(stereo, exist_ok=True)
with wave.open(os.path.join(sound_dir, "login.wav"), "rb") as r:
    params, login = r.getparams(), r.readframes(r.getnframes())
for name, data in (("desktop-login", login), ("message-new-instant", login[: int(RATE * 0.23) * 2]),
                   ("dialog-information", login[: int(RATE * 0.23) * 2])):
    with wave.open(os.path.join(stereo, name + ".wav"), "wb") as w:
        w.setparams(params)
        w.writeframes(data)
with open(os.path.join(sound_dir, "index.theme"), "w") as f:
    f.write("[Sound Theme]\nName=Rain OS\nInherits=modern-minimal-ui,freedesktop\nDirectories=stereo\n\n[stereo]\nOutputProfile=stereo\n")
