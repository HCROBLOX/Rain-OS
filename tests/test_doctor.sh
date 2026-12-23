#!/bin/bash
# doctor phải bắt được lỗi QML; watchdog chỉ lùi khi chắc chắn hỏng
cd "$(dirname "$0")/.." || exit 1
B=$PWD/config/includes.chroot/usr/local/bin
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mk() { printf '#!/bin/sh\n%s\n' "$2" > "$T/$1"; chmod +x "$T/$1"; }
mk plasmawindowed '[ "$1" = "$BROKEN" ] && echo "file:///x/$1/contents/ui/main.qml:3 TypeError"; exit 0'
mk kreadconfig6 'echo true'
mk gdbus 'case "$*" in *Compositing*) echo "(<true>,)";; *) echo "($LOADED,)";; esac'
mk rainos-safe "echo \"\$@\" >> $T/safe"
mk systemctl 'echo ${NR:-0}'
for c in nmcli wpctl lspci journalctl notify-send rainos-perf; do mk $c :; done
export PATH="$T:$PATH" RAINOS_PLASMOIDS="$PWD/config/includes.chroot/usr/share/plasma/plasmoids" RAINOS_DOCTOR_OUT="$T/r" RAINOS_WAIT=0
bad() { echo "LOI: $1"; exit 1; }
LOADED=true bash $B/rainos-doctor --ci | grep -q 'RAINOS_DOCTOR fail=0' || bad "may tot phai 0 loi"
BROKEN=org.rainos.start LOADED=true bash $B/rainos-doctor --ci | grep -q 'fail=1 items=start' || bad "khong bat loi QML"
LOADED=true bash $B/rainos-watchdog; [ -e "$T/safe" ] && bad "watchdog lui khi may tot"
LOADED=false bash $B/rainos-watchdog; grep -qx 'goc off' "$T/safe" || bad "khong tat bo goc"
NR=5 LOADED=true bash $B/rainos-watchdog; grep -qx 'on' "$T/safe" || bad "khong chuyen an toan"
echo "OK: doctor va watchdog"
