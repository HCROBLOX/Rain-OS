// Rain OS: kiểu Windows 11 (thời tiết và lịch âm bên trái; Start, Tìm kiếm, Task View, Widgets và biểu tượng ở giữa; khay hệ thống và đồng hồ bên phải)
panels().forEach(function (old) { old.remove(); });

var bar = new Panel();
bar.location = "bottom";
bar.height = 52;
bar.floating = true;        // thanh nổi cách mép dưới, bo góc, như thanh tác vụ Windows 11 mới
bar.lengthMode = "fill";
bar.hiding = "none";        // luôn hiện
try { bar.opacityMode = "translucent"; } catch (e) {}   // nền trong mờ, ăn với hiệu ứng làm mờ của KWin
// Dự phòng nếu bản Plasma không có thuộc tính opacityMode: ghi thẳng khóa của panel (0 tự động, 1 đục, 2 trong mờ)
try { bar.currentConfigGroup = ["General"]; bar.writeConfig("panelOpacity", 2); bar.currentConfigGroup = []; } catch (e) {}

bar.addWidget("org.rainos.weather");
bar.addWidget("org.rainos.lunar");

bar.addWidget("org.kde.plasma.panelspacer");

var start = bar.addWidget("org.kde.plasma.kickoff");
start.currentConfigGroup = ["General"];
start.writeConfig("icon", "/usr/share/rainos/icon-128.png");
start.writeConfig("favorites", [
    "firefox-esr.desktop", "org.kde.dolphin.desktop", "org.kde.konsole.desktop",
    "rainos-center.desktop", "org.kde.discover.desktop", "systemsettings.desktop",
    "thunderbird.desktop", "libreoffice-writer.desktop", "libreoffice-calc.desktop",
    "libreoffice-impress.desktop", "vlc.desktop", "org.kde.spectacle.desktop",
    "org.kde.kate.desktop", "org.kde.okular.desktop", "org.kde.gwenview.desktop",
    "org.kde.ark.desktop", "rainos-quick.desktop", "gparted.desktop"
]);
start.writeConfig("favoritesDisplay", 0);

var tasks = bar.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "applications:rainos-search.desktop",
    "applications:rainos-taskview.desktop",
    "applications:rainos-widgets.desktop",
    "applications:firefox-esr.desktop",
    "applications:org.kde.dolphin.desktop",
    "applications:org.kde.konsole.desktop",
    "applications:rainos-center.desktop",
    "applications:org.kde.discover.desktop"
]);
tasks.writeConfig("maxStripes", 1);          // một hàng biểu tượng như Windows 11
tasks.writeConfig("iconSpacing", 2);         // biểu tượng thưa hơn, dễ bấm và dễ nhìn
tasks.writeConfig("groupingStrategy", 2);    // gộp cửa sổ cùng ứng dụng vào một biểu tượng
tasks.writeConfig("showToolTips", true);
tasks.writeConfig("indicateAudioStreams", true);
tasks.writeConfig("interactiveMute", true);  // bấm biểu tượng loa trên ứng dụng để tắt tiếng
tasks.writeConfig("fill", false);            // biểu tượng gọn ở giữa, không kéo giãn hết thanh

bar.addWidget("org.kde.plasma.panelspacer");
bar.addWidget("org.kde.plasma.systemtray");

var clock = bar.addWidget("org.kde.plasma.digitalclock");
clock.currentConfigGroup = ["Appearance"];
clock.writeConfig("use24hFormat", 2);
clock.writeConfig("showDate", true);
// Giờ ở trên, ngày dd/MM/yyyy ở dưới, như thanh tác vụ Windows 11
clock.writeConfig("dateDisplayFormat", "BelowTime");
clock.writeConfig("dateFormat", "custom");
clock.writeConfig("customDateFormat", "dd/MM/yyyy");

bar.addWidget("org.kde.plasma.showdesktop");

// Biểu tượng màn hình nền như Windows 11: xếp thành cột từ góc trên bên trái, chữ tối đa hai dòng
desktops().forEach(function (d) {
    d.currentConfigGroup = ["General"];
    d.writeConfig("arrangement", 1);   // xếp từ trên xuống
    d.writeConfig("alignment", 0);     // canh trái
    d.writeConfig("iconSize", 3);      // cỡ vừa
    d.writeConfig("textLines", 2);
});

// Ảnh nền mặc định của Rain OS: ảnh Rain OS có mưa rơi (plugin org.rainos.rain)
desktops().forEach(function (d) {
    d.wallpaperPlugin = "org.rainos.rain";
    d.currentConfigGroup = ["Wallpaper", "org.rainos.rain", "General"];
    d.writeConfig("Image", "file:///usr/share/backgrounds/rainos/rain-os.png");
});
