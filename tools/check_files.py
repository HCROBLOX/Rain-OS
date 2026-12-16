#!/usr/bin/env python3
"""Kiem tra cau truc du an: file .desktop, JSON, script rainos-*, danh sach kiem tra trong build.sh.
Chay: python3 tools/check_files.py   (thoat 1 neu co loi)"""
import json, os, re, sys

ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..")
INC = os.path.join(ROOT, "config", "includes.chroot")
BIN = os.path.join(INC, "usr", "local", "bin")
errors = []


def err(msg):
    errors.append(msg)
    print("LOI:", msg)


def rel(p):
    return os.path.relpath(p, ROOT)


bins = set(os.listdir(BIN))

# 1) Script trong usr/local/bin: co shebang va co quyen thuc thi
for name in sorted(bins):
    p = os.path.join(BIN, name)
    with open(p, "rb") as f:
        first = f.readline()
    if not first.startswith(b"#!"):
        err(f"{rel(p)} thieu dong shebang")
    if not os.access(p, os.X_OK):
        err(f"{rel(p)} khong co quyen thuc thi")

# 2) File .desktop: du khoa bat buoc, lenh rainos-* phai ton tai
for dp, _, files in os.walk(INC):
    for fn in files:
        p = os.path.join(dp, fn)
        if fn.endswith(".desktop"):
            text = open(p, encoding="utf-8").read()
            if "[SddmGreeterTheme]" in text:
                continue  # metadata cua theme SDDM, khong phai file ung dung
            if "[Desktop Entry]" not in text:
                err(f"{rel(p)} thieu [Desktop Entry]")
                continue
            kv = dict(l.split("=", 1) for l in text.splitlines() if "=" in l and not l.startswith("#"))
            for key in ("Type", "Name"):
                if key not in kv:
                    err(f"{rel(p)} thieu khoa {key}")
            if kv.get("Type") == "Application":
                ex = kv.get("Exec", "").strip()
                if not ex:
                    err(f"{rel(p)} thieu khoa Exec")
                else:
                    cmd = os.path.basename(ex.split()[0])
                    if cmd.startswith("rainos-") and cmd not in bins:
                        err(f"{rel(p)} goi {cmd} nhung khong co trong usr/local/bin")
        elif fn.endswith(".json"):
            try:
                json.load(open(p, encoding="utf-8"))
            except Exception as e:
                err(f"{rel(p)} JSON hong: {e}")

# 3) Duong dan /usr/local/bin/rainos-* duoc nhac trong file cau hinh phai ton tai
pat = re.compile(r"/usr/local/bin/(rainos-[a-z0-9-]+)")
for base in (INC, os.path.join(ROOT, "config", "hooks"), os.path.join(ROOT, "build.sh")):
    walk = [(base, [], [""])] if os.path.isfile(base) else os.walk(base)
    for dp, _, files in walk:
        for fn in files:
            p = os.path.join(dp, fn) if fn else dp
            try:
                text = open(p, encoding="utf-8").read()
            except (UnicodeDecodeError, IsADirectoryError):
                continue
            for m in pat.finditer(text):
                if m.group(1) not in bins:
                    err(f"{rel(p)} nhac {m.group(0)} nhung file khong ton tai")

# 4) build.sh: cac cong cu rainos-* trong danh sach kiem tra phai co that
text = open(os.path.join(ROOT, "build.sh"), encoding="utf-8").read()
for m in re.finditer(r"usr/local/bin/(rainos-[a-z0-9-]+)", text):
    if m.group(1) not in bins:
        err(f"build.sh kiem tra {m.group(1)} nhung file khong ton tai")

if errors:
    print(f"\n{len(errors)} loi")
    sys.exit(1)
print("OK: cau truc file")
