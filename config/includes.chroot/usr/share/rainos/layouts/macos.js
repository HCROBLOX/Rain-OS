// Rain OS: kiểu macOS (thanh menu ở trên, dock nổi ở dưới)
panels().forEach(function (old) { old.remove(); });

var top = new Panel();
top.location = "top";
top.height = 28;
top.floating = false;
top.lengthMode = "fill";

var logo = top.addWidget("org.kde.plasma.kickoff");
logo.currentConfigGroup = ["General"];
logo.writeConfig("icon", "/usr/share/icons/hicolor/scalable/apps/rainos-start.svg");

top.addWidget("org.kde.plasma.appmenu");
top.addWidget("org.kde.plasma.panelspacer");
top.addWidget("org.kde.plasma.systemtray");

var clock = top.addWidget("org.kde.plasma.digitalclock");
clock.currentConfigGroup = ["Appearance"];
clock.writeConfig("use24hFormat", 2);
clock.writeConfig("showDate", true);
// Thanh menu macOS: "Th 4 16 thg 12  10:20", ngày ở cạnh giờ
clock.writeConfig("dateDisplayFormat", "BesideTime");
clock.writeConfig("dateFormat", "custom");
clock.writeConfig("customDateFormat", "ddd d MMM");

var dock = new Panel();
dock.location = "bottom";
dock.height = 64;
dock.floating = true;
dock.lengthMode = "fit";
dock.alignment = "center";
dock.hiding = "dodgewindows";

var tasks = dock.addWidget("org.kde.plasma.icontasks");
tasks.currentConfigGroup = ["General"];
tasks.writeConfig("launchers", [
    "applications:org.kde.dolphin.desktop",
    "applications:firefox-esr.desktop",
    "applications:org.kde.konsole.desktop",
    "applications:rainos-center.desktop",
    "applications:org.kde.discover.desktop",
    "applications:systemsettings.desktop"
]);
tasks.writeConfig("showToolTips", true);
tasks.writeConfig("indicateAudioStreams", true);

// Vạch ngăn và Thùng rác ở cuối dock, như macOS
dock.addWidget("org.kde.plasma.marginsseparator");
dock.addWidget("org.kde.plasma.trash");
