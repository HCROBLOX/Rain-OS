#!/usr/bin/env python3
"""Tạo bộ con trỏ X11 "RainFish" từ ảnh trong assets/cursors/ (không cần xcursorgen).
Chạy: python3 tools/make_cursors.py   (cần Pillow)
Kết quả: config/includes.chroot/usr/share/icons/RainFish/cursors/<tên chuẩn>
Các tên phụ (alias) được hook 9062-rainos-cursors tạo bằng symlink khi build."""
import os
import struct
from PIL import Image, ImageSequence

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
SRC = os.path.join(ROOT, "assets", "cursors")
OUT = os.path.join(ROOT, "config", "includes.chroot", "usr", "share", "icons", "RainFish", "cursors")
SIZES = (24, 32, 48, 64, 96, 128)   # 128 cho màn 4K

# tên chuẩn -> (file nguồn, kiểu đặt hotspot, lật ngang?)
# hotspot: "tip" = điểm gần góc trên trái nhất, "top" = điểm cao nhất, "center" = giữa ảnh
STATIC = {
    "left_ptr":          ("01_Normal.png", "tip", False),
    "text":              ("02_Text_Select.png", "center", False),
    "fleur":             ("03_Move.png", "center", False),
    "hand2":             ("04_Link_Select.png", "top", False),
    "alias":             ("05_Link.png", "center", False),
    "question_arrow":    ("08_Help_Select.png", "tip", False),
    "crosshair":         ("09_Precision.png", "center", False),
    "not-allowed":       ("10_Unavailable.png", "tip", False),
    "sb_h_double_arrow": ("11_Horizontal_Resize.png", "center", False),
    "sb_v_double_arrow": ("12_Vertical_Resize.png", "center", False),
    "size_fdiag":        ("13_Diagonal_Resize_1.png", "center", False),   # "\" (tây bắc - đông nam)
    "size_bdiag":        ("14_Diagonal_Resize_2.png", "center", True),    # "/" (ảnh gốc là "\" nên lật ngang)
}


# tên chuẩn -> (file nguồn, kiểu hotspot, huy hiệu): ảnh gốc kèm dấu + hoặc - ở góc dưới phải
BADGED = {
    "copy":     ("01_Normal.png", "tip", "plus"),
    "zoom-in":  ("09_Precision.png", "center", "plus"),
    "zoom-out": ("09_Precision.png", "center", "minus"),
}


def alpha_pts(img):
    a = img.getchannel("A").point(lambda v: 255 if v > 128 else 0)
    return a


def hotspot(img, kind):
    w, h = img.size
    if kind == "center":
        return w // 2, h // 2
    a = alpha_pts(img).load()
    best = None
    for y in range(h):
        for x in range(w):
            if a[x, y]:
                key = (x + y) if kind == "tip" else (y * 4 + abs(x - w // 2) * 0)
                if best is None or key < best[0]:
                    best = (key, x, y)
    return best[1], best[2]


def fit(img, box):
    w, h = img.size
    s = min(box / w, box / h)
    return img.resize((max(1, round(w * s)), max(1, round(h * s))), Image.LANCZOS)


def place(img, kind, n, hs):
    """Đặt ảnh vào khung n x n. Con trỏ có đầu nhọn nằm góc trên trái; còn lại ở giữa."""
    ox, oy = hs
    w, h = img.size
    big = fit(img, n)
    sx, sy = big.size[0] / w, big.size[1] / h
    canvas = Image.new("RGBA", (n, n), (0, 0, 0, 0))
    if kind == "center":
        px, py = (n - big.size[0]) // 2, (n - big.size[1]) // 2
    else:
        px, py = 0, 0
    canvas.paste(big, (px, py), big)
    hx = min(n - 1, max(0, round(ox * sx) + px))
    hy = min(n - 1, max(0, round(oy * sy) + py))
    return canvas, hx, hy


def pack(frames_by_size):
    """frames_by_size: list of (nominal, image RGBA, xhot, yhot, delay_ms)."""
    chunks = []
    for nominal, img, xh, yh, delay in frames_by_size:
        w, h = img.size
        px = bytearray()
        # Xcursor dùng ARGB đã nhân alpha, little-endian. tobytes() thay cho getdata() (Pillow sắp gỡ getdata)
        for r, g, b, a in struct.iter_unpack("BBBB", img.convert("RGBA").tobytes()):
            r, g, b = r * a // 255, g * a // 255, b * a // 255
            px += struct.pack("<I", (a << 24) | (r << 16) | (g << 8) | b)
        head = struct.pack("<IIIIIIIII", 36, 0xFFFD0002, nominal, 1, w, h, xh, yh, delay)
        chunks.append((nominal, head + bytes(px)))
    ntoc = len(chunks)
    pos = 16 + ntoc * 12
    out = bytearray(struct.pack("<4sIII", b"Xcur", 16, 0x10000, ntoc))
    offs = []
    for _, data in chunks:
        offs.append(pos)
        pos += len(data)
    for (nominal, _), off in zip(chunks, offs):
        out += struct.pack("<III", 0xFFFD0002, nominal, off)
    for _, data in chunks:
        out += data
    return bytes(out)


def add_badge(canvas, n, badge):
    """Vẽ dấu + hoặc - (nền trắng, viền xanh đậm) ở góc dưới phải khung n x n."""
    from PIL import ImageDraw
    r = max(5, round(n * 0.17))
    cx, cy = n - r - 1, n - r - 1
    k = 4  # vẽ phóng to rồi thu nhỏ cho mịn
    layer = Image.new("RGBA", (n * k, n * k), (0, 0, 0, 0))
    d = ImageDraw.Draw(layer)
    d.ellipse((cx * k - r * k, cy * k - r * k, cx * k + r * k, cy * k + r * k),
              fill=(255, 255, 255, 255), outline=(20, 70, 140, 255), width=max(2, round(r * k * 0.18)))
    arm = round(r * k * 0.55)
    w = max(2, round(r * k * 0.28))
    d.line((cx * k - arm, cy * k, cx * k + arm, cy * k), fill=(20, 70, 140, 255), width=w)
    if badge == "plus":
        d.line((cx * k, cy * k - arm, cx * k, cy * k + arm), fill=(20, 70, 140, 255), width=w)
    layer = layer.resize((n, n), Image.LANCZOS)
    canvas.alpha_composite(layer)
    return canvas


def build_badged(name, fn, kind, badge):
    with Image.open(os.path.join(SRC, fn)) as im:
        img = im.convert("RGBA")
    hs = hotspot(img, kind)
    mode = "center" if kind == "center" else "tip"
    frames = []
    for n in SIZES:
        c, hx, hy = place(img, mode, n, hs)
        frames.append((n, add_badge(c, n, badge), hx, hy, 0))
    return pack(frames)


def build_static(name, fn, kind, flip):
    with Image.open(os.path.join(SRC, fn)) as im:
        img = im.convert("RGBA")
    if flip:
        img = img.transpose(Image.FLIP_LEFT_RIGHT)
    hs = hotspot(img, kind)
    mode = "center" if kind == "center" else "tip"
    frames = []
    for n in SIZES:
        c, hx, hy = place(img, mode, n, hs)
        frames.append((n, c, hx, hy, 0))
    return pack(frames)


def gif_frames(fn):
    out = []
    with Image.open(os.path.join(SRC, fn)) as g:
        for fr in ImageSequence.Iterator(g):
            out.append((fr.convert("RGBA"), fr.info.get("duration", g.info.get("duration", 150))))
    return out


def union_bbox(frames):
    box = None
    for im, _ in frames:
        b = im.getchannel("A").point(lambda v: 255 if v > 16 else 0).getbbox()
        if b:
            box = b if box is None else (min(box[0], b[0]), min(box[1], b[1]), max(box[2], b[2]), max(box[3], b[3]))
    return box


def build_wait():
    """Đồng hồ cát (6_busy.gif): hoạt ảnh, hotspot ở giữa."""
    frames = gif_frames("6_busy.gif")
    box = union_bbox(frames)
    seq = []
    for n in SIZES:
        for im, d in frames:
            c, hx, hy = place(im.crop(box), "center", n, ((box[2] - box[0]) // 2, (box[3] - box[1]) // 2))
            seq.append((n, c, hx, hy, d))
    return pack(seq)


def build_progress():
    """Con trỏ + bong bóng cá (7_woking.gif): mũi tên ở góc trên trái, bong bóng quay ở góc dưới phải."""
    with Image.open(os.path.join(SRC, "01_Normal.png")) as im:
        arrow = im.convert("RGBA")
    ahs = hotspot(arrow, "tip")
    frames = gif_frames("7_woking.gif")
    box = union_bbox(frames)
    seq = []
    for n in SIZES:
        a_box = round(n * 0.78)
        a_img = fit(arrow, a_box)
        sx = a_img.size[0] / arrow.size[0]
        sy = a_img.size[1] / arrow.size[1]
        hx, hy = round(ahs[0] * sx), round(ahs[1] * sy)
        b_box = round(n * 0.58)
        for im, d in frames:
            canvas = Image.new("RGBA", (n, n), (0, 0, 0, 0))
            canvas.paste(a_img, (0, 0), a_img)
            bub = fit(im.crop(box), b_box)
            canvas.paste(bub, (n - bub.size[0], n - bub.size[1]), bub)
            seq.append((n, canvas, hx, hy, d))
    return pack(seq)


def main():
    os.makedirs(OUT, exist_ok=True)
    for name, (fn, kind, flip) in STATIC.items():
        with open(os.path.join(OUT, name), "wb") as f:
            f.write(build_static(name, fn, kind, flip))
    for name, (fn, kind, badge) in BADGED.items():
        with open(os.path.join(OUT, name), "wb") as f:
            f.write(build_badged(name, fn, kind, badge))
    with open(os.path.join(OUT, "wait"), "wb") as f:
        f.write(build_wait())
    with open(os.path.join(OUT, "progress"), "wb") as f:
        f.write(build_progress())
    print("OK:", len(STATIC) + len(BADGED) + 2, "con trỏ ->", os.path.relpath(OUT, ROOT))


if __name__ == "__main__":
    main()
