// Rain OS: kiểu Windows 11 (thời tiết và lịch âm bên trái; Start, Tìm kiếm, Task View, Widgets và biểu tượng ở giữa; khay hệ thống và đồng hồ bên phải)
panels().forEach(function (old) { old.remove(); });

var bar = new Panel();
bar.location = "bottom";
bar.height = 48;
bar.floating = false; // Windows 11: thanh dính sát đáy màn hình
bar.lengthMode = "fill";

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

// Ảnh nền mặc định của Rain OS
desktops().forEach(function (d) {
    d.wallpaperPlugin = "org.kde.image";
    d.currentConfigGroup = ["Wallpaper", "org.kde.image", "General"];
    d.writeConfig("Image", "file:///usr/share/backgrounds/rainos/rain-bloom-dark.png");
});
