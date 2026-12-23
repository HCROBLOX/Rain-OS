# Bảo trì

## Phát hành
1. Đẩy lên main: gói vào kênh thử (`apt-testing`).
2. Dùng kênh thử ít nhất một tuần, chạy `rainos-doctor`, không còn lỗi.
3. Gắn tag, ghi tag vào file `STABLE`, đẩy lên: kênh ổn định cập nhật.

## Phần tự viết và phương án thay
Không gỡ phần nào khi nó còn chạy tốt. Khi KDE đổi làm nó hỏng và sửa tốn hơn dùng đồ có sẵn:

| Phần | Phương án của KDE |
|---|---|
| Menu Start (`org.rainos.start`) | Kickoff |
| Trung tâm điều khiển (`org.rainos.control`) | Khay hệ thống |
| Vá Kvantum, nền bảng nổi | Theme Fluent gốc (`.rainos-orig`) |
| KDE-Rounded-Corners | Góc mặc định của KWin |
