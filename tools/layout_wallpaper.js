// Ảnh nền mặc định của Rain OS: ảnh Rain OS có mưa rơi (plugin org.rainos.rain)
desktops().forEach(function (d) {
    d.wallpaperPlugin = "org.rainos.rain";
    d.currentConfigGroup = ["Wallpaper", "org.rainos.rain", "General"];
    d.writeConfig("Image", "file:///usr/share/backgrounds/rainos/rain-os.png");
});
