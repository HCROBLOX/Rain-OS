# Phát hành Rain OS

## 1. Tạo khóa GPG để ký kho APT (làm một lần, trên máy của bạn)

Khóa không được đặt mật khẩu, vì GitHub Actions ký tự động.

    gpg --batch --passphrase '' --quick-generate-key "Rain OS <noreply@users.noreply.github.com>" rsa4096 sign never
    gpg --armor --export-secret-keys "Rain OS" > rainos-private.asc

Mở nội dung rainos-private.asc, chép toàn bộ. Vào repo -> Settings -> Secrets and variables -> Actions -> New repository secret, tên là RAINOS_GPG_PRIVATE_KEY, dán nội dung vào. Sau đó xóa rainos-private.asc khỏi máy và không gửi cho ai (kể cả trong chat).

Chạy lại workflow "Publish Rain OS site and repo". Kho sẽ có InRelease, Release.gpg và rainos.asc (khóa công khai) tại https://hcroblox.github.io/Rain-OS/apt/

## 2. Đăng ISO lên GitHub Releases

Actions -> Build Rain OS -> Run workflow, tick "publish_release". Workflow chia ISO thành các phần 1900 MB và tạo release v4.4.1. Người dùng nối lại bằng:

    cat RainOS-4.4.1-amd64.iso.part* > RainOS-4.4.1-amd64.iso

## 3. Nâng phiên bản

Đổi số phiên bản ở: build.sh (VER), build.yml (tên artifact, tên file, VER trong bước Release), pages.yml (VER, hai chỗ), CHANGELOG.md, README.md, site/index.html.

## Quy tắc phiên bản

Mỗi bản cập nhật phải có số phiên bản mới và không được trùng bản cũ: sửa lỗi nhỏ tăng số cuối (ví dụ lên bản vá kế tiếp), thêm tính năng tăng số giữa (ví dụ lên bản tính năng kế tiếp), thay đổi lớn tăng số đầu. Ghi mục mới ở đầu CHANGELOG.md rồi chạy "bash tools/check_version.sh" để chắc mọi nơi đều dùng cùng một số.
