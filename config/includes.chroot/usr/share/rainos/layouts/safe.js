// Rain OS: thanh tác vụ an toàn, chỉ dùng thành phần gốc của KDE
panels().forEach(function (old) { old.remove(); });
var bar = new Panel();
bar.location = "bottom";
bar.height = 48;
var start = bar.addWidget("org.kde.plasma.kickoff");
start.currentConfigGroup = ["General"];
start.writeConfig("icon", "/usr/share/icons/hicolor/scalable/apps/rainos-start.svg");
bar.addWidget("org.kde.plasma.icontasks");
bar.addWidget("org.kde.plasma.panelspacer");
bar.addWidget("org.kde.plasma.systemtray");
bar.addWidget("org.kde.plasma.digitalclock");
bar.addWidget("org.kde.plasma.showdesktop");
