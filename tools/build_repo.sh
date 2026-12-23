#!/bin/bash
# Đóng gói và lập chỉ mục kho APT từ một bản mã nguồn. Dùng: build_repo.sh <thư mục nguồn> <thư mục kho>
set -euo pipefail
SRC="$(cd "$1" && pwd)"; mkdir -p "$2"; OUT="$(cd "$2" && pwd)"
cd "$SRC"
rm -rf pkg ./*.deb public
python3 tools/make_assets.py .

VER="$(tr -d '[:space:]' < VERSION)"
PKG=pkg/rainos-branding
mkdir -p "$PKG/DEBIAN" "$PKG/usr/share"
cp -r config/includes.chroot/usr/share/rainos "$PKG/usr/share/"
mkdir -p "$PKG/usr/share/backgrounds" "$PKG/usr/share/plasma"
cp -r config/includes.chroot/usr/share/plasma/plasmoids "$PKG/usr/share/plasma/"
cp -r config/includes.chroot/usr/share/backgrounds/rainos "$PKG/usr/share/backgrounds/"
cp config/includes.chroot/usr/share/backgrounds/rainos.png "$PKG/usr/share/backgrounds/"
sed "s/@VERSION@/$VER/" packaging/rainos-branding/control > "$PKG/DEBIAN/control"
# Ảnh nền mưa, con trỏ Rain Fish và màn hình đăng nhập
cp -r config/includes.chroot/usr/share/plasma/wallpapers "$PKG/usr/share/plasma/"
cp -r config/includes.chroot/usr/share/plasma/plasmoids "$PKG/usr/share/plasma/"
mkdir -p "$PKG/usr/share/icons" "$PKG/usr/share/sddm/themes"
cp -r config/includes.chroot/usr/share/icons/RainFish "$PKG/usr/share/icons/"
cp -r config/includes.chroot/usr/share/icons/hicolor config/includes.chroot/usr/share/icons/RainOS-* "$PKG/usr/share/icons/"
cp -r config/includes.chroot/usr/share/sddm/themes/rainos "$PKG/usr/share/sddm/themes/"
# Tạo các tên phụ của con trỏ ngay trong gói (cùng danh sách với hook lúc build ISO)
sed "s|^D=.*|D=$PWD/$PKG/usr/share/icons/RainFish/cursors|; /^# Mặc định cho mọi ứng dụng/,\$d" config/hooks/normal/9062-rainos-cursors.hook.chroot | sh
dpkg-deb --build --root-owner-group "$PKG" "rainos-branding_${VER}_all.deb"

VER="$(tr -d '[:space:]' < VERSION)"
PKG=pkg/rainos-release
mkdir -p "$PKG/DEBIAN" "$PKG/usr/share/rainos"
echo "$VER" > "$PKG/usr/share/rainos/VERSION"
sed "s/@VERSION@/$VER/" packaging/rainos-release/control > "$PKG/DEBIAN/control"
cp packaging/rainos-release/postinst "$PKG/DEBIAN/postinst"
chmod 755 "$PKG/DEBIAN/postinst"
dpkg-deb --build --root-owner-group "$PKG" "rainos-release_${VER}_all.deb"

VER="$(tr -d '[:space:]' < VERSION)"
PKG=pkg/rainos-tools
mkdir -p "$PKG/DEBIAN" "$PKG/usr/local"
cp -r config/includes.chroot/usr/local/bin "$PKG/usr/local/"
chmod 755 "$PKG"/usr/local/bin/*
mkdir -p "$PKG/usr/share/applications"
cp config/includes.chroot/usr/share/applications/rainos-*.desktop "$PKG/usr/share/applications/"
mkdir -p "$PKG/etc/xdg/autostart"
cp config/includes.chroot/etc/xdg/autostart/rainos-pet.desktop "$PKG/etc/xdg/autostart/"
if [ -f config/includes.chroot/etc/xdg/autostart/rainos-watchdog.desktop ]; then cp config/includes.chroot/etc/xdg/autostart/rainos-watchdog.desktop "$PKG/etc/xdg/autostart/"; fi
sed "s/@VERSION@/$VER/; s/rainos-release/rainos-tools/; s/^Description: .*/Description: Rain OS tools (Rain Center, games, updater scripts)/" packaging/rainos-release/control | \
  awk 'BEGIN{d=0} /^Description:/{print; d=1; print " Scripts and tools of Rain OS, updated from the Rain OS repository."; next} d==1 && /^ /{next} {print}' > "$PKG/DEBIAN/control"
dpkg-deb --build --root-owner-group "$PKG" "rainos-tools_${VER}_all.deb"

mkdir -p public/apt
cp rainos-branding_*_all.deb rainos-release_*_all.deb rainos-tools_*_all.deb public/apt/
cd public/apt
dpkg-scanpackages --multiversion . > Packages
gzip -k -f Packages
apt-ftparchive release . > Release
if [ -n "${RAINOS_GPG_PRIVATE_KEY:-}" ]; then
  echo "$RAINOS_GPG_PRIVATE_KEY" | gpg --batch --import
  KEYID="$(gpg --list-secret-keys --with-colons | awk -F: '/^sec/ {print $5; exit}')"
  gpg --batch --yes --default-key "$KEYID" --clearsign -o InRelease Release
  gpg --batch --yes --default-key "$KEYID" -abs -o Release.gpg Release
  gpg --batch --yes --export "$KEYID" > rainos.gpg
  gpg --batch --yes --armor --export "$KEYID" > rainos.asc
  echo "Da ky kho bang khoa $KEYID"
else
  echo "::warning::Khong co khoa GPG: kho CHUA KY, rainos-repo se khong bat duoc kho nay tren may nguoi dung (xem docs/RELEASE.md)"
fi
ls -la
cp ./* "$OUT/"
