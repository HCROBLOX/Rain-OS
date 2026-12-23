# Rain OS 8.0.0

Bản Linux tùy biến dựa trên Debian 13 (trixie) + KDE Plasma 6, build bằng live-build trên GitHub Actions.

## Mới trong 8.0.0

- "Kính Mưa": menu Start riêng, trung tâm điều khiển, thanh đảo, chấm sáng, nền đăng nhập và khóa không logo, máy ảo tự chọn mức Nhẹ (chưa kiểm tra trên Plasma thật)

## Có từ bản trước

- Giao diện chung có chế độ sáng, biểu tượng mới, vừa màn hình nhỏ, gộp menu Start và mức hiệu năng, cửa sổ thiết lập từng bước

## Có từ bản trước

- Bảng thông báo và lịch, công cụ Dọn dẹp, Cập nhật, Phiên tập trung, menu Start (Rain)

## Có từ bản trước

- Bỏ mưa động, thêm mức hiệu năng, chế độ Chơi game, trang "Máy đang nặng vì đâu"

## Có từ bản trước

- Thêm sáu lối tắt ứng dụng trên màn hình nền

## Có từ bản trước

- Biểu tượng màn hình nền xếp như Windows 11

## Có từ bản trước

- Vá lỗi hook phông, kho cập nhật và lựa chọn menu Start

## Có từ bản trước

- Menu Start kiểu Windows 11 (thử nghiệm), cửa sổ Máy tính, thiết lập lần đầu
- Âm thanh Modern Minimal UI, tác giả cadecomposer, giấy phép CC BY-SA 4.0

## Có từ bản trước

- Trang Cài đặt kiểu Windows 11

## Có từ bản trước

- Trang Cài đặt kiểu Windows (Meta+I)
- Lối tắt ứng dụng văn phòng, đọc PDF, Unikey trên màn hình nền

## Có từ bản trước

- CI kiểm tra giao diện: cú pháp QML (`qmllint`), bộ con trỏ, layout thanh tác vụ; boot test QEMU xác nhận ảnh nền mưa nạp được và đang rơi
- Tên hiệu ứng KWin được đối chiếu với KWin đang cài lúc build thay vì đặt theo trí nhớ
- Máy yếu (vẽ bằng CPU) tự chọn mức hiệu năng Nhẹ
- Con trỏ có thêm `copy`, `zoom-in`, `zoom-out` và cỡ 128 cho màn 4K; màn hình đăng nhập dùng cùng ảnh nền

## Có từ 6.4 (bản đầu có mưa rơi)

- Ảnh nền Rain OS có mưa rơi, gợn nước và giọt nước trượt trên kính (plugin `org.rainos.rain`, chỉnh trong cài đặt ảnh nền)
- Con trỏ chuột Rain Fish: cá xanh, đồng hồ cát và bong bóng có hoạt ảnh
- Nhiều animation kiểu Windows: mở/đóng cửa sổ, phóng to, đổi màn hình ảo, Snap, tổng quan cửa sổ
- Thanh tác vụ nổi, bo góc, trong mờ

## Có từ 6.3 (đợt hai: live vào thẳng desktop)

- Phiên live vào thẳng desktop, không có tài khoản hay mật khẩu mặc định để nhập
- Boot test QEMU kiểm tra thật việc vào desktop; build được cả full và lite cùng lúc
- Giao diện sát Windows 11 và macOS hơn: nút cửa sổ đúng kiểu, đồng hồ và dock macOS, hiệu ứng thu nhỏ
- CI chặn màu ngoài bảng màu, thêm thư mục `tests/` và công cụ tạo khóa ký `tools/make_signing_key.sh`

## Có từ 6.3 (bảo mật và nền tảng bảo trì)

- Kho cập nhật Rain OS bắt buộc có chữ ký GPG: bỏ `Trusted: yes`, công cụ bật kho tải khóa và hiện dấu vân tay để bạn đối chiếu, kho chưa ký thì không bật được
- Phiên live bỏ mật khẩu mặc định cố định (từ 6.3 đợt hai vào thẳng desktop, không cần mật khẩu)
- Phát hành: có mã băm SHA-256 từng phần, ký GPG hai file mã băm khi có khóa, boot test QEMU bắt buộc phải qua trước khi đăng release
- Công cụ Cập nhật hỏi tạo điểm khôi phục Timeshift trước khi cập nhật lớn (từ 30 gói); sửa lỗi cửa sổ cập nhật tự đóng ngay, không chờ bấm Enter
- Một nguồn phiên bản (file `VERSION`, `tools/set_version.sh`), bộ kiểm tra cấu trúc file, bảng màu chung `palette.conf`, ShellCheck trong CI
- Tài liệu mới: CONTRIBUTING.md, docs/ARCHITECTURE.md, docs/TROUBLESHOOTING.md

## Có từ 6.2 (giống Windows 11 hơn, đợt hai)

- Bảng Widgets (Meta+W): đồng hồ, lịch âm, thời tiết, CPU/RAM/ổ đĩa/pin, ghi chú nhanh
- Bố cục cửa sổ kiểu Snap Layouts (Meta+Z): hai nửa, ba cột, bốn góc và nhiều bố cục khác

## Có từ 6.1 (giống Windows 11 hơn)

- Nút Tìm kiếm và Task View cạnh nút Start trên thanh tác vụ
- Ảnh nền Rain Bloom mặc định (bản tối và sáng, đổi theo chế độ màu)
- Meta+S tìm kiếm, Meta+X menu nhanh, Meta+Z bố cục cửa sổ, bấm riêng phím Windows mở Start
- Nhấp đúp để mở tệp như Windows
- Sửa lỗi mất màu và biểu tượng Fluent mặc định do hook phông ghi đè kdeglobals

## Có từ 6.0 (giao diện)

- Trung tâm Rain mới: tìm kiếm, thẻ kính, nút đổi nhanh Windows 11 / macOS và Tối / Sáng / Tự động
- Màn hình đăng nhập kính mờ, màn hình khởi động và menu GRUB làm lại
- Lịch âm trên panel đẹp hơn, hai ảnh nền mới (Cực quang mưa, Hoàng hôn mưa), terminal tông mới
- Kiểu Windows 11 sát hơn: thanh tác vụ dính đáy, widget thời tiết, Cài đặt nhanh (Meta+A), Alt+Tab dạng lưới, Meta+Tab, Meta+R, Dolphin dạng File Explorer

## Tính năng chung

- Trình cài đặt Calamares: bấm "Cài đặt Rain OS" để cài vào ổ cứng
- Gõ tiếng Việt sẵn (Unikey), giao diện mặc định tiếng Việt, múi giờ Việt Nam
- Giao diện KDE Plasma 6 tông tối, mặc định kiểu Windows 11, đổi sang kiểu macOS bằng một nút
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
- Theme Fluent (kiểu Windows 11) và WhiteSur (kiểu macOS) tải lúc build, âm thanh giọt mưa, lịch âm trên panel, phông tiếng Việt
- Game giải trí lúc chờ cài đặt: Rain Catch và bộ game GNOME
- Có bản lite nhẹ, zram, nút bật tắt hiệu ứng, chọn Telex hoặc VNI, hướng dẫn cài trong docs/INSTALL.md
- Màn hình mưa, máy chủ cập nhật nhanh, năng lượng cho laptop, điểm khôi phục, tham quan lần đầu, theme GRUB, USB lưu dữ liệu
- Kiểu Windows 11 (thanh tác vụ ở giữa) hoặc kiểu macOS (menu trên, dock dưới), đổi trong Trung tâm Rain
- Phát hành: gói rainos-release, kho APT ký GPG, ISO chia phần trên Releases (xem docs/RELEASE.md)

## Cách build

1. Đẩy toàn bộ thư mục này lên repo GitHub, giữ nguyên cấu trúc.
2. Vào tab Actions -> Build Rain OS -> Run workflow.
3. Chờ khoảng 40-90 phút, tải `rainos-8.0.0-iso-full` (hoặc `-lite`) ở mục Artifacts. Chọn `edition = both` để build cả hai.

## Tài khoản và mật khẩu

- Bản đã cài vào ổ cứng: tên và mật khẩu do bạn tự đặt trong trình cài đặt Calamares.
- Phiên live (chạy thử từ USB): vào thẳng desktop, không có tài khoản hay mật khẩu mặc định nào để nhập (xem docs/TROUBLESHOOTING.md).

## Cấu trúc

| File hoặc thư mục | Việc nó làm |
| --- | --- |
| `build.sh` | Chạy toàn bộ quá trình build |
| `VERSION` | Số phiên bản duy nhất; đổi bằng `tools/set_version.sh` |
| `.github/workflows/build.yml` | Bảo GitHub chạy build.sh |
| `packages-optional.txt` | Gói tùy chọn, gói nào không có sẽ tự bị bỏ qua |
| `config/package-lists/rainos.list.chroot` | Gói bắt buộc |
| `config/hooks/normal/` | Đổi tên hệ điều hành, Plymouth, Calamares, dịch vụ |
| `config/includes.chroot/` | File được chép nguyên vào hệ thống |
| `branding/` | Ảnh splash cho menu boot |
| `site/` | Trang web dự án (GitHub Pages) |
| `packaging/` | Thông tin gói rainos-branding cho kho APT |
| `tests/` | Kiểm thử script (chạy `bash tests/test_live_account.sh`) |
| `tools/` | Sinh ảnh lúc build, đổi và kiểm tra phiên bản, kiểm tra cú pháp, cấu trúc file, bảng màu |
| `docs/` | INSTALL, RELEASE, ARCHITECTURE, TROUBLESHOOTING |
| `CONTRIBUTING.md` | Cách đóng góp và kiểm tra trước khi gửi |
| `.github/workflows/pages.yml` | Đăng trang web và kho APT lên GitHub Pages |

## Thử ISO

- Máy ảo: QEMU hoặc VirtualBox (bật EFI nếu muốn thử cài).
- Máy thật: ghi ra USB bằng Ventoy hoặc balenaEtcher.

## Trang web và kho cập nhật

1. Vào Settings -> Pages của repo, ở mục Source chọn **GitHub Actions**.
2. Vào Actions -> **Publish Rain OS site and repo** -> Run workflow.
3. Trang web nằm ở `https://<tên-github>.github.io/Rain-OS/`. Nếu repo không phải HCROBLOX/Rain-OS, sửa địa chỉ trong `config/includes.chroot/etc/apt/sources.list.d/rainos.sources`.
4. Kho cập nhật mặc định tắt trên máy cài Rain OS, người dùng bật trong "Kho cập nhật Rain OS".

Lưu ý: GitHub Releases giới hạn 2 GB mỗi file, nên khi bật `publish_release` workflow sẽ chia ISO thành nhiều phần (xem docs/RELEASE.md).

## Bảo mật và kiểm tra tải về

- Mỗi bản phát hành có file `.sha256` (cả ISO) và `.parts.sha256` (từng phần). Khi chủ dự án đã tạo khóa GPG, hai file này có thêm chữ ký `.asc`; kiểm tra bằng `gpg --verify`.
- Kho cập nhật Rain OS tắt sẵn. Khi bạn bật, Rain OS tải khóa ký và hiện dấu vân tay để đối chiếu.
- Dấu vân tay khóa ký chính thức: chưa công bố. Chủ dự án ghi vào đây sau khi tạo khóa (xem docs/RELEASE.md). Khi chưa có dòng này, đừng tin bất kỳ dấu vân tay nào được hiện ra.
