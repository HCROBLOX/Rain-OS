// Rain OS: ảnh nền có mưa. Chỉ dùng Rectangle và animation của QtQuick (chạy trên GPU), không dùng Canvas.
// Tự dừng khi hiệu ứng hệ thống bị tắt (rainos-effects đặt AnimationDurationFactor = 0).
import QtQuick
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami

WallpaperItem {
    id: wallpaper

    Item {
        id: root
        anchors.fill: parent

        // Cửa sổ phóng to che kín màn hình thì dừng mưa cho đỡ tốn GPU. CoverWatcher nạp riêng qua Loader:
        // nếu module taskmanager hoặc thuộc tính nào đó không có thì Loader báo lỗi, mưa vẫn rơi bình thường.
        readonly property bool covered: wallpaper.configuration.PauseWhenCovered && coverLoader.status === Loader.Ready
                                        && !!coverLoader.item && coverLoader.item.covered === true
        readonly property bool rainOn: wallpaper.configuration.RainEnabled && Kirigami.Units.longDuration > 0 && !covered
        readonly property int level: Math.max(1, Math.min(3, wallpaper.configuration.Intensity))
        readonly property real k: Math.max(0.6, height / 1080)
        readonly property int dropCount: [0, 40, 75, 130][level]
        readonly property int rippleCount: [0, 6, 12, 20][level]
        readonly property int beadCount: wallpaper.configuration.Droplets ? [0, 5, 9, 14][level] : 0

        // Số giả ngẫu nhiên cố định theo (i, s): mỗi giọt luôn có cùng thông số
        function rnd(i, s) {
            var x = Math.sin(i * 127.1 + s * 311.7) * 43758.5453;
            return x - Math.floor(x);
        }

        // Đồng hồ chung: mọi giọt mưa tính vị trí từ đây nên chỉ cần một animation
        property real t: 0
        NumberAnimation on t {
            from: 0
            to: 1
            duration: 2000
            loops: Animation.Infinite
            running: root.rainOn
        }

        Loader {
            id: coverLoader
            source: "CoverWatcher.qml"
            asynchronous: true
            active: wallpaper.configuration.PauseWhenCovered
        }

        Image {
            anchors.fill: parent
            source: wallpaper.configuration.Image
            fillMode: Image.PreserveAspectCrop
            asynchronous: true
            smooth: true
        }

        // Vệt mưa rơi, nghiêng nhẹ theo gió. Giọt ở xa thì mờ, mảnh và chậm.
        Repeater {
            model: root.rainOn ? root.dropCount : 0
            delegate: Rectangle {
                id: streak
                required property int index
                readonly property real depth: root.rnd(index, 1)
                readonly property int speedMul: depth > 0.55 ? 2 : 1
                readonly property real len: (14 + depth * 34) * root.k
                readonly property real baseX: root.rnd(index, 2) * (root.width + root.height * 0.2)
                readonly property real phase: root.rnd(index, 3)
                readonly property real travel: root.height + len * 2
                readonly property real prog: (root.t * speedMul + phase) % 1

                width: Math.max(1, (0.8 + depth * 1.1) * root.k)
                height: len
                rotation: 9
                color: Qt.rgba(0.70, 0.88, 1.0, 0.18 + depth * 0.45)
                x: baseX - prog * travel * 0.16 - height * 0.2
                y: prog * travel - len
            }
        }

        // Gợn nước loe ra ở nửa dưới màn hình
        Repeater {
            model: root.rainOn ? root.rippleCount : 0
            delegate: Item {
                id: ripple
                required property int index
                readonly property real size: (70 + root.rnd(index, 5) * 70) * root.k
                width: size
                height: size
                opacity: 0
                scale: 0.05

                Item {
                    anchors.fill: parent
                    transform: Scale {
                        origin.x: ripple.size / 2
                        origin.y: ripple.size / 2
                        yScale: 0.32
                    }
                    Rectangle {
                        anchors.fill: parent
                        radius: width / 2
                        color: "transparent"
                        border.width: Math.max(1, 2 * root.k)
                        border.color: Qt.rgba(0.75, 0.92, 1.0, 0.9)
                    }
                    Rectangle {
                        anchors.centerIn: parent
                        width: parent.width * 0.55
                        height: width
                        radius: width / 2
                        color: "transparent"
                        border.width: Math.max(1, root.k)
                        border.color: Qt.rgba(0.75, 0.92, 1.0, 0.6)
                    }
                }

                SequentialAnimation {
                    running: true
                    loops: Animation.Infinite
                    PauseAnimation { id: ripplePause; duration: 200 + root.rnd(ripple.index, 6) * 2800 }
                    ScriptAction {
                        script: {
                            ripple.x = Math.random() * Math.max(1, root.width - ripple.size);
                            ripple.y = root.height * (0.45 + Math.random() * 0.5) - ripple.size / 2;
                            ripplePause.duration = 400 + Math.random() * 3200;
                        }
                    }
                    ParallelAnimation {
                        NumberAnimation { target: ripple; property: "scale"; from: 0.05; to: 1; duration: 1300; easing.type: Easing.OutQuad }
                        SequentialAnimation {
                            NumberAnimation { target: ripple; property: "opacity"; from: 0; to: 0.55; duration: 120 }
                            NumberAnimation { target: ripple; property: "opacity"; to: 0; duration: 1180; easing.type: Easing.InQuad }
                        }
                    }
                }
            }
        }

        // Giọt nước đọng trên kính, thỉnh thoảng trượt xuống để lại vệt
        Repeater {
            model: root.rainOn ? root.beadCount : 0
            delegate: Item {
                id: bead
                required property int index
                readonly property real d: (7 + root.rnd(index, 7) * 13) * root.k
                property real y0: 0
                property real dist: 0
                property real slide: 0

                width: d
                height: d
                opacity: 0
                y: y0 + slide * dist

                Rectangle {
                    // vệt nước phía trên giọt
                    width: Math.max(1, bead.d * 0.28)
                    height: bead.slide * bead.dist
                    x: (bead.d - width) / 2
                    y: bead.d / 2 - height
                    radius: width / 2
                    gradient: Gradient {
                        GradientStop { position: 0.0; color: Qt.rgba(0.8, 0.92, 1.0, 0.0) }
                        GradientStop { position: 1.0; color: Qt.rgba(0.8, 0.92, 1.0, 0.22) }
                    }
                }
                Rectangle {
                    anchors.fill: parent
                    radius: width / 2
                    color: Qt.rgba(0.75, 0.9, 1.0, 0.10)
                    border.width: 1
                    border.color: Qt.rgba(0.85, 0.95, 1.0, 0.55)
                }
                Rectangle {
                    // điểm sáng phản chiếu
                    x: bead.d * 0.2
                    y: bead.d * 0.16
                    width: bead.d * 0.28
                    height: width
                    radius: width / 2
                    color: Qt.rgba(1, 1, 1, 0.75)
                }

                SequentialAnimation {
                    running: true
                    loops: Animation.Infinite
                    PauseAnimation { id: beadPause; duration: 300 + root.rnd(bead.index, 8) * 4000 }
                    ScriptAction {
                        script: {
                            bead.slide = 0;
                            bead.x = Math.random() * Math.max(1, root.width - bead.d);
                            bead.y0 = Math.random() * root.height * 0.65;
                            bead.dist = (120 + Math.random() * 220) * root.k;
                            beadPause.duration = 500 + Math.random() * 4500;
                        }
                    }
                    NumberAnimation { target: bead; property: "opacity"; from: 0; to: 1; duration: 500 }
                    NumberAnimation { target: bead; property: "slide"; to: 0.35; duration: 900; easing.type: Easing.InOutQuad }
                    PauseAnimation { duration: 600 }
                    NumberAnimation { target: bead; property: "slide"; to: 0.6; duration: 900; easing.type: Easing.InOutQuad }
                    PauseAnimation { duration: 500 }
                    NumberAnimation { target: bead; property: "slide"; to: 1; duration: 1100; easing.type: Easing.InQuad }
                    NumberAnimation { target: bead; property: "opacity"; to: 0; duration: 400 }
                }
            }
        }
    }
}
