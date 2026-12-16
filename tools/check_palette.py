#!/usr/bin/env python3
"""Liet ke cac ma mau #rrggbb dang dung ma chua co trong bang mau
(config/includes.chroot/usr/share/rainos/palette.conf).
Mac dinh chi bao cao (thoat 0). Them --strict de thoat 1 neu con mau ngoai bang."""
import os, re, sys
from collections import Counter

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
palette = set()
with open(os.path.join(ROOT, "config/includes.chroot/usr/share/rainos/palette.conf"), encoding="utf-8") as f:
    for line in f:
        m = re.search(r"=\s*(#[0-9a-fA-F]{6})\b", line)
        if m:
            palette.add(m.group(1).lower())

used = {}
hexre = re.compile(r"#[0-9a-fA-F]{6}\b")
for base in ("config", "tools", "site"):
    for dp, _, files in os.walk(os.path.join(ROOT, base)):
        for fn in files:
            if fn == "palette.conf" or fn.endswith((".png", ".jpg", ".svg", ".ttf", ".wav")):
                continue
            p = os.path.join(dp, fn)
            try:
                text = open(p, encoding="utf-8").read()
            except (UnicodeDecodeError, OSError):
                continue
            for c in hexre.findall(text):
                used.setdefault(c.lower(), Counter())[os.path.relpath(p, ROOT)] += 1

outside = {c: files for c, files in used.items() if c not in palette}
print(f"Bang mau: {len(palette)} mau. Dang dung: {len(used)} mau, ngoai bang: {len(outside)}")
for c, files in sorted(outside.items(), key=lambda kv: -sum(kv[1].values())):
    where = ", ".join(sorted(files)[:2]) + (" ..." if len(files) > 2 else "")
    print(f"  {c}  x{sum(files.values())}  {where}")
sys.exit(1 if outside and "--strict" in sys.argv else 0)
