# Đóng góp cho Rain OS
## Đang đóng băng tính năng

Cho đến khi 8.0 chạy ổn trên máy ảo và máy thật, chỉ nhận sửa lỗi, kiểm thử và tài liệu.


## Trước khi gửi thay đổi

Chạy các lệnh này ở thư mục gốc, tất cả phải báo OK (CI chạy đúng các lệnh này):

    bash tools/check_version.sh     # mọi nơi cùng một phiên bản, khớp CHANGELOG
    bash tools/check_syntax.sh      # cú pháp Bash và Python
    python3 tools/check_files.py    # file .desktop, JSON, script rainos-*, đường dẫn tới /usr/local/bin
    python3 tools/check_palette.py --strict  # màu nằm ngoài bảng màu sẽ bị chặn
    for t in tests/test_*.sh; do bash "$t"; done  # kiểm thử script

Nếu máy có `shellcheck`: `shellcheck -S error build.sh tools/*.sh` (CI chạy bước này nhưng chưa chặn merge).

## Đổi phiên bản

Mỗi bản cập nhật phải có số mới, không trùng bản cũ (xem docs/RELEASE.md). Không sửa số bằng tay:

    bash tools/set_version.sh X.Y.Z

Lệnh này sửa mọi file trong `tools/version_files.txt` và file `VERSION`. Sau đó:

1. Ghi mục mới ở đầu `CHANGELOG.md`.
2. Sửa phần "Mới trong ..." của `README.md`.
3. Chạy lại `bash tools/check_version.sh`.

Thêm file có ghi phiên bản mới thì thêm tên nó vào `tools/version_files.txt`.

## Quy tắc viết mã

- Hook trong `config/hooks/normal/` phải "mềm": lỗi mạng hoặc thiếu gói chỉ được bỏ qua, không được làm hỏng cả bản build. Cuối hook ghi `exit 0` nếu cần.
- Mỗi script công cụ nằm ở `config/includes.chroot/usr/local/bin/rainos-*`, có dòng `#!` và một dòng chú thích mô tả việc nó làm.
- Chữ hiện cho người dùng viết bằng tiếng Việt có dấu. Công cụ nào có cả tiếng Anh thì làm như `rainos-center`.
- Màu mới: thêm vào `config/includes.chroot/usr/share/rainos/palette.conf` trước, rồi mới dùng. `check_palette.py` cho biết màu nào đang nằm ngoài bảng.
- Không đưa mật khẩu mặc định, khóa riêng hay token vào repo. Khóa ký chỉ nằm trong GitHub Secrets.

## Thử bản build

Máy ảo QEMU (cần KVM để nhanh, bỏ `-enable-kvm` nếu không có):

    qemu-system-x86_64 -enable-kvm -m 4096 -smp 2 -cdrom RainOS-X.Y.Z-amd64.iso -boot d -vga virtio

Thử cài với UEFI thì thêm `-bios /usr/share/ovmf/OVMF.fd`. CI cũng tự khởi động ISO bằng QEMU và lưu `boot-screenshot.png` trong Artifacts.

## Việc cần người giúp

- Ảnh chụp màn hình thật (đăng nhập, desktop kiểu Windows 11 và macOS, Trung tâm Rain, Widgets, Snap) để đưa vào README và trang web.
- Kiểm thử bản live trên máy bật Secure Boot và trên card đồ họa AMD, Intel, NVIDIA.
- Chạy ShellCheck cho sạch rồi bỏ `continue-on-error` trong `.github/workflows/check.yml` để chặn merge.
- Thêm test trong `tests/` cho các script có logic (`rainos-update`, `rainos-repo`).
