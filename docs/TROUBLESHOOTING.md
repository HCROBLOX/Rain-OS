# Khắc phục sự cố
## Menu Start, thanh tác vụ hoặc cửa sổ bị lỗi (8.0)

Mở Terminal (Ctrl+Alt+T) hoặc KRunner (Alt+Space):

- `rainos-safe on`: dùng thanh tác vụ gốc của KDE và tắt bo góc cửa sổ.
- `rainos-safe off`: trở lại giao diện Rain.
- `rainos-safe goc off`: chỉ tắt bo góc cửa sổ.

Theme Fluent gốc được lưu cạnh file đã sửa, đuôi `.rainos-orig`.


## Không vào được desktop hoặc màn hình đen

Ở menu boot chọn "Rain OS (do hoa an toan)" (thêm `nomodeset`). Trên máy ảo, bật EFI, cấp từ 4 GB RAM và bật tăng tốc đồ họa nếu có.

## Secure Boot

Bản live chưa được kiểm tra trên máy bật Secure Boot. Nếu USB không khởi động, tạm tắt Secure Boot trong BIOS. Bản đã cài bằng Calamares dùng shim và GRUB đã ký của Debian.

## Tài khoản và mật khẩu phiên live

Phiên live vào thẳng desktop, không hỏi tài khoản hay mật khẩu. Bên trong vẫn phải có một tài khoản hệ thống để chạy desktop, nhưng nó không có mật khẩu (dịch vụ `rainos-live-account` xóa mật khẩu mặc định của live-config trước khi màn hình đăng nhập chạy), tự đăng nhập, sudo không hỏi mật khẩu và không tự khóa màn hình. Tài khoản này chỉ có trong phiên live và bị xóa khỏi máy sau khi cài bằng Calamares.

Giới hạn cần biết: ai ngồi trước máy đang chạy phiên live đều có quyền quản trị. Bản live không cài dịch vụ SSH, nhưng vẫn không nên bật chia sẻ hay truy cập từ xa trong phiên này, và không nên dùng nó cho việc nhạy cảm trên mạng không tin cậy. Bản đã cài vào ổ cứng dùng tên và mật khẩu bạn đặt trong Calamares.

## Không bật được kho cập nhật Rain OS

`rainos-repo` chỉ bật kho khi tải được khóa ký. Lỗi "Không tải được khóa" nghĩa là máy chưa có mạng, hoặc kho chưa được ký (chủ dự án cần làm theo docs/RELEASE.md). Khi hộp thoại hiện dấu vân tay, hãy đối chiếu với dấu vân tay công bố trong README trước khi bấm tin khóa.

## Cập nhật lỗi hoặc muốn quay lại

Trong Trung tâm Rain có mục "Điểm khôi phục" (Timeshift). Khi có từ 30 gói trở lên cần cập nhật và Timeshift đã thiết lập, công cụ Cập nhật sẽ hỏi có tạo điểm khôi phục trước không. Nếu chưa thiết lập Timeshift, mở mục Điểm khôi phục một lần để chọn nơi lưu.

## Máy chủ cập nhật chậm

Mở Trung tâm Rain, chọn "Máy chủ cập nhật" để chọn máy chủ nhanh nhất. Bản gốc được lưu thành `debian.sources.rainos-backup`.

## Gõ tiếng Việt, phông, emoji

Gõ tiếng Việt dùng fcitx5 với Unikey (Telex hoặc VNI chọn ở mục "Kiểu gõ" trong Trung tâm Rain). Emoji xấu: chạy `fc-list | grep -i emoji` để kiểm tra phông Noto Color Emoji.

## Lag

Tắt hiệu ứng trong Trung tâm Rain (mục Hiệu ứng đồ họa) hoặc dùng bản lite.

## Card NVIDIA

Rain OS tự nhận card NVIDIA trên máy đã cài và gợi ý cài driver; hoặc dùng mục "Driver đồ họa" trong Trung tâm Rain.
