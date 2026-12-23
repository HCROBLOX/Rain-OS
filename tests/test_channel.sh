#!/bin/bash
# rainos-repo kenh: đổi đúng địa chỉ kho, đổi qua lại được
cd "$(dirname "$0")/.." || exit 1
S=config/includes.chroot/usr/local/bin/rainos-repo
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
printf '#!/bin/sh\n[ "$1" = apt ] && exit 0\nexec "$@"\n' > "$T/sudo"; chmod +x "$T/sudo"
echo 'URIs: https://x.io/Rain-OS/apt/' > "$T/src"
export PATH="$T:$PATH" RAINOS_SOURCES="$T/src"
for c in thu:apt-testing thu:apt-testing on-dinh:apt; do
  bash $S kenh ${c%:*} || exit 1
  grep -qx "URIs: https://x.io/Rain-OS/${c#*:}/" "$T/src" || { echo "LOI: kenh ${c%:*}: $(cat "$T/src")"; exit 1; }
done
echo "OK: kenh cap nhat"
