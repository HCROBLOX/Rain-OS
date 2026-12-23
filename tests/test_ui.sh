#!/bin/bash
# Giao diện chung: chọn đúng sáng/tối, hai bảng màu cùng khóa, cửa sổ không vượt màn hình
cd "$(dirname "$0")/.." || exit 1
S="$PWD/config/includes.chroot/usr/share/rainos"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/.config"
HOME="$T" PYTHONDONTWRITEBYTECODE=1 python3 - "$S" <<'E'
import os, re, sys
sys.path.insert(0, sys.argv[1])
import rainos_ui as u
def keys(n):
    return set(re.findall(r"@define-color (\w+)", open(os.path.join(u.SHARE, n)).read()))
assert keys("ui-dark.css") == keys("ui-light.css")
assert set(re.findall(r"@(\w+)", open(os.path.join(u.SHARE, "ui.css")).read())) <= keys("ui-dark.css")
assert u.mode() == "dark"
for scheme, want in (("FluentLight", "light"), ("WhiteSur", "light"), ("FluentDark", "dark")):
    with open(os.path.join(u.CONF, "kdeglobals"), "w") as f:
        f.write("[General]\nColorScheme=%s\n" % scheme)
    assert u.mode() == want, scheme
assert u.clamp(1100, 700, 910, 512) == (862, 464)
print("OK: rainos_ui")
E
