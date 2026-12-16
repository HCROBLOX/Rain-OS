#!/bin/bash
# Kiểm tra mọi nơi đều dùng cùng một phiên bản (file VERSION), khớp CHANGELOG,
# và không còn số phiên bản cũ nào. Chạy: bash tools/check_version.sh
cd "$(dirname "$0")/.." || exit 1
TOP="$(grep -m1 '^## [0-9]' CHANGELOG.md | awk '{print $2}')"
VER="$(tr -d '[:space:]' < VERSION)"
echo "Phien ban trong VERSION: $VER"
echo "Phien ban moi nhat trong CHANGELOG: $TOP"
bad=0
if [ "$VER" != "$TOP" ]; then echo "LOI: VERSION ($VER) khac CHANGELOG ($TOP)"; bad=1; fi
dups="$(grep '^## [0-9]' CHANGELOG.md | sort | uniq -d)"
[ -n "$dups" ] && { echo "LOI: phien ban bi trung trong CHANGELOG: $dups"; exit 1; }
# Mọi phiên bản cũ đã ghi trong CHANGELOG (trừ bản mới nhất)
OLD="$(mktemp)"
grep -oE '^## [0-9]+\.[0-9]+\.[0-9]+' CHANGELOG.md | awk '{print $2}' | grep -vx "$TOP" > "$OLD"
while read -r f; do
  case "$f" in ''|'#'*) continue ;; esac
  if [ ! -f "$f" ]; then echo "LOI: thieu file $f"; bad=1; continue; fi
  if ! grep -q "$TOP" "$f"; then echo "LOI: $f khong co $TOP"; bad=1; fi
  if grep -oE '[0-9]+\.[0-9]+\.[0-9]+' "$f" | grep -vx "$TOP" | grep -qxFf "$OLD"; then echo "LOI: $f con phien ban cu"; bad=1; fi
done < tools/version_files.txt
rm -f "$OLD"
[ $bad = 0 ] && echo "OK: tat ca dong nhat $TOP"
exit $bad
