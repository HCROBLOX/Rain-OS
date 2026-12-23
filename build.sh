#!/bin/bash
# Build Rain OS ISO. Chạy trong container debian:trixie với quyền root.
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive

VER="8.0.0"
# EDITION=full (mac dinh) hoac lite (bo Wine, LibreOffice, Thunderbird, VLC, game)
EDITION="${EDITION:-full}"
case "$EDITION" in full|lite) ;; *) echo "EDITION phai la full hoac lite"; exit 1 ;; esac
SUFFIX=""
[ "$EDITION" = "lite" ] && SUFFIX="-lite"
LITE_SKIP='^(wine|wine64|winetricks|cabextract|libreoffice.*|thunderbird.*|vlc.*|gnome-(mines|sudoku|2048|chess|nibbles|tetravex|klotski|robots)|quadrapassel|aisleriot|five-or-more|lightsoff|iagno|hitori|swell-foop|memtest86\+)$'

# Mở thêm contrib / non-free để kiểm tra tên gói
if [ -f /etc/apt/sources.list.d/debian.sources ]; then
  sed -i 's/^Components: main$/Components: main contrib non-free non-free-firmware/' \
    /etc/apt/sources.list.d/debian.sources
fi

apt-get update
apt-get install -y --no-install-recommends live-build ca-certificates curl gnupg git python3 python3-pil

chmod +x config/hooks/normal/*.hook.chroot

# Sinh logo, icon, ảnh splash và ảnh nền mưa từ ảnh nền gốc
python3 tools/make_assets.py .
# Ảnh nền Aurora/Dusk và thanh chọn bo tròn của menu GRUB (giao diện 6.0)
python3 tools/make_ui_assets.py .
# Ảnh nền Bloom (kiểu Windows 11, bản tối và sáng) cho giao diện 6.1
python3 tools/make_bloom.py .

# Khóa công khai của kho Rain OS. Ưu tiên file có sẵn trong repo (xem docs/RELEASE.md),
# không có thì thử tải từ kho. Lỗi thì bỏ qua: người dùng sẽ tải khóa khi bật kho.
KR=config/includes.chroot/usr/share/keyrings/rainos.gpg
if [ ! -s "$KR" ]; then
  KURL="$(awk '/^URIs:/ {print $2; exit}' config/includes.chroot/etc/apt/sources.list.d/rainos.sources)"
  mkdir -p "$(dirname "$KR")"
  if curl -fsSL -m 20 "${KURL%/}/rainos.gpg" -o "$KR.tmp" 2>/dev/null && gpg --show-keys "$KR.tmp" >/dev/null 2>&1; then
    mv "$KR.tmp" "$KR"
    echo "Da dua khoa kho Rain OS vao ISO"
  else
    rm -f "$KR.tmp"
    echo "Chua co khoa kho (kho chua ky): bo qua"
  fi
fi

# Danh sách gói tùy chọn: chỉ giữ gói có thật trong Debian 13,
# gói nào không tồn tại sẽ bị bỏ qua thay vì làm hỏng cả bản build.
OPT=config/package-lists/rainos-optional.list.chroot
: > "$OPT"
while read -r pkg; do
  case "$pkg" in
    ''|'#'*) continue ;;
  esac
  if [ "$EDITION" = "lite" ] && echo "$pkg" | grep -Eq "$LITE_SKIP"; then
    echo "BO QUA (ban lite): $pkg"
    continue
  fi
  cand="$(apt-cache policy "$pkg" 2>/dev/null | awk '/Candidate:/ {print $2; exit}')"
  if [ -n "$cand" ] && [ "$cand" != "(none)" ]; then
    echo "$pkg" >> "$OPT"
  else
    echo "BO QUA (khong cai duoc trong trixie): $pkg"
  fi
done < packages-optional.txt
echo "So goi tuy chon duoc giu: $(wc -l < "$OPT")"

# Thương hiệu cho menu boot (isolinux / GRUB): đổi chữ Debian thành Rain OS, thay ảnh splash
BL=/usr/share/live/build/bootloaders
if [ -d "$BL" ]; then
  mkdir -p config/bootloaders
  cp -r "$BL"/* config/bootloaders/
  find config/bootloaders -type f -name 'splash.png' -exec cp branding/splash.png {} \;
  find config/bootloaders -type f -name 'splash.svg' -exec cp branding/splash.svg {} \;
  find config/bootloaders -type f \( -name '*.cfg' -o -name '*.cfg.in' -o -name '*.cfg.*' \) \
    -exec sed -i 's/Debian GNU\/Linux/Rain OS/g; s/Debian/Rain OS/g' {} + || true
fi

# Thêm mục boot "đồ họa an toàn" và "chạy trong RAM" vào menu BIOS (isolinux) và UEFI (GRUB)
find config/bootloaders -type f -name 'live.cfg.in' 2>/dev/null | while read -r f; do
  if grep -q '^label' "$f"; then
    cat >> "$f" <<'EOT'

label live-@FLAVOUR@-safe
	menu label Rain OS (^do hoa an toan)
	linux @LINUX@
	initrd @INITRD@
	append @APPEND_LIVE@ nomodeset

label live-@FLAVOUR@-persist
	menu label Rain OS (^luu du lieu USB)
	linux @LINUX@
	initrd @INITRD@
	append @APPEND_LIVE@ persistence

label live-@FLAVOUR@-toram
	menu label Rain OS (chay trong ^RAM)
	linux @LINUX@
	initrd @INITRD@
	append @APPEND_LIVE@ toram
EOT
  elif grep -q 'menuentry' "$f"; then
    cat >> "$f" <<'EOT'

menuentry "Rain OS (do hoa an toan)" {
	linux @LINUX@ @APPEND_LIVE@ nomodeset
	initrd @INITRD@
}

menuentry "Rain OS (luu du lieu USB)" {
	linux @LINUX@ @APPEND_LIVE@ persistence
	initrd @INITRD@
}

menuentry "Rain OS (chay trong RAM)" {
	linux @LINUX@ @APPEND_LIVE@ toram
	initrd @INITRD@
}
EOT
  fi
done

# Tùy chọn, thử nghiệm: ghim gói theo snapshot.debian.org để build lặp lại được.
# Dùng: SNAPSHOT=20261215T000000Z bash build.sh  (mặc định để trống = kho Debian hiện tại)
SNAP_ARGS=()
if [ -n "${SNAPSHOT:-}" ]; then
  case "$SNAPSHOT" in
    [0-9][0-9][0-9][0-9][0-9][0-9][0-9][0-9]T[0-9][0-9][0-9][0-9][0-9][0-9]Z) ;;
    *) echo "SNAPSHOT phai co dang YYYYMMDDTHHMMSSZ"; exit 1 ;;
  esac
  SNAP_URL="http://snapshot.debian.org/archive/debian/${SNAPSHOT}/"
  echo "Ghim goi theo snapshot: $SNAP_URL"
  SNAP_ARGS=(--mirror-bootstrap "$SNAP_URL" --mirror-chroot "$SNAP_URL" --mirror-binary "$SNAP_URL"
             --parent-mirror-bootstrap "$SNAP_URL" --parent-mirror-chroot "$SNAP_URL" --parent-mirror-binary "$SNAP_URL"
             --security false --apt-options "--yes -o Acquire::Check-Valid-Until=false")
fi

lb config \
  --distribution trixie \
  --architectures amd64 \
  --archive-areas "main contrib non-free non-free-firmware" \
  --debian-installer none \
  --iso-application "Rain OS" \
  --iso-volume "RAIN_OS" \
  --iso-publisher "Rain OS" \
  "${SNAP_ARGS[@]}" \
  --bootappend-live "boot=live components quiet splash hostname=rainos username=rain locales=vi_VN.UTF-8 timezone=Asia/Ho_Chi_Minh keyboard-layouts=us"

lb build

# Kiem tra nhanh noi dung he thong vua dung, ghi vao build-report.txt
REPORT=build-report.txt
: > "$REPORT"
check() {
  if [ -e "chroot/$1" ]; then echo "OK   $1" >> "$REPORT"; else echo "THIEU $1" >> "$REPORT"; fi
}
for f in usr/bin/firefox-esr usr/bin/calamares usr/bin/startplasma-x11 usr/bin/sddm \
         usr/local/bin/rainos-center usr/local/bin/rainos-settings usr/local/bin/rainos-thispc usr/local/bin/rainos-setup usr/local/bin/rainos-quick usr/local/bin/rainos-weather usr/local/bin/rainos-raincatch usr/local/bin/rainos-mirror \
         usr/share/plasma/look-and-feel/org.rainos.desktop/metadata.json usr/share/sounds/rainos/login.wav \
         usr/share/grub/themes/rainos/theme.txt usr/share/doc/rainos/windows-apps.txt \
         usr/share/backgrounds/rainos/rain-os.png usr/share/icons/RainFish/cursors/left_ptr usr/share/plasma/wallpapers/org.rainos.rain/metadata.json usr/local/bin/rainos-wallpaper usr/local/bin/rainos-search usr/local/bin/rainos-taskview usr/local/bin/rainos-winx usr/local/bin/rainos-perf usr/local/bin/rainos-usage usr/local/bin/rainos-hub usr/share/plasma/plasmoids/org.rainos.notify/metadata.json usr/local/bin/rainos-widgets usr/local/bin/rainos-snap usr/local/bin/rainos-apps usr/local/bin/rainos-safe usr/local/bin/rainos-doctor usr/local/bin/rainos-watchdog usr/share/plasma/plasmoids/org.rainos.start/metadata.json usr/share/plasma/plasmoids/org.rainos.control/metadata.json \
         usr/share/fonts/truetype/noto/NotoColorEmoji.ttf; do
  check "$f"
done
if [ "$EDITION" = "full" ]; then check usr/bin/wine; fi
echo "So goi da cai: $(chroot chroot dpkg -l 2>/dev/null | grep -c '^ii')" >> "$REPORT"
# Danh sách gói kèm phiên bản, để so hai bản build khi có lỗi mới
chroot chroot dpkg-query -W -f='${Package} ${Version}\n' > build-packages.txt 2>/dev/null || true
# Bo góc cửa sổ phải biên dịch được; chấp nhận thiếu thì chạy: ALLOW_NO_CORNERS=1 bash build.sh
if [ -z "$(find chroot/usr/lib -name '*shapecorners*.so' 2>/dev/null)" ]; then
  echo "THIEU hieu ung bo goc cua so" >> "$REPORT"
  if [ "${ALLOW_NO_CORNERS:-0}" != 1 ]; then
    cat "$REPORT"
    echo "LOI: khong bien dich duoc hieu ung bo goc (xem nhat ky hook 9063)." >&2
    exit 1
  fi
else
  echo "OK   hieu ung bo goc cua so" >> "$REPORT"
fi
cat "$REPORT"

mv live-image-*.iso "RainOS-${VER}${SUFFIX}-amd64.iso"
sha256sum "RainOS-${VER}${SUFFIX}-amd64.iso" > "RainOS-${VER}${SUFFIX}.sha256"
ls -lh RainOS-*
