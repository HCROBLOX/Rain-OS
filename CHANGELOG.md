# Lịch sử phiên bản

## 8.0.0

"Kính Mưa".

- Menu Start riêng (org.rainos.start): tìm ứng dụng, ô ghim, nút nguồn; lỗi nạp thì dùng menu KDE
- Trung tâm điều khiển (Meta+N): Wi-Fi, âm lượng, thông báo, lịch
- Thanh tác vụ kiểu đảo, chấm sáng dưới ứng dụng đang mở; thời tiết và lịch âm chuyển vào Widgets
- Bo góc cửa sổ 12px (KDE-Rounded-Corners v0.10.0, biên dịch lúc build), nút ứng dụng KDE 8px, bảng nổi 16px; mức Nhẹ tắt bo góc cửa sổ
- Đăng nhập và khóa màn hình dùng chung nền không logo
- Máy ảo tự chọn mức Nhẹ
- Thêm `rainos-measure` để đo RAM và CPU lúc rảnh
- Bố cục mới chỉ áp cho người dùng mới
- Sửa: app mở từ menu Start không mở lại được khi còn đang chạy; thanh âm lượng và công tắc Wi-Fi không cập nhật; loa tắt tiếng vẫn hiện đang bật; mất nút Wi-Fi nếu trung tâm điều khiển không nạp được
- Thêm `rainos-safe` (đường lui về thanh tác vụ KDE, bật/tắt bo góc)
- Build dừng nếu không biên dịch được hiệu ứng bo góc; ghi thêm `build-packages.txt`; lưu bản gốc của theme bị sửa
- `rainos-doctor`: nạp thử widget, kiểm tra bo góc, gói nhật ký vào một file; CI chạy trong QEMU và báo lỗi
- Tự lùi khi Plasma sập nhiều lần hoặc hiệu ứng bo góc không nạp được
- Kho cập nhật có kênh thử và kênh ổn định (file `STABLE`, `rainos-repo kenh on-dinh|thu`)
- Đã build ISO và chạy trên máy ảo (trước các bản sửa trên), chưa chạy trên máy thật

## 7.3.0

Đồng bộ và gọn giao diện.

- Mọi cửa sổ Rain OS dùng chung `ui.css`; có chế độ sáng, đổi theo bảng màu KDE
- Bộ biểu tượng riêng cùng một kiểu cho công cụ Rain OS
- Dời chữ HCROBLOX trên ảnh nền sang góc phải trên
- Cửa sổ tự thu cho vừa màn hình; màn hình hẹp dùng thanh tác vụ ít mục hơn (khi tạo bố cục)
- Chỉ còn một menu Start (menu KDE); bỏ menu kiểu Windows 11 thử nghiệm và menu Start (Rain)
- Mức hiệu năng chỉnh ở Trung tâm Rain; bỏ các nút "Hiệu ứng" trùng lặp
- Thiết lập lần đầu gộp thành một cửa sổ từng bước
- Giọt nước ở nút Start, màn khởi động, đăng nhập
- Viền sáng kiểu kính, ô biểu tượng đồng kiểu, thư mục và thùng rác mới, phông Inter
- Ảnh nền sáng và chiều tối theo giờ (chế độ Tự động), âm thanh giọt nước
- Chưa kiểm tra trên Plasma thật

## 7.2.0

Bản sửa lỗi và giao diện.

- Đổi sáng tối hoặc kiểu giao diện không còn ghi đè mức hiệu năng Nhẹ/Vừa
- Bỏ thanh lệnh Dolphin chưa kiểm chứng (thay cả file giao diện, có thể mất menu)
- Cài đặt pet báo rõ khi pet đang ẩn; menu Start (Rain) tự đóng khi bấm ra ngoài
- Cửa sổ Máy tính, Máy nặng vì đâu và các công cụ mới dùng chung một giao diện
- Gói cập nhật có thêm plasmoid; thêm kiểm thử cho mức hiệu năng
- Chưa kiểm tra trên Plasma thật

## 7.1.0

- Bảng thông báo và lịch (Meta+N), cạnh đồng hồ
- Meta+E mở "Máy tính"; Dolphin có thanh lệnh (chỉ tài khoản mới)
- Dọn dẹp ổ đĩa, trang Cập nhật, liên kết điện thoại (thêm gói kdeconnect), phiên tập trung, hướng dẫn chuyển từ Windows
- Menu "Start (Rain)": ghim, đề xuất, nút nguồn (tùy chọn, không thay menu mặc định)
- Chưa kiểm tra trên Plasma thật

## 7.0.0

- Bỏ hoàn toàn mưa: ảnh nền tĩnh, màn hình đăng nhập, Rain Pet, bỏ "Màn hình mưa" (game Rain Catch vẫn giữ)
- Rain Pet vẽ nhanh hơn, chạy chậm lại khi đứng yên, ngồi yên khi dùng pin
- Cài đặt nhanh chạy lệnh ở luồng nền
- Mức hiệu năng Nhẹ/Vừa/Đẹp (`rainos-perf`), chế độ Chơi game (bật tay), trang "Máy đang nặng vì đâu"
- Chưa kiểm tra trên Plasma thật

## 6.9.2

- Rain Pet bật sẵn cho mọi người, có skin mặc định, cỡ nhỏ, đứng trên thanh tác vụ cùng bạn Giọt. Tắt trong hộp Cài đặt của pet
- Chưa kiểm tra trên Plasma thật

## 6.9.1

- Rain Pet: báo lỗi khi skin không hợp lệ; lưu cài đặt an toàn; chat nhận đúng từ; nhấp đúp xoay không bị cắt ngang
- Thiết lập lần đầu vẫn chạy khi mất mạng, Flathub được thêm ở lần đăng nhập sau
- Chưa kiểm tra trên Plasma thật

## 6.9.0

- Rain Pet: nhân vật 3D từ skin Minecraft, mở trong Trung tâm Rain
- Thêm lối tắt trên màn hình nền: Trình duyệt, Tệp, Cửa hàng, Ảnh, Máy tính bỏ túi, Ghi chú (biểu tượng theo bộ Fluent)
- Chưa kiểm tra trên Plasma thật

## 6.8.0

- Kiểu Windows 11: biểu tượng màn hình nền xếp thành cột từ góc trên bên trái, chữ tối đa hai dòng. Máy đang dùng: chọn lại Kiểu giao diện Windows 11 để áp dụng
- Chưa kiểm tra trên Plasma thật

## 6.7.1

Bản vá lỗi.

- Xóa đoạn thừa trong hook phông 9090 gây lỗi "not found" lúc build
- Trang kho chỉ tự đăng khi đổi `VERSION`
- Gói cập nhật có thêm ảnh nền mưa, con trỏ Rain Fish, màn hình đăng nhập và các mục menu; bật kho thì được mời cài ba gói Rain OS (trước đây không có bước nào cài chúng)
- Đổi kiểu giao diện không còn làm mất lựa chọn menu Start Windows 11
- Trang Cài đặt đọc được danh sách mục kể cả khi dòng có thụt đầu

## 6.7.0

- Thử nghiệm: menu Start kiểu Windows 11 (Menu 11 Next, GPL-2.0+), bật trong Cài đặt, Cá nhân hóa, Kiểu menu Start. Chưa đặt mặc định vì bản gốc yêu cầu Plasma 6.5 còn Debian 13 dùng Plasma 6.3
- Cửa sổ Máy tính: ổ đĩa kèm thanh dung lượng
- Menu chuột phải của Dolphin gọn hơn
- Thiết lập lần đầu trên máy đã cài: sáng tối, kiểu gõ, ứng dụng
- Âm thanh Modern Minimal UI của cadecomposer (CC BY-SA 4.0, https://github.com/cadecomposer/modern-minimal-ui-sounds)
- Chưa kiểm tra trên Plasma thật

## 6.6.0

- Trang Cài đặt đổi sang kiểu Windows 11: tài khoản, ô tìm kiếm và danh sách mục ở bên trái; tiêu đề lớn và các thẻ bo góc ở bên phải
- Chưa kiểm tra trên Plasma thật

## 6.5.0

Cài đặt và màn hình nền kiểu Windows.

- Công cụ mới `rainos-settings` (Meta+I, menu Meta+X): trang cài đặt chia 13 mục, có ô tìm kiếm gõ không dấu. Chỉ hiện mục mà KDE đang cài thật sự có (`kcmshell6 --list`)
- Lối tắt trên màn hình nền: Bảng tính, Văn bản, Trình chiếu (LibreOffice, bản full), Đọc PDF (Okular), Unikey, Cài đặt
- Thêm gói tùy chọn `okular`
- Chưa kiểm tra trên Plasma thật: cần build ISO và xem thử

## 6.4.1

Làm theo danh sách kiểm tra sau bản 6.4.0: bắt lỗi giao diện sớm bằng CI, mưa nhẹ hơn trên máy yếu, bổ sung con trỏ.

- CI kiểm tra giao diện: `tools/check_qml.sh` chạy `qmllint` trên mọi file QML và chặn lỗi cú pháp thật (đã thử cố ý làm hỏng một file để chắc là bắt được). Các cảnh báo về module `org.kde.*` bị bỏ qua có chủ ý vì máy CI không có Plasma, việc nạp được trong Plasma thật do boot test QEMU kiểm. `tools/check_cursors.py` kiểm đủ con trỏ, đủ cỡ và đối chiếu tên dạng mã hash với bộ Breeze
- Tên hiệu ứng KWin không còn đặt theo trí nhớ: công cụ mới `rainos-kwin-effect` đổi tên ngắn (scale, fade...) thành id thật theo KWin đang cài (hiệu ứng viết bằng script có id dạng `kwin4_effect_<tên>`), hiệu ứng nào KWin không có thì bỏ qua và báo thay vì ghi khóa vô nghĩa. `rainos-theme --check-effects` liệt kê kết quả; hook mới `9066-rainos-verify-ui` chạy nó (và kiểm gói ảnh nền bằng `kpackagetool6`) lúc build trong chroot, nơi có KWin thật, rồi in cảnh báo vào nhật ký build. `tests/test_kwin_effect.sh` kiểm thử bộ dò bằng cây thư mục giả
- Boot test QEMU kiểm chặt hơn: `rainos-firstrun` báo plugin ảnh nền đang dùng và số dòng lỗi QML ra cổng serial; CI đòi plugin là `org.rainos.rain`, không có lỗi QML, và hai ảnh chụp cách nhau 4 giây phải khác nhau (mưa thật sự đang rơi, không rơi về nền tĩnh hay đen). Số điểm ảnh đổi được lưu trong `rain-motion.txt`
- Máy yếu: `rainos-gpu-check` nhận ra máy vẽ bằng CPU (không có nút render DRM, hoặc Mesa dùng llvmpipe/softpipe) và tự hạ mưa xuống mức Nhẹ, tắt giọt đọng, một lần, kể cả phiên live. Không làm gì nếu người dùng đã tự chỉnh mưa
- Ảnh nền mưa tự dừng khi có cửa sổ phóng to (không thu nhỏ) trên màn hình ảo hiện tại, có thể tắt trong cài đặt ảnh nền ("Dừng mưa khi cửa sổ phóng to che màn hình"). Phần dò cửa sổ nằm trong `CoverWatcher.qml`, nạp riêng bằng Loader nên nếu thuộc tính nào không khớp bản Plasma thì chỉ mất tính năng này, mưa vẫn rơi. Có cửa sổ phóng to ở bất kỳ màn hình nào thì mưa dừng ở mọi màn hình
- Công tắc mưa nhanh: nút "Bật/tắt mưa" trong Trung tâm Rain. `rainos-wallpaper` có thêm `level off|1|2|3` và `toggle`, nhớ lựa chọn trong `~/.config/rainos-rain`; đổi ảnh hay đổi giao diện không làm mất lựa chọn đó
- Con trỏ: thêm `copy`, `zoom-in`, `zoom-out` (con trỏ hiện có kèm dấu + hoặc -) và cỡ 128 cho màn 4K. Sửa tên dạng mã hash chép nhầm trong hook: tên "kéo thả liên kết" sai một chuỗi, và một tên của con trỏ "di chuyển" bị gán nhầm cho con trỏ chéo "/". Chỉ giữ các tên đã đối chiếu được với Breeze, bỏ các tên cũ không kiểm chứng được (có thể làm GTK2 hay Firefox cũ mất con trỏ chéo/ngang dạng tên cũ, các tên chuẩn như `nesw-resize` vẫn có). `tools/make_cursors.py` đã bỏ `getdata` của Pillow và đóng file GIF đúng cách
- Một nguồn cho layout thanh tác vụ: file layout trong look-and-feel nay sinh từ `layouts/win11.js` cộng `tools/layout_wallpaper.js` bằng `tools/sync_layouts.sh` (CI chạy `--check`)
- Thanh tác vụ: ngoài `opacityMode`, layout còn ghi thẳng khóa `panelOpacity` của panel làm dự phòng, chưa kiểm tra trên Plasma thật
- Màn hình đăng nhập SDDM dùng cùng ảnh `rain-os.png` với desktop
- Chưa làm: plasmoid thanh tác vụ riêng (phóng to khi rê chuột, vạch báo ứng dụng đang mở), ảnh nền độ phân giải cao hơn 1672x941 và bản bỏ dòng chữ ký (cần ảnh gốc từ tác giả, phóng to bằng phần mềm không thêm được chi tiết). Chưa kiểm tra trên Plasma thật: tên khóa `panelOpacity`, các thuộc tính `filterMinimized` và `filterNotMaximized` của `TasksModel`

## 6.4.0

Giao diện sinh động hơn: ảnh nền Rain OS có mưa rơi, con trỏ cá xanh, nhiều animation kiểu Windows và thanh tác vụ nổi.

- Ảnh nền mặc định mới `rain-os.png` (logo Rain OS, tông xanh). Dùng cho màn hình chính, màn hình khóa, cả hai kiểu giao diện và cả hai chế độ sáng/tối. Màn hình đăng nhập SDDM vẫn giữ ảnh cũ
- Plugin ảnh nền Plasma mới `org.rainos.rain` (`usr/share/plasma/wallpapers/org.rainos.rain`): mưa rơi, gợn nước loe ra ở nửa dưới và giọt nước đọng, trượt trên kính. Viết thuần QML (Rectangle và animation chạy trên GPU, không dùng Canvas). Cài đặt gồm bật/tắt mưa, mức mưa (nhẹ, vừa, nặng), bật/tắt giọt nước và chọn ảnh. Tự dừng khi tắt hiệu ứng trong Trung tâm Rain
- Công cụ mới `rainos-wallpaper rain|image <ảnh>` đặt ảnh nền kèm hoặc không kèm mưa; `rainos-theme` và `rainos-wallpaper-picker` dùng công cụ này nên đổi giao diện không làm mất hiệu ứng mưa. Picker có thêm mục "Rain OS có mưa rơi" và "Rain OS (ảnh tĩnh)"
- Con trỏ chuột Rain Fish (14 con trỏ từ bộ ảnh Rain_Fish_Cursor), là con trỏ mặc định của Plasma, GTK/Xwayland và SDDM, cỡ mặc định 32. Con trỏ chờ (đồng hồ cát) và đang làm việc (mũi tên kèm bong bóng cá) có hoạt ảnh. `tools/make_cursors.py` sinh bộ Xcursor từ `assets/cursors/` (không cần xcursorgen); hook `9062-rainos-cursors` tạo các tên phụ và đặt làm mặc định. Ảnh nguồn chỉ có một hướng chéo nên con trỏ chéo "/" là ảnh chéo thứ hai lật ngang
- Animation kiểu Windows (đặt trong `rainos-theme`): cửa sổ mở/đóng phóng nhỏ-to (Scale thay Fade), phóng to/thu nhỏ, trượt khi đổi màn hình ảo, menu hiện mờ/trượt, tổng quan cửa sổ và màn hình ảo, gợi ý thả cửa sổ vào cạnh (Snap), làm mờ cửa sổ cha khi có hộp thoại, phóng đại (Meta + =), tìm con trỏ chuột
- Thanh tác vụ Windows 11: nổi cách mép dưới và bo góc, cao 52, nền trong mờ, biểu tượng thưa hơn, gộp cửa sổ cùng ứng dụng, bấm biểu tượng loa để tắt tiếng. Phần nền trong mờ dùng thuộc tính `opacityMode` của Plasma, chưa kiểm tra trên bản Plasma thật; nếu bản Plasma không có thuộc tính này thì thanh vẫn hiện bình thường
- Chưa kiểm tra trên máy thật: mọi thay đổi giao diện trong bản này chưa được chạy thử trong Plasma, cần build ISO và xem thử

## 6.3.1

Phiên live không còn tài khoản hay mật khẩu mặc định, CI kiểm tra thật việc vào desktop, giao diện sát Windows 11 và macOS hơn.

- Phiên live vào thẳng desktop, không hỏi tài khoản hay mật khẩu. Dịch vụ mới `rainos-live-account` (chỉ chạy khi boot live, trước SDDM) xóa mật khẩu mặc định của live-config, bật tự đăng nhập, cho sudo không hỏi mật khẩu và tắt tự khóa màn hình. Hộp thoại đặt mật khẩu và mật khẩu ngẫu nhiên của 6.3.0 đã bỏ khỏi `rainos-firstrun`. Tài khoản hệ thống của phiên live vẫn tồn tại bên trong (cần để chạy desktop) nhưng không có mật khẩu và Calamares xóa nó sau khi cài. Cập nhật README, INSTALL, TROUBLESHOOTING và trang web
- Boot test QEMU kiểm tra thật việc tự đăng nhập: `rainos-firstrun` ghi `RAINOS_LIVE_DESKTOP_OK` ra cổng serial (chỉ trên máy ảo), CI chờ tối đa 15 phút và báo lỗi nếu không thấy; `serial.log` được lưu trong Artifacts
- Workflow build có lựa chọn `both` để build song song bản full và lite (artifact có đuôi `-full` / `-lite`)
- Tùy chọn thử nghiệm `snapshot` (và biến `SNAPSHOT` cho build.sh) để ghim gói theo snapshot.debian.org; mặc định tắt
- CI chặn khi còn màu ngoài bảng (`check_palette.py --strict`); 13 màu đang dùng đã được thêm vào `palette.conf`
- Thư mục `tests/` mới: `tests/test_live_account.sh` kiểm thử `rainos-live-account` bằng lệnh giả; CI chạy mọi `tests/test_*.sh`
- Công cụ mới `tools/make_signing_key.sh` tạo khóa GPG ký kho và release trong thư mục tạm, in dấu vân tay để ghi vào README
- Giao diện Windows 11: bỏ nút menu bên trái thanh tiêu đề (chỉ còn thu nhỏ, phóng to, đóng bên phải), thanh tác vụ một hàng và luôn hiện, hiệu ứng thu nhỏ kiểu co lại
- Giao diện macOS: đồng hồ kiểu thanh menu macOS ("Th 4 16 thg 12 10:20"), dock có vạch ngăn và Thùng rác, thêm Cài đặt vào dock, hiệu ứng thu nhỏ kiểu đèn thần (Magic Lamp)
- Cả hai kiểu bật làm mờ nền (blur) của KWin khi đổi giao diện
- Chưa làm trong bản này: ShellCheck vẫn chưa chặn merge (chưa có lần chạy sạch), tách `rainos-center`, thêm tiếng Anh cho mọi công cụ, kiểm thử Secure Boot và card đồ họa thật, ảnh chụp màn hình thật

## 6.3.0

Bản tăng cường bảo mật và nền tảng bảo trì.

- Kho cập nhật bắt buộc có chữ ký: `rainos.sources` bỏ `Trusted: yes`, dùng `Signed-By: /usr/share/keyrings/rainos.gpg`. Công cụ rainos-repo tải khóa từ kho, hiện dấu vân tay để người dùng đối chiếu rồi mới cài khóa và bật kho; không tải được khóa (kho chưa ký) thì không bật. build.sh đưa khóa công khai vào ISO nếu có (file trong repo hoặc tải từ kho, lỗi thì bỏ qua)
- Phiên live không còn mật khẩu mặc định cố định: bấm Hủy ở hộp thoại đặt mật khẩu thì rainos-firstrun tạo mật khẩu ngẫu nhiên 10 ký tự và hiện trên màn hình. Giới hạn: trong vài giây trước khi hộp thoại hiện, live-config vẫn dùng mật khẩu mặc định của nó (ghi trong docs/TROUBLESHOOTING.md)
- Phát hành: tạo `.parts.sha256` (mã băm từng phần), ký GPG `.sha256` và `.parts.sha256` khi có khóa, ghi rõ trong ghi chú release nếu chưa ký. Boot test QEMU nay bắt buộc phải qua khi bật `publish_release` (trước đây luôn bỏ qua lỗi); bước tải artifact luôn chạy để xem được ảnh chụp khi boot lỗi
- rainos-update hỏi tạo điểm khôi phục Timeshift trước khi cập nhật khi có từ 30 gói trở lên và Timeshift đã thiết lập
- Sửa lỗi rainos-update: dòng pkill tự khớp chính dòng lệnh của shell chứa nó nên giết shell, làm cửa sổ cập nhật đóng ngay mà không chờ Enter
- Gom số phiên bản về file `VERSION`. Công cụ mới `tools/set_version.sh X.Y.Z` đổi mọi nơi trong `tools/version_files.txt`; check_version.sh kiểm tra thêm VERSION và các file metadata.json của Plasma
- CI mới: tools/check_files.py (file .desktop, JSON, shebang và quyền thực thi, lệnh rainos-* được nhắc có thật), tools/check_palette.py (báo cáo màu ngoài bảng), ShellCheck mức lỗi (chưa chặn merge)
- Bảng màu chung `usr/share/rainos/palette.conf`. Mới là danh sách chuẩn và công cụ kiểm tra: các màu nằm ngoài bảng (13 màu khi viết bản này) chưa được thay
- Tài liệu: CONTRIBUTING.md, docs/ARCHITECTURE.md, docs/TROUBLESHOOTING.md; README thêm mục Bảo mật; RELEASE.md thêm phần chữ ký và dấu vân tay
- Thêm gói gnupg vào danh sách gói bắt buộc

## 6.2.0

Giống Windows 11 hơn, đợt hai.

- Bảng Widgets (Meta+W hoặc nút Widgets cạnh Task View): đồng hồ và lịch âm, thời tiết 3 ngày tới (dùng rainos-weather), CPU, RAM, ổ đĩa và pin, ghi chú nhanh lưu ở ~/.config/rainos-notes.txt. Bấm ra ngoài hoặc Esc để đóng
- Bố cục cửa sổ (Meta+Z, hoặc dòng Bố cục cửa sổ trong menu Meta+X) như Snap Layouts: 8 bố cục (hai nửa, 2/3 và 1/3, 1/3 và 2/3, ba cột, giữa lớn, bốn góc, trái và hai ô phải, phóng to). Rê chuột sáng ô, bấm ô để xếp cửa sổ đang dùng. Xếp bằng kịch bản KWin tạm, lỗi thì dùng phím xếp nhanh cho nửa và góc. KDE không cho bắt việc rê chuột lên nút phóng to nên chưa có popup ở nút đó
- Meta+W không còn là Overview (Overview vẫn ở Meta+Tab); Meta+Z không còn mở trình sửa ô xếp (vẫn ở Meta+T)

## 6.1.0

Giống Windows 11 hơn.

- Thanh tác vụ có thêm nút Tìm kiếm và Task View ngay cạnh nút Start, đúng thứ tự của Windows 11 (Start, Tìm kiếm, Task View, ứng dụng ghim). Tìm kiếm mở KRunner, Task View mở Overview của KWin
- Ảnh nền mặc định mới Rain Bloom (hoa mờ nhiều lớp, có bản tối và sáng), dùng cho desktop, màn hình khóa và màn hình đăng nhập. Kiểu Windows 11 tự đổi Bloom tối hoặc sáng theo chế độ màu, kiểu macOS vẫn giữ ảnh gợn sóng. Các ảnh nền cũ vẫn có trong công cụ chọn ảnh nền
- Phím tắt mới: Meta+S (Tìm kiếm), Meta+X (menu nhanh: Cài đặt, Trình quản lý tác vụ, Terminal, khóa, đăng xuất, khởi động lại, tắt máy), Meta+Z (bố cục cửa sổ, mở trình sửa ô xếp của KWin). Bấm riêng phím Windows (Meta) mở Start
- Nhấp đúp để mở tệp và thư mục như Windows (KDE mặc định là nhấp một lần)
- Sửa lỗi hook phông 9090: trước đây ghi đè cả /etc/xdg/kdeglobals nên mất màu, biểu tượng và kiểu widget Fluent do hook 9060 vừa đặt. Nay chỉ ghi các khóa của mình, giữ phần còn lại
- Công cụ tools/make_bloom.py sinh ảnh nền Bloom lúc build, build.sh kiểm tra thêm ảnh Bloom và ba công cụ mới trong build-report.txt

## 6.0.0

Bản nâng cấp giao diện.

- Trung tâm Rain thiết kế lại: lời chào theo giờ, ô tìm kiếm (Ctrl+F, gõ không dấu vẫn tìm được), thanh bên có biểu tượng, ô ứng dụng dạng thẻ kính, nút Cài đặt Rain OS nổi bật trong phiên live
- Nút đổi nhanh ngay trong Trung tâm Rain: kiểu Windows 11 hoặc macOS, màu Tối, Sáng hoặc Tự động, bật tắt hiệu ứng
- Màn hình đăng nhập mới: thẻ kính mờ, ảnh đại diện chuyển sắc, mưa rơi nhẹ (tắt bằng rain=false trong theme.conf), hiện dần khi vào, báo trạng thái đang đăng nhập
- Màn hình khởi động: nền xanh đêm chuyển sắc, logo và vòng chấm hiện dần
- Menu GRUB: thanh chọn bo tròn, tiêu đề Rain OS, thanh đếm giờ mảnh hơn
- Lịch âm trên panel: ô ngày bo tròn, hôm nay nổi bật, Chủ nhật màu đỏ nhạt, ngày mùng một âm lịch có viền
- Hai ảnh nền mới: Cực quang mưa (rain-aurora) và Hoàng hôn mưa (rain-dusk), có trong công cụ chọn ảnh nền
- Terminal tông xanh đêm mới, mờ nhẹ, con trỏ dạng thanh
- Công cụ tools/make_ui_assets.py sinh ảnh nền và hình cho GRUB lúc build
- check_version.sh nhận ra mọi phiên bản cũ ghi trong CHANGELOG

Giống Windows 11 hơn:

- Thanh tác vụ dính sát đáy (không còn nổi), đồng hồ hai dòng: giờ ở trên, ngày dd/MM/yyyy ở dưới
- Widget thời tiết bên trái thanh tác vụ (rainos-weather, dữ liệu Open-Meteo, 9 thành phố Việt Nam, chọn trong widget hoặc Trung tâm Rain). Widget chỉ gửi toạ độ thành phố ra ngoài, lưu đệm 30 phút và dùng lại dữ liệu cũ khi mất mạng
- Menu Start ghim 18 ứng dụng dạng lưới
- Cài đặt nhanh (Meta+A): Wi-Fi, Bluetooth, chế độ máy bay, ánh sáng đêm, tối/sáng, hiệu ứng, tiết kiệm pin, thanh âm lượng và độ sáng
- Phím tắt: Meta+Tab mở Overview (giống Task View), Meta+R chạy lệnh, Meta+A Cài đặt nhanh. Meta+E, Meta+I, Meta+Shift+S, Ctrl+Shift+Esc giữ nguyên, Meta+D, Meta+L, Meta+V, Meta+mũi tên là mặc định của KDE
- Alt+Tab dạng lưới hình thu nhỏ, độ mờ cửa sổ (blur) chỉnh lại nhẹ hơn
- Con trỏ chuột kiểu Windows (Bibata Modern Ice nếu có, không thì Breeze) cho kiểu Windows 11
- Phông: ứng dụng Windows hỏi Segoe UI sẽ nhận Inter, Segoe UI Emoji nhận Noto Color Emoji
- Dolphin gần File Explorer: mặc định xem dạng chi tiết, không chỉnh sửa đường dẫn, ẩn thanh menu

## 5.4.0

- Lịch tháng có ngày âm khi bấm vào ô âm lịch trên panel
- Nút hiện desktop, biểu tượng Máy tính và Thùng rác ngoài desktop
- Chế độ tự đổi sáng (6h-18h) và tối
- Trình cài đặt có 3 slide giới thiệu trên nền gợn sóng
- Bản lite tắt lập chỉ mục tệp
- GitHub Actions tự kiểm tra cú pháp và phiên bản khi đẩy code

## 5.3.0

- Màn hình đăng nhập mới (theme SDDM rainos): đồng hồ lớn, ảnh đại diện tròn, báo sai mật khẩu và Caps Lock

## 5.2.0

- Màn hình khởi động kiểu Windows: nền đen, logo, vòng chấm xoay (cả máy đã cài)
- Hình nền gợn mưa mới (2560x1440), tự đổi theo chế độ sáng và tối

## 5.1.0

- Viền cửa sổ Aurorae và Kvantum của Fluent/WhiteSur, nút cửa sổ đúng phía theo từng kiểu
- Chế độ sáng và tối (rainos-theme), ảnh nền màn hình khóa Rain OS
- Menu Start ghim sẵn ứng dụng dạng lưới, hiệu ứng nhanh hơn, bản lite tắt blur
- Phiên Wayland mặc định trên máy thật, X11 trên máy ảo và chế độ đồ họa an toàn
- Trung tâm Rain có thanh bên
- Sửa lịch âm trên panel bằng widget riêng, sửa nút hiệu ứng cho Wayland
- Ghim commit theme, hỗ trợ Signed-By cho kho APT, pages.yml tự chạy khi sửa công cụ

## 5.0.0

- Đổi giao diện từ XFCE sang KDE Plasma 6 (SDDM, Dolphin, Konsole, Discover), mặc định phiên Plasma X11 cho tương thích máy ảo và card cũ
- Hai kiểu giao diện: Windows 11 (thanh tác vụ giữa, mặc định) và macOS (menu trên, dock nổi dưới), đổi trong Trung tâm Rain bằng nút Kiểu giao diện (thay kiểu cổ điển)
- Theme Fluent (Windows 11) và WhiteSur (macOS) tải lúc build, nếu không tải được vẫn dùng Breeze Dark. Hook cũ gọi install.sh bằng sh nên theme Fluent GTK có thể chưa từng cài được, nay dùng bash
- Gói Look-and-Feel org.rainos.desktop đặt bố cục, ảnh nền và màu mặc định cho người dùng mới
- Konsole tông xanh đêm, phím tắt Windows (Meta+E, Ctrl+Shift+Esc, Meta+Shift+S) qua kglobalshortcutsrc
- Bỏ Màn hình mưa tự bật khi rảnh (cần xautolock của X11 thuần), nút Màn hình mưa trong Trung tâm Rain vẫn còn
- Lịch âm dùng widget Command Output của Plasma (rainos-lunar --plain)
- Bản lite vẫn dùng chung KDE nên nhẹ hơn bản đầy đủ nhưng nặng hơn XFCE trước đây

## 4.7.1

- Phiên live cho người dùng tự đặt mật khẩu ở lần vào desktop đầu tiên, không còn bắt buộc dùng rain/live (bấm Hủy vẫn dùng mật khẩu mặc định live)

## 4.7.0

- Đổi phông giao diện mặc định sang Inter (hỗ trợ tiếng Việt), dự phòng Open Sans rồi Noto Sans, phông mã JetBrains Mono
- Nút, ô nhập, menu, thanh cuộn bo tròn mềm hơn (gtk.css trong skel), tiêu đề cửa sổ chữ đậm vừa
- Trung tâm Rain: ô bo tròn lớn hơn, nút Đóng dạng viên thuốc, chữ tiêu đề đậm hơn
- Thêm cấu hình fontconfig ưu tiên phông đẹp và emoji màu Noto

## 4.6.0

- Giao diện mặc định kiểu Windows 11: thanh tác vụ cao 48 px, menu Start và biểu tượng ở giữa, khay hệ thống và đồng hồ bên phải, lịch âm bên trái
- Thêm theme Fluent (GTK và icon của Vinceliuice) tải lúc build, tự dùng nếu tải được, nếu không vẫn là Rain-Dark
- Thêm nút Kiểu giao diện trong Trung tâm Rain để chuyển giữa Windows 11 và cổ điển (kiểu Mint)

## 4.5.0

- Thêm công cụ chọn máy chủ cập nhật nhanh nhất (có mirror Việt Nam, Singapore, Nhật Bản, Hồng Kông, Đài Loan)
- Thêm Màn hình mưa toàn màn hình, tự bật khi máy không dùng 10 phút (cần xautolock)
- Thêm theme GRUB Rain OS cho máy đã cài
- Thêm công cụ chọn chế độ năng lượng (power-profiles-daemon), btrfs-progs, shim-signed
- Thêm nút Điểm khôi phục (Timeshift) và nút Tham quan 5 bước
- Thêm danh sách gợi ý phần mềm Windows và mục boot lưu dữ liệu USB (persistence)
- build.sh kiểm tra Firefox, Calamares, theme, emoji, Wine sau khi dựng và ghi build-report.txt
- Bước thử QEMU gửi phím Enter để vào desktop trước khi chụp màn hình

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
