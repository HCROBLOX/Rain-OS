#!/bin/bash
# Kiểm thử rainos-kwin-effect và rainos-theme --check-effects bằng cây thư mục KWin giả
cd "$(dirname "$0")/.." || exit 1
BIN="$PWD/config/includes.chroot/usr/local/bin"
T="$(mktemp -d)"; trap 'rm -rf "$T"' EXIT
mkdir -p "$T/scripted/kwin4_effect_scale" "$T/plugins"
touch "$T/plugins/libslide.so" "$T/plugins/blur.so"
export RAINOS_KWIN_EFFECTS="$T" RAINOS_BIN="$BIN"
fail=0
chk() { # chk <tên> <kết quả mong đợi hoặc "-" nếu phải thiếu>
  got=$("$BIN/rainos-kwin-effect" "$1"); rc=$?
  if [ "$2" = "-" ]; then [ $rc -ne 0 ] || { echo "LOI: '$1' le ra phai thieu, nhung ra '$got'"; fail=1; }
  else [ "$got" = "$2" ] || { echo "LOI: '$1' mong doi '$2', ra '$got'"; fail=1; }; fi
}
chk scale kwin4_effect_scale
chk slide slide
chk blur blur
chk zoom -
chk fade -
# Không có thư mục KWin nào để đối chiếu thì giữ nguyên tên ngắn
got=$(RAINOS_KWIN_EFFECTS=/khong/co "$BIN/rainos-kwin-effect" zoom); [ "$got" = zoom ] || { echo "LOI: khong co KWin thi phai giu ten"; fail=1; }
# --check-effects phải báo thiếu (có hiệu ứng không có trong cây giả) và thoát 1
bash "$BIN/rainos-theme" --check-effects >/dev/null; [ $? -eq 1 ] || { echo "LOI: --check-effects phai thoat 1 khi thieu hieu ung"; fail=1; }
[ $fail = 0 ] && echo "OK: rainos-kwin-effect"
exit $fail
