#!/bin/bash
# Kiểm tra cú pháp mọi file .qml của dự án bằng qmllint (gói qt6-declarative-dev-tools).
# Máy kiểm tra không có Plasma nên các module org.kde.* không nạp được: tắt cảnh báo import, kiểu và thuộc tính
# (chúng chỉ đúng khi có Plasma thật) và chỉ chặn lỗi cú pháp thật. Việc nạp được trong Plasma thật do boot test QEMU kiểm.
cd "$(dirname "$0")/.." || exit 1
LINT=""
for c in qmllint6 qmllint /usr/lib/qt6/bin/qmllint /usr/lib/qt6/libexec/qmllint; do
  command -v "$c" >/dev/null 2>&1 && { LINT="$c"; break; }
  [ -x "$c" ] && { LINT="$c"; break; }
done
[ -n "$LINT" ] || { echo "LOI: khong co qmllint (cai qt6-declarative-dev-tools)"; exit 1; }
bad=0; n=0
while IFS= read -r f; do
  n=$((n + 1))
  out=$("$LINT" --ignore-settings --import disable --type disable --property disable --unqualified disable \
        --unused-imports disable --compiler disable --controls-sanity disable --alias disable "$f" 2>&1)
  # Lỗi cú pháp qmllint in thẳng "file:dòng:cột: nội dung" (không có tiền tố Warning:/Info:);
  # lỗi nạp file hay lỗi khác thì có tiền tố "Error:". Cảnh báo còn lại bị bỏ qua có chủ ý.
  errs=$(echo "$out" | grep -E '^(Error:|[^ ]+:[0-9]+:[0-9]+: )')
  if [ -n "$errs" ]; then echo "LOI: $f"; echo "$errs"; bad=1; fi
done < <(find config -name '*.qml' | sort)
[ $n -gt 0 ] || { echo "LOI: khong thay file .qml nao"; exit 1; }
[ $bad = 0 ] && echo "OK: $n file QML"
exit $bad
