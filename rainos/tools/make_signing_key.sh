#!/bin/bash
# Tạo khóa GPG ký kho APT và release (làm một lần, trên máy của chủ dự án).
# Khóa dựng trong thư mục tạm, không đụng vào kho khóa GPG cá nhân của bạn.
# Dùng: bash tools/make_signing_key.sh [thu-muc-ra]   (mặc định: thư mục hiện tại)
set -euo pipefail
command -v gpg >/dev/null || { echo "Can cai gpg truoc."; exit 1; }
OUT="${1:-.}"
mkdir -p "$OUT"
PRIV="$OUT/rainos-private.asc"
[ -e "$PRIV" ] && { echo "$PRIV da co. Xoa hoac doi ten roi chay lai."; exit 1; }

export GNUPGHOME="$(mktemp -d)"
trap 'rm -rf "$GNUPGHOME"' EXIT
chmod 700 "$GNUPGHOME"

gpg --batch --quiet --passphrase '' \
  --quick-generate-key "Rain OS <noreply@users.noreply.github.com>" rsa4096 sign never
FPR="$(gpg --list-keys --with-colons | awk -F: '/^fpr/ {print $10; exit}')"

umask 077
gpg --batch --armor --export-secret-keys "$FPR" > "$PRIV"

echo
echo "Da tao khoa. Dau van tay (ghi vao README, muc 'Bao mat va kiem tra tai ve'):"
echo
echo "  $(echo "$FPR" | sed 's/.\{4\}/& /g; s/ $//')"
echo
echo "Buoc tiep theo:"
echo "  1. Mo $PRIV, chep toan bo noi dung."
echo "  2. Repo -> Settings -> Secrets and variables -> Actions -> New repository secret,"
echo "     ten RAINOS_GPG_PRIVATE_KEY, dan noi dung vao."
echo "  3. Xoa $PRIV khoi may va khong gui cho ai (ke ca trong chat)."
echo "  4. Chay lai workflow 'Publish Rain OS site and repo'."
