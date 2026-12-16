#!/bin/bash
# Kiểm tra mọi nơi đều dùng cùng một phiên bản và phiên bản đó chưa có trong CHANGELOG hai lần.
# Chạy: bash tools/check_version.sh
cd "$(dirname "$0")/.." || exit 1
TOP="$(grep -m1 '^## [0-9]' CHANGELOG.md | awk '{print $2}')"
echo "Phien ban moi nhat trong CHANGELOG: $TOP"
dups="$(grep '^## [0-9]' CHANGELOG.md | sort | uniq -d)"
[ -n "$dups" ] && { echo "LOI: phien ban bi trung trong CHANGELOG: $dups"; exit 1; }
bad=0
for f in build.sh .github/workflows/build.yml .github/workflows/pages.yml config/hooks/normal/9000-rainos.hook.chroot config/hooks/normal/9040-rainos-calamares.hook.chroot config/includes.chroot/usr/local/bin/rainos-center config/includes.chroot/usr/local/bin/rainos-welcome README.md site/index.html docs/RELEASE.md; do
  if ! grep -q "$TOP" "$f"; then echo "LOI: $f khong co $TOP"; bad=1; fi
  if grep -oE '[0-9]+\.[0-9]+\.[0-9]+' "$f" | grep -vx "$TOP" | grep -qE '^4\.[0-9]+\.[0-9]+$'; then echo "LOI: $f con phien ban cu"; bad=1; fi
done
[ $bad = 0 ] && echo "OK: tat ca dong nhat $TOP"
exit $bad
