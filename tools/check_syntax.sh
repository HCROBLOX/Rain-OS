#!/bin/bash
# Kiểm tra cú pháp mọi script Bash và Python của dự án
cd "$(dirname "$0")/.." || exit 1
bad=0
for f in build.sh tools/*.sh config/hooks/normal/* config/includes.chroot/usr/local/bin/*; do
  case "$(head -n 1 "$f")" in
    *python*) python3 -c 'import ast,sys; ast.parse(open(sys.argv[1]).read())' "$f" || { echo "LOI: $f"; bad=1; } ;;
    *) bash -n "$f" || { echo "LOI: $f"; bad=1; } ;;
  esac
done
[ $bad = 0 ] && echo "OK: cu phap"
exit $bad
