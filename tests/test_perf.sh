#!/bin/bash
# rainos-perf phải nhớ cài đặt cũ, trả lại đúng, và giữ mức Nhẹ sau khi đổi giao diện
cd "$(dirname "$0")/.." || exit 1
PERF=config/includes.chroot/usr/local/bin/rainos-perf
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
mkdir -p "$T/bin" "$T/db"
cat > "$T/bin/kreadconfig6" <<'E'
#!/bin/sh
cat "$DB/$6" 2>/dev/null
E
cat > "$T/bin/kwriteconfig6" <<'E'
#!/bin/sh
if [ "$7" = --delete ]; then rm -f "$DB/$6"; else echo "$7" > "$DB/$6"; fi
E
for c in gdbus notify-send; do printf '#!/bin/sh\n' > "$T/bin/$c"; done
chmod +x "$T"/bin/*
export HOME="$T" DB="$T/db" PATH="$T/bin:$PATH"
bad=0
check() { got=$(cat "$DB/$1" 2>/dev/null); [ "$got" = "$2" ] || { echo "LOI: $3: $1='$got', can '$2'"; bad=1; }; }
echo 0.5 > "$DB/AnimationDurationFactor"
python3 $PERF nhe; check AnimationDurationFactor 0 "muc nhe"
python3 $PERF vua; check blurEnabled false "muc vua"
python3 $PERF nhe; echo 0.75 > "$DB/AnimationDurationFactor"; echo true > "$DB/blurEnabled"
python3 $PERF reapply; check AnimationDurationFactor 0 "sau khi doi giao dien"
python3 $PERF dep; check AnimationDurationFactor 0.5 "tra lai"; check blurEnabled "" "tra lai"
[ $bad = 0 ] && echo "OK: rainos-perf"
exit $bad
