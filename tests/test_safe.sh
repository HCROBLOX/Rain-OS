#!/bin/bash
# rainos-safe: đổi đúng bố cục, đúng khóa bo góc, báo lỗi khi không có Plasma
cd "$(dirname "$0")/.." || exit 1
S=config/includes.chroot/usr/local/bin/rainos-safe
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
printf '#!/bin/sh\necho "$@" >> "%s/log"\n' "$T" > "$T/kwriteconfig6"
printf '#!/bin/sh\necho "$@" >> "%s/log"\nexit ${FAIL:-0}\n' "$T" > "$T/gdbus"
chmod +x "$T"/*
export PATH="$T:$PATH" RAINOS_LAYOUTS="$PWD/config/includes.chroot/usr/share/rainos/layouts"
bad() { echo "LOI: $1"; exit 1; }
bash $S on  && grep -q 'thanh tác vụ an toàn' "$T/log" && grep -q 'shapecornersEnabled false' "$T/log" || bad "on"
: > "$T/log"; bash $S off && grep -q 'org.rainos.start' "$T/log" && grep -q 'shapecornersEnabled true' "$T/log" || bad "off"
: > "$T/log"; FAIL=1 bash $S on 2>/dev/null && bad "phai bao loi khi khong co Plasma"
grep -q shapecorners "$T/log" && bad "khong doi bo cuc thi khong dong vao bo goc"
bash $S sai 2>/dev/null; [ $? = 2 ] || bad "tham so sai"
echo "OK: rainos-safe"
