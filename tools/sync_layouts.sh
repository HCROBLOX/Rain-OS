#!/bin/bash
# File layout của look-and-feel = layouts/win11.js + đoạn đặt ảnh nền (tools/layout_wallpaper.js).
# Chỉ sửa win11.js và layout_wallpaper.js rồi chạy: bash tools/sync_layouts.sh      (ghi lại file look-and-feel)
#                                                    bash tools/sync_layouts.sh --check   (CI: báo lỗi nếu lệch)
cd "$(dirname "$0")/.." || exit 1
SRC=config/includes.chroot/usr/share/rainos/layouts/win11.js
OUT=config/includes.chroot/usr/share/plasma/look-and-feel/org.rainos.desktop/contents/layouts/org.kde.plasma.desktop-layout.js
gen() { cat "$SRC"; echo; cat tools/layout_wallpaper.js; }
if [ "$1" = "--check" ]; then
  if gen | cmp -s - "$OUT"; then echo "OK: layout look-and-feel khop voi win11.js"; exit 0; fi
  echo "LOI: $OUT lech so voi $SRC. Chay: bash tools/sync_layouts.sh"; exit 1
fi
gen > "$OUT" && echo "Da ghi $OUT"
