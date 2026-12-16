# Hướng dẫn cài Rain OS

## Chọn bản

- Rain OS full: đầy đủ Wine, LibreOffice, Thunderbird, VLC, game. ISO khoảng 2.8 GB.
- Rain OS lite: bỏ các phần nặng trên, nhẹ hơn nhiều, hợp máy yếu.

## Thử trên máy ảo (VirtualBox)

1. Tạo máy mới, loại Linux, Debian 64-bit.
2. Cấp từ 4 GB RAM, 30 GB ổ đĩa, bật EFI. Bản đầy đủ dùng KDE Plasma 6 nên cần nhiều RAM hơn trước.
3. Gắn file ISO vào ổ CD ảo và khởi động.
4. Phiên live vào thẳng desktop, không hỏi tài khoản hay mật khẩu. Bản cài vào ổ cứng dùng tên và mật khẩu bạn đặt trong trình cài đặt.

Nếu lag, tắt hiệu ứng trong Trung tâm Rain (mục Hiệu ứng đồ họa) hoặc chọn bản lite.

## Cài bằng USB

1. Ghi ISO ra USB từ 8 GB bằng Ventoy hoặc balenaEtcher.
2. Khởi động từ USB. Màn hình đen thì chọn "do hoa an toan" trong menu boot.
3. Bấm "Cài đặt Rain OS" và làm theo hướng dẫn. Cài thường mất 10 đến 30 phút, có thể chơi game trong Trung tâm Rain trong lúc chờ.

## Cài song song với Windows

1. Trong Windows, mở Disk Management, thu nhỏ ổ C lại ít nhất 40 GB để có vùng trống. Tắt Fast Startup và BitLocker trước.
2. Sao lưu dữ liệu quan trọng.
3. Khi Calamares hỏi phân vùng, chọn "Cài đặt song song" nếu có, hoặc "Phân vùng thủ công" và dùng vùng trống: một phân vùng ext4 gắn vào / và (với UEFI) dùng lại phân vùng EFI có sẵn gắn vào /boot/efi.
4. Không chọn "Xóa ổ đĩa" nếu bạn muốn giữ Windows.

## Dùng USB có lưu dữ liệu (persistence)

Muốn dùng Rain OS từ USB mà giữ file và cài đặt giữa các lần mở:

1. Ghi ISO ra USB, rồi tạo thêm một phân vùng ext4 trên phần trống của USB với nhãn (label) là persistence.
2. Gắn phân vùng đó, tạo file persistence.conf ở gốc với nội dung một dòng: / union
3. Khi khởi động, chọn mục "Rain OS (luu du lieu USB)" trong menu boot.

Cách này không dùng được nếu bạn ghi USB bằng công cụ ghi đè toàn bộ USB mà không chừa chỗ trống.

## Secure Boot

Nếu máy bật Secure Boot và USB không khởi động được, hãy tắt Secure Boot trong BIOS để chạy bản live. Bản đã cài bằng Calamares có shim và GRUB đã ký của Debian nên chạy được với Secure Boot. Chưa kiểm tra bản live trên máy bật Secure Boot.

## Máy chủ cập nhật chậm

Mở Trung tâm Rain, chọn "Máy chủ cập nhật". Công cụ đo thời gian đáp ứng của vài máy chủ (có máy chủ ở Việt Nam, Singapore, Nhật Bản) và để bạn chọn máy chủ nhanh nhất. Bản gốc được lưu thành debian.sources.rainos-backup.

## Câu hỏi thường gặp

Gặp sự cố khác (màn hình đen, kho cập nhật, điểm khôi phục, Secure Boot): xem docs/TROUBLESHOOTING.md.

Không thấy Firefox: mở terminal và chạy "which firefox-esr", rồi báo lỗi kèm kết quả.

Emoji xấu: Rain OS dùng phông Noto Color Emoji; nếu thiếu, chạy "fc-list | grep -i emoji".

Cập nhật: dùng mục Cập nhật trong Trung tâm Rain. Muốn nhận bản sửa lỗi của Rain OS, bật kho cập nhật Rain OS rồi cài rainos-tools.
