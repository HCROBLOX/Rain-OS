// Ảnh nền Rain OS: ảnh tĩnh, không animation. Giữ mã plugin org.rainos.rain để máy đang dùng không mất ảnh nền.
import QtQuick
import org.kde.plasma.plasmoid

WallpaperItem {
    id: wallpaper

    Image {
        anchors.fill: parent
        source: wallpaper.configuration.Image
        fillMode: Image.PreserveAspectCrop
        asynchronous: true
        sourceSize: Qt.size(width, height)
    }
}
