#!/bin/bash
# Đổi số phiên bản ở mọi nơi trong danh sách tools/version_files.txt.
# Cách dùng: bash tools/set_version.sh 6.3.1
# Sau đó: ghi mục mới ở đầu CHANGELOG.md, sửa tay phần "Mới trong ..." của README.md,
# rồi chạy bash tools/check_version.sh
cd "$(dirname "$0")/.." || exit 1
NEW="$1"
if ! [[ "$NEW" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Cach dung: bash tools/set_version.sh X.Y.Z"; exit 1
fi
OLD="$(tr -d '[:space:]' < VERSION)"
if [ "$OLD" = "$NEW" ]; then echo "Phien ban van la $NEW"; exit 0; fi
OLD_RE="${OLD//./\\.}"
while read -r f; do
  case "$f" in ''|'#'*) continue ;; esac
  if [ ! -f "$f" ]; then echo "THIEU FILE: $f"; exit 1; fi
  perl -pi -e "s/(?<![0-9.])${OLD_RE}(?![0-9])/${NEW}/g" "$f"
done < tools/version_files.txt
echo "$NEW" > VERSION
echo "Da doi $OLD -> $NEW"
echo "Con phai lam: them muc $NEW o dau CHANGELOG.md, sua phan 'Moi trong' cua README.md, roi chay: bash tools/check_version.sh"
