# Phát hành Rain OS

## 1. Tạo khóa GPG để ký kho APT (làm một lần, trên máy của bạn)

Khóa không được đặt mật khẩu, vì GitHub Actions ký tự động. Cách nhanh nhất: `bash tools/make_signing_key.sh` (tạo khóa trong thư mục tạm, in dấu vân tay để ghi vào README). Hoặc làm tay bằng hai lệnh dưới đây.

    gpg --batch --passphrase '' --quick-generate-key "Rain OS <noreply@users.noreply.github.com>" rsa4096 sign never
    gpg --armor --export-secret-keys "Rain OS" > rainos-private.asc

Mở nội dung rainos-private.asc, chép toàn bộ. Vào repo -> Settings -> Secrets and variables -> Actions -> New repository secret, tên là RAINOS_GPG_PRIVATE_KEY, dán nội dung vào. Sau đó xóa rainos-private.asc khỏi máy và không gửi cho ai (kể cả trong chat).

Chạy lại workflow "Publish Rain OS site and repo". Kho sẽ có InRelease, Release.gpg và rainos.asc (khóa công khai) tại https://hcroblox.github.io/Rain-OS/apt/

## 2. Đăng ISO lên GitHub Releases

Actions -> Build Rain OS -> Run workflow, tick "publish_release". Workflow chia ISO thành các phần 1900 MB và tạo release v6.3.2. Người dùng nối lại bằng:

    cat RainOS-6.3.2-amd64.iso.part* > RainOS-6.3.2-amd64.iso

## 3. Nâng phiên bản

Đổi số phiên bản ở: build.sh (VER), build.yml (tên artifact, tên file, VER trong bước Release), pages.yml (VER, hai chỗ), CHANGELOG.md, README.md, site/index.html.

## Quy tắc phiên bản

Mỗi bản cập nhật phải có số phiên bản mới và không được trùng bản cũ: sửa lỗi nhỏ tăng số cuối (ví dụ lên bản vá kế tiếp), thêm tính năng tăng số giữa (ví dụ lên bản tính năng kế tiếp), thay đổi lớn tăng số đầu. Ghi mục mới ở đầu CHANGELOG.md rồi chạy "bash tools/check_version.sh" để chắc mọi nơi đều dùng cùng một số.

## Kho APT bắt buộc có chữ ký

Trên máy người dùng, `rainos.sources` dùng `Signed-By: /usr/share/keyrings/rainos.gpg` và không còn `Trusted: yes`. Hệ quả:

- Chưa làm bước 1 (chưa có khóa) thì kho không có `rainos.gpg`, công cụ "Kho cập nhật Rain OS" báo lỗi và không bật kho. Đây là chủ ý.
- Khi build ISO, `build.sh` tự tải `rainos.gpg` từ kho (nếu đã ký) và đưa vào `usr/share/keyrings/`. Muốn ghim khóa cố định, đặt file `rainos.gpg` vào `config/includes.chroot/usr/share/keyrings/rainos.gpg` trong repo, `build.sh` sẽ dùng file đó và không tải.
- Nếu đổi khóa ký, máy đã cài khóa cũ cần được cập nhật khóa mới (xóa `/usr/share/keyrings/rainos.gpg` rồi bật lại kho).

## Công bố dấu vân tay

Sau khi tạo khóa, lấy dấu vân tay và ghi vào mục "Bảo mật và kiểm tra tải về" của README.md, để người dùng đối chiếu với hộp thoại khi bật kho:

    gpg --show-keys --with-colons rainos-public.asc | awk -F: '/^fpr/ {print $10; exit}'

## Chữ ký cho ISO

Khi `publish_release` bật và đã có secret `RAINOS_GPG_PRIVATE_KEY`, workflow ký hai file mã băm (`.sha256` và `.parts.sha256`) bằng cùng khóa, thành các file `.asc` trên trang Releases. Không có khóa thì release chỉ có mã băm và ghi rõ là chưa ký. Boot test QEMU phải qua thì mới đăng release.

## Build cả hai bản và ghim gói (tùy chọn)

Trong Run workflow, chọn `edition = both` để build full và lite song song. Ô `snapshot` (thử nghiệm) nhận dạng `YYYYMMDDTHHMMSSZ` để ghim gói theo snapshot.debian.org; để trống thì dùng kho Debian hiện tại. Bản ghim không nhận cập nhật bảo mật từ kho security, nên chỉ dùng khi cần build lặp lại được.
