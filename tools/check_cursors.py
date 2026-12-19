#!/usr/bin/env python3
"""Kiểm tra bộ con trỏ RainFish: đủ con trỏ gốc, file Xcursor hợp lệ, có đủ cỡ, mọi tên phụ trong hook trỏ về con trỏ có thật.
Nếu máy có bộ Breeze (breeze_cursors) thì đối chiếu thêm các tên dạng mã hash: tên không có trong Breeze bị coi là lỗi,
vì rất dễ chép nhầm một ký tự."""
import os
import re
import struct
import sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
CUR = os.path.join(ROOT, "config/includes.chroot/usr/share/icons/RainFish/cursors")
HOOK = os.path.join(ROOT, "config/hooks/normal/9062-rainos-cursors.hook.chroot")
REQUIRED = ["left_ptr", "text", "fleur", "hand2", "alias", "copy", "question_arrow", "crosshair", "not-allowed",
            "sb_h_double_arrow", "sb_v_double_arrow", "size_fdiag", "size_bdiag", "wait", "progress",
            "zoom-in", "zoom-out"]
SIZES = {24, 32, 48, 64, 96, 128}
errors = []

for n in REQUIRED:
    p = os.path.join(CUR, n)
    if not os.path.isfile(p):
        errors.append(f"thiếu con trỏ: {n}")
        continue
    b = open(p, "rb").read()
    if b[:4] != b"Xcur":
        errors.append(f"{n}: không phải file Xcursor")
        continue
    ntoc = struct.unpack("<I", b[12:16])[0]
    sizes = {struct.unpack("<III", b[16 + i * 12:28 + i * 12])[1] for i in range(ntoc)}
    if not SIZES <= sizes:
        errors.append(f"{n}: thiếu cỡ {sorted(SIZES - sizes)}")

hook = open(HOOK, encoding="utf-8").read()
real = set(os.listdir(CUR)) if os.path.isdir(CUR) else set()
for m in re.finditer(r"^link\s+(\S+)", hook, re.M):
    if m.group(1) not in real:
        errors.append(f"hook: link tới con trỏ không có: {m.group(1)}")

breeze = "/usr/share/icons/breeze_cursors/cursors"
if os.path.isdir(breeze):
    for h in sorted(set(re.findall(r"\b[0-9a-f]{32}\b", hook))):
        if not os.path.lexists(os.path.join(breeze, h)):
            errors.append(f"tên hash không có trong Breeze (chép nhầm?): {h}")
else:
    print("Bỏ qua đối chiếu hash: máy không có breeze_cursors")

if errors:
    print("\n".join("LOI: " + e for e in errors))
    sys.exit(1)
print("OK: con trỏ")
