#!/bin/bash
# Kiểm thử rainos-live-account bằng lệnh giả, không đụng vào hệ thống thật.
# Chạy: bash tests/test_live_account.sh
S="$(cd "$(dirname "$0")/.." && pwd)/config/includes.chroot/usr/local/bin/rainos-live-account"
D="$(mktemp -d)"; trap 'rm -rf "$D"' EXIT
FAIL=0
ok()   { echo "OK   $1"; }
fail() { echo "LOI  $1"; FAIL=1; }

mkdir -p "$D/bin"
cat > "$D/bin/id" <<'EOF'
#!/bin/sh
[ "$1" = "$FAKE_USER" ]
EOF
cat > "$D/bin/passwd" <<'EOF'
#!/bin/sh
echo "$@" >> "$FAKE_LOG"
EOF
cat > "$D/bin/getent" <<'EOF'
#!/bin/sh
[ -n "$FAKE_USER" ] && echo "$FAKE_USER:x:1000:1000::/home/$FAKE_USER:/bin/sh"
exit 0
EOF
chmod +x "$D/bin/"*

# run <thu-muc> <dong-lenh-kernel> <ten-tai-khoan-gia>
run() {
  local R="$D/$1"
  mkdir -p "$R/etc/xdg"
  printf '[Greeter][Wallpaper][org.kde.image][General]\nImage=x\n' > "$R/etc/xdg/kscreenlockerrc"
  printf '%s\n' "$2" > "$R.cmdline"
  PATH="$D/bin:$PATH" FAKE_USER="$3" FAKE_LOG="$R.log" \
    RAINOS_ROOT="$R" RAINOS_CMDLINE="$R.cmdline" sh "$S"
}

# 1. Phiên live có username=rain
run t1 "BOOT_IMAGE=/live/vmlinuz boot=live components username=rain locales=vi_VN.UTF-8" rain
grep -qx -- '-d rain' "$D/t1.log" 2>/dev/null && ok "xoa mat khau tai khoan live" || fail "khong xoa mat khau"
grep -qx 'User=rain' "$D/t1/etc/sddm.conf.d/zz-rainos-live-user.conf" 2>/dev/null && ok "tu dang nhap User=rain" || fail "thieu autologin"
grep -q 'Autolock=false' "$D/t1/etc/xdg/kscreenlockerrc" && ok "tat tu khoa man hinh" || fail "chua tat tu khoa"
[ "$(stat -c %a "$D/t1/etc/sudoers.d/zz-rainos-live" 2>/dev/null)" = 440 ] && ok "sudoers quyen 440" || fail "sudoers sai quyen"
grep -qx 'rain ALL=(ALL) NOPASSWD: ALL' "$D/t1/etc/sudoers.d/zz-rainos-live" 2>/dev/null && ok "sudo khong hoi mat khau" || fail "sudoers sai noi dung"

# 2. Không phải phiên live: không được đụng vào gì
run t2 "BOOT_IMAGE=/boot/vmlinuz root=/dev/sda1 quiet" rain
if [ ! -e "$D/t2.log" ] && [ ! -e "$D/t2/etc/sddm.conf.d" ] && [ ! -e "$D/t2/etc/sudoers.d" ]; then
  ok "may da cai: khong thay doi gi"
else
  fail "may da cai bi thay doi"
fi
grep -q Autolock "$D/t2/etc/xdg/kscreenlockerrc" && fail "may da cai bi tat khoa man hinh" || ok "may da cai: van giu khoa man hinh"

# 3. Live nhưng không có username=: lấy tài khoản uid 1000
run t3 "boot=live components quiet" user
grep -qx 'User=user' "$D/t3/etc/sddm.conf.d/zz-rainos-live-user.conf" 2>/dev/null && ok "du phong uid 1000" || fail "khong du phong duoc"

# 4. Live nhưng không tìm thấy tài khoản nào: thoát êm, không ghi gì
run t4 "boot=live components quiet" ""
[ ! -e "$D/t4/etc/sudoers.d" ] && ok "khong co tai khoan: khong ghi gi" || fail "ghi nham khi khong co tai khoan"

if [ "$FAIL" = 0 ]; then echo "TAT CA OK"; else echo "CO LOI"; exit 1; fi
