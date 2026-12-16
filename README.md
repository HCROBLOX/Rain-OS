# Rain OS 4.7.0

Bản Linux tùy biến dựa trên Debian 13 (trixie) + XFCE, build bằng live-build trên GitHub Actions.

## Có gì trong 4.7.0

- Trình cài đặt Calamares: bấm "Cài đặt Rain OS" để cài vào ổ cứng
- Gõ tiếng Việt sẵn (Unikey), giao diện mặc định tiếng Việt, múi giờ Việt Nam
- Giao diện Arc Dark + icon Papirus, thanh panel phía dưới có menu Start kiểu Linux Mint
- Màn hình đăng nhập, màn hình chờ khi boot, menu boot và trình cài đặt đều mang thương hiệu Rain OS
- Cửa hàng ứng dụng (GNOME Software) với Flatpak và Flathub, Synaptic
- Tường lửa (ufw + gufw), tự cập nhật bảo mật, sao lưu Timeshift
- LibreOffice, Firefox, Thunderbird, VLC, codec media, firmware wifi/âm thanh/đồ họa
- Màn hình chào Rain OS, công cụ cập nhật và cài driver NVIDIA
- Biểu tượng Rain ở góc panel báo có cập nhật, tự nhận card NVIDIA và gợi ý cài driver
- Công cụ chọn ngôn ngữ và bàn phím, bộ 4 ảnh nền mưa kèm công cụ chọn nền
- Máy in HP và scanner, menu boot có mục đồ họa an toàn và chạy trong RAM
- Kho cập nhật riêng (gói rainos-branding) và trang web dự án trên GitHub Pages
- Terminal tông xanh đêm, thông báo và giao diện mang phong cách Rain
- Trung tâm Rain: một ứng dụng gom cập nhật, driver, ảnh nền, game, ổ đĩa (biểu tượng Font Awesome)
- Windows: Wine, Bottles, Steam, chạy file .exe, phím Super và các phím tắt quen thuộc
- Theme Rain-Dark, âm thanh giọt mưa, lịch âm trên panel, phông tiếng Việt
- Game giải trí lúc chờ cài đặt: Rain Catch và bộ game GNOME
- Có bản lite nhẹ, zram, nút bật tắt hiệu ứng, chọn Telex hoặc VNI, hướng dẫn cài trong docs/INSTALL.md
- Màn hình mưa, máy chủ cập nhật nhanh, năng lượng cho laptop, điểm khôi phục, tham quan lần đầu, theme GRUB, USB lưu dữ liệu
- Giao diện kiểu Windows 11 (thanh tác vụ ở giữa, theme Fluent), đổi qua lại kiểu cổ điển bằng một nút
- Phát hành: gói rainos-release, kho APT ký GPG tùy chọn, ISO chia phần trên Releases (xem docs/RELEASE.md)

## Cách build

1. Đẩy toàn bộ thư mục này lên repo GitHub, giữ nguyên cấu trúc.
2. Vào tab Actions -> Build Rain OS -> Run workflow.
3. Chờ khoảng 40-90 phút, tải `rainos-4.7.0-iso` ở mục Artifacts.

## Tài khoản live

- User: `rain`
- Mật khẩu: `live`

## Cấu trúc

| File hoặc thư mục | Việc nó làm |
| --- | --- |
| `build.sh` | Chạy toàn bộ quá trình build |
| `.github/workflows/build.yml` | Bảo GitHub chạy build.sh |
| `packages-optional.txt` | Gói tùy chọn, gói nào không có sẽ tự bị bỏ qua |
| `config/package-lists/rainos.list.chroot` | Gói bắt buộc |
| `config/hooks/normal/` | Đổi tên hệ điều hành, Plymouth, Calamares, dịch vụ |
| `config/includes.chroot/` | File được chép nguyên vào hệ thống |
| `branding/` | Ảnh splash cho menu boot |
| `site/` | Trang web dự án (GitHub Pages) |
| `packaging/` | Thông tin gói rainos-branding cho kho APT |
| `.github/workflows/pages.yml` | Đăng trang web và kho APT lên GitHub Pages |

## Thử ISO

- Máy ảo: QEMU hoặc VirtualBox (bật EFI nếu muốn thử cài).
- Máy thật: ghi ra USB bằng Ventoy hoặc balenaEtcher.

## Trang web và kho cập nhật

1. Vào Settings -> Pages của repo, ở mục Source chọn **GitHub Actions**.
2. Vào Actions -> **Publish Rain OS site and repo** -> Run workflow.
3. Trang web nằm ở `https://<tên-github>.github.io/Rain-OS/`. Nếu repo không phải HCROBLOX/Rain-OS, sửa địa chỉ trong `config/includes.chroot/etc/apt/sources.list.d/rainos.sources`.
4. Kho cập nhật mặc định tắt trên máy cài Rain OS, người dùng bật trong "Kho cập nhật Rain OS".

Lưu ý: GitHub Releases giới hạn 2 GB mỗi file, ISO lớn hơn nên không đăng được ở đó. Hãy host ISO ở nơi khác rồi sửa `DOWNLOAD_URL` trong `site/index.html`.
