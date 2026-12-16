# Lịch sử phiên bản

## 4.4.1

- Thêm quy tắc phiên bản (không trùng số) trong docs/RELEASE.md và công cụ tools/check_version.sh

## 4.4.0

- Thêm bản Rain OS lite (không Wine, LibreOffice, Thunderbird, VLC, game), chọn khi chạy workflow
- Thêm zram và tắt vài dịch vụ ít dùng cho máy yếu, nút bật tắt hiệu ứng đồ họa
- Thêm công cụ chọn kiểu gõ (Telex, VNI) và gói rainos-tools để nhận bản sửa lỗi qua kho cập nhật
- Workflow có bước thử boot bằng QEMU và xuất ảnh chụp màn hình
- Thêm docs/INSTALL.md và mẫu báo lỗi

## 4.3.0

- Thêm Trung tâm Rain (rainos-center) với biểu tượng Font Awesome, mở khi chào mừng
- Thêm hỗ trợ Windows: Wine, Bottles, Steam qua Flatpak, chạy file .exe, phím tắt kiểu Windows
- Thêm theme Rain-Dark (Arc-Dark đổi sang xanh Rain), âm thanh giọt mưa khi đăng nhập
- Thêm gói rainos-release, giữ tên và phiên bản hệ thống khi cập nhật
- Kho APT có thể ký GPG (secret RAINOS_GPG_PRIVATE_KEY), workflow đăng ISO lên Releases chia phần 1900 MB
- Thêm lịch âm trên panel, phông chữ tiếng Việt, lối tắt Zalo, Facebook, YouTube
- Thêm game Rain Catch và bộ game GNOME (Mìn, Sudoku, 2048, Tetris, Solitaire...)
- Giảm lag: tắt compositor, thêm driver khách cho máy ảo (spice, qemu, vmware, virtualbox)

## 4.2.7

- Thêm trình cài đặt Calamares với giao diện Rain OS
- Thêm gõ tiếng Việt (Unikey), locale vi_VN, múi giờ Asia/Ho_Chi_Minh
- Thêm theme Arc Dark, icon Papirus, panel kiểu Mint với menu Whisker
- Thêm Plymouth, màn hình đăng nhập, menu boot mang thương hiệu Rain OS
- Thêm GNOME Software, Flatpak, Flathub, Synaptic
- Thêm tường lửa ufw/gufw, tự cập nhật bảo mật, Timeshift
- Thêm LibreOffice, Thunderbird, VLC, codec, firmware
- Thêm màn hình chào, công cụ cập nhật, cài driver NVIDIA
- build.sh tự bỏ qua gói tùy chọn không có trong Debian 13
- Thêm biểu tượng báo cập nhật, tự nhận NVIDIA, công cụ ngôn ngữ và bàn phím
- Thêm 4 ảnh nền mưa và công cụ chọn nền, terminal tông xanh đêm
- Thêm máy in HP, scanner, menu boot đồ họa an toàn và chạy trong RAM
- Thêm kho APT riêng (rainos-branding) và trang web dự án

## 1.0

- Bản đầu tiên: XFCE, logo terminal, ảnh nền Rain OS
