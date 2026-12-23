#!/bin/bash
# rainos-apps: ứng dụng mở ra không được giữ ống ra (nếu giữ, lệnh gọi treo đến khi app tắt)
cd "$(dirname "$0")/.." || exit 1
python3 -c 'import gi' 2>/dev/null || { echo "BO QUA: khong co python3-gi"; exit 0; }
A=config/includes.chroot/usr/local/bin/rainos-apps
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/applications"
printf '[Desktop Entry]\nType=Application\nName=Ngu\nExec=sleep 8\n' > "$T/applications/ngu.desktop"
export XDG_DATA_HOME="$T"
start=$(date +%s)
out=$(python3 $A launch ngu.desktop 2>&1) || { echo "LOI: khong mo duoc app: $out"; exit 1; }
[ $(( $(date +%s) - start )) -lt 5 ] || { echo "LOI: launch cho app tat moi tra ve"; exit 1; }
if python3 $A launch khong-co.desktop >/dev/null 2>&1; then echo "LOI: app khong ton tai phai bao loi"; exit 1; fi
python3 $A list | python3 -c 'import json,sys; assert any(a["id"]=="ngu.desktop" for a in json.load(sys.stdin))' || exit 1
echo "OK: rainos-apps"
