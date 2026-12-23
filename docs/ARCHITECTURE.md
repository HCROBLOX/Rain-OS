# Kiến trúc Rain OS

Rain OS là Debian 13 (trixie) + KDE Plasma 6, đóng thành ISO bằng live-build. Không có mã chương trình lớn: dự án gồm cấu hình, hook build và các script nhỏ.

## Luồng build

`build.sh` chạy trong container `debian:trixie` (do `.github/workflows/build.yml` gọi):

1. Cài live-build, mở contrib / non-free / non-free-firmware.
2. Sinh logo, ảnh nền, ảnh GRUB bằng `tools/make_assets.py`, `make_ui_assets.py`, `make_bloom.py`.
3. Lọc `packages-optional.txt`: gói nào không có trong trixie thì bỏ qua. Bản `lite` bỏ thêm Wine, LibreOffice, Thunderbird, VLC, game.
4. Đưa khóa công khai của kho Rain OS vào ISO nếu có (repo hoặc tải từ kho).
5. Đổi thương hiệu menu boot, thêm mục "đồ họa an toàn", "lưu dữ liệu USB", "chạy trong RAM".
6. `lb config` rồi `lb build`. Live-build chép `config/includes.chroot/` vào hệ thống, cài gói trong `config/package-lists/`, rồi chạy các hook trong chroot theo thứ tự số.
7. Ghi `build-report.txt` (kiểm tra file quan trọng có mặt), đổi tên ISO, tạo `.sha256`.

## Hook (config/hooks/normal)

| Hook | Việc làm |
| --- | --- |
| 9000 | Tên hệ điều hành (os-release, issue, motd), banner terminal, thương hiệu GRUB, `chmod +x` cho `rainos-*` |
| 9010 | Tạo locale tiếng Việt và tiếng Anh |
| 9030 | Màn hình khởi động Plymouth |
| 9040 | Calamares mang thương hiệu Rain OS |
| 9050 | Bật tường lửa ufw, thêm kho Flathub |
| 9060 | Theme Fluent (Windows 11) và WhiteSur (macOS), ghim commit; mặc định Windows 11 tối |
| 9065 | Bật SDDM, chọn phiên lúc khởi động |
| 9070 | zram và tắt dịch vụ ít dùng |
| 9080 | Theme GRUB |
| 9090 | Phông giao diện (Inter, rồi Open Sans, rồi Noto Sans); chỉ ghi khóa của mình vào kdeglobals |

Hook 9060 và 9090 cùng đụng `kdeglobals`: hook sau phải gộp, không ghi đè.

## File chép nguyên vào hệ thống (config/includes.chroot)

| Thư mục | Nội dung |
| --- | --- |
| `usr/local/bin/rainos-*` | Công cụ của Rain OS (xem bảng dưới) |
| `usr/share/plasma/` | Bố cục Plasma (look-and-feel), widget (menu Start, trung tâm điều khiển, lịch âm, thời tiết) |
| `usr/share/sddm/themes/rainos` | Màn hình đăng nhập |
| `usr/share/grub/themes/rainos`, `usr/share/plymouth/themes/rainos` | Menu boot, màn hình khởi động |
| `usr/share/backgrounds/` | Ảnh nền |
| `usr/share/rainos/` | Logo, bố cục (win11.js, macos.js), `palette.conf` |
| `etc/xdg/` | Cấu hình KDE mặc định (kwinrc, phím tắt, Dolphin, Konsole) và các mục tự chạy |
| `etc/skel/` | Cấu hình cho người dùng mới |
| `etc/apt/` | Kho Rain OS (tắt sẵn, bắt buộc ký) và tự cập nhật bảo mật |

## Công cụ rainos-*

| Nhóm | Công cụ |
| --- | --- |
| Trung tâm và lần đầu | `center`, `welcome`, `tour`, `firstrun` |
| Giao diện | `theme`, `layout`, `effects`, `daynight`, `wallpaper-picker`, `language` |
| Kiểu Windows 11 | `search`, `taskview`, `winx`, `quick`, `widgets`, `snap`, `weather`, `lunar` |
| Hệ thống | `update`, `update-notifier`, `snapshot`, `mirror`, `power`, `drivers`, `gpu-check`, `repo`, `session-select` |
| Cài đặt | `install` (Calamares), `flatpak`, `run-exe` (Wine) |
| Giải trí | `rain` (màn hình mưa), `raincatch` (game) |

`session-select` chạy trước SDDM một lần: Wayland cho máy thật, X11 cho máy ảo, `nomodeset` hoặc khi thiếu phiên Wayland.

## Kho APT và gói

`.github/workflows/pages.yml` đóng ba gói (`rainos-branding`, `rainos-release`, `rainos-tools`), dựng kho APT phẳng và đăng cùng trang web lên GitHub Pages. Có khóa GPG trong Secrets thì kho được ký (`InRelease`, `Release.gpg`, `rainos.gpg`, `rainos.asc`). Trên máy người dùng, kho tắt sẵn và chỉ bật được khi có khóa ký (`rainos-repo`).

## Kiểm tra tự động (CI)

`.github/workflows/check.yml` chạy khi push: phiên bản, cú pháp, cấu trúc file, báo cáo bảng màu, ShellCheck (chưa chặn). `build.yml` build ISO, khởi động thử bằng QEMU (bắt buộc qua khi đăng release), và khi đăng release thì chia ISO, tạo mã băm từng phần, ký GPG hai file mã băm nếu có khóa.
