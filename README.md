# Rain OS

Bản Linux tùy biến dựa trên Debian 13 (trixie) + XFCE, build bằng live-build trên GitHub Actions.

## Cách build

1. Đẩy toàn bộ thư mục này lên một repo GitHub (giữ nguyên cấu trúc thư mục).
2. Vào tab **Actions** -> **Build Rain OS** -> **Run workflow**.
3. Chờ khoảng 20-40 phút, tải `rainos-iso` ở mục **Artifacts**.

## Tài khoản mặc định (live)

- User: `rain`
- Mật khẩu: `live`

## Tùy biến

| Muốn đổi | Sửa file |
| --- | --- |
| Phần mềm cài sẵn | `config/package-lists/rainos.list.chroot` |
| Logo trong terminal | `config/includes.chroot/usr/share/rainos/logo.txt` |
| Ảnh nền | `config/includes.chroot/usr/share/backgrounds/rainos.png` |
| Tên hệ điều hành, banner, autostart | `config/hooks/normal/9000-rainos.hook.chroot` |
| Tên ISO, hostname, user | `.github/workflows/build.yml` |

## Thử ISO

- Máy ảo: QEMU hoặc VirtualBox.
- Máy thật: ghi ra USB bằng Ventoy hoặc balenaEtcher.
