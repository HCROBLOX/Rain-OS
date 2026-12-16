import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PC
import org.kde.plasma.plasma5support as P5
import org.kde.kirigami as Kirigami

// Thời tiết ở đầu trái thanh tác vụ, giống Windows 11. Dữ liệu do rainos-weather lấy từ Open-Meteo.
PlasmoidItem {
    id: root
    preferredRepresentation: compactRepresentation
    readonly property string cmd: "/usr/local/bin/rainos-weather"
    property var info: null

    function reload() { exec.connectSource(cmd + " --json") }
    function setCity(key) { exec.connectSource(cmd + " --set-city " + key) }

    P5.DataSource {
        id: exec
        engine: "executable"
        onNewData: (source, data) => {
            disconnectSource(source)
            if (source.indexOf("--set-city") >= 0) { root.reload(); return }
            try {
                var o = JSON.parse(data.stdout)
                root.info = o
            } catch (e) {}
        }
    }
    Timer { interval: 1800000; running: true; repeat: true; triggeredOnStart: true; onTriggered: root.reload() }
    onExpandedChanged: if (expanded) reload()

    compactRepresentation: MouseArea {
        Layout.minimumWidth: row.implicitWidth + 16
        onClicked: root.expanded = !root.expanded
        Row {
            id: row
            anchors.centerIn: parent
            spacing: 6
            PC.Label {
                text: root.info && root.info.now ? root.info.now.icon : "☁"
                font.pointSize: Kirigami.Theme.defaultFont.pointSize * 1.3
            }
            Column {
                anchors.verticalCenter: parent.verticalCenter
                PC.Label {
                    text: root.info && root.info.now ? root.info.now.temp + "°C" : "--"
                    font.weight: Font.DemiBold
                }
                PC.Label {
                    visible: root.info && root.info.now
                    text: root.info && root.info.now ? root.info.now.desc : ""
                    font.pointSize: Kirigami.Theme.smallFont.pointSize
                    opacity: 0.7
                }
            }
        }
    }

    fullRepresentation: ColumnLayout {
        Layout.minimumWidth: 340
        Layout.minimumHeight: 330
        spacing: Kirigami.Units.largeSpacing

        PC.ComboBox {
            id: picker
            Layout.fillWidth: true
            model: root.info && root.info.cities ? root.info.cities.map(function (c) { return c[1] }) : []
            currentIndex: {
                if (!root.info || !root.info.cities) return -1
                for (var i = 0; i < root.info.cities.length; i++)
                    if (root.info.cities[i][0] === root.info.city) return i
                return -1
            }
            onActivated: index => root.setCity(root.info.cities[index][0])
        }

        RowLayout {
            Layout.fillWidth: true
            visible: root.info && root.info.now
            PC.Label {
                text: root.info && root.info.now ? root.info.now.icon : ""
                font.pointSize: Kirigami.Theme.defaultFont.pointSize * 3
            }
            ColumnLayout {
                spacing: 0
                PC.Label {
                    text: root.info && root.info.now ? root.info.now.temp + "°C" : ""
                    font.pointSize: Kirigami.Theme.defaultFont.pointSize * 2
                    font.weight: Font.DemiBold
                }
                PC.Label { text: root.info && root.info.now ? root.info.now.desc : ""; opacity: 0.8 }
            }
            Item { Layout.fillWidth: true }
            ColumnLayout {
                spacing: 2
                PC.Label {
                    text: root.info && root.info.now ? "Độ ẩm " + root.info.now.humidity + "%" : ""
                    opacity: 0.75
                }
                PC.Label {
                    text: root.info && root.info.now ? "Gió " + root.info.now.wind + " km/h" : ""
                    opacity: 0.75
                }
            }
        }

        PC.Label {
            visible: !root.info || !root.info.now
            Layout.fillWidth: true
            horizontalAlignment: Text.AlignHCenter
            wrapMode: Text.Wrap
            text: "Chưa lấy được dữ liệu. Kiểm tra kết nối mạng, thời tiết sẽ tự cập nhật lại."
            opacity: 0.75
        }

        Repeater {
            model: root.info && root.info.days ? root.info.days : []
            RowLayout {
                required property var modelData
                Layout.fillWidth: true
                PC.Label { text: modelData.label; Layout.preferredWidth: 90 }
                PC.Label { text: modelData.icon }
                PC.Label { text: modelData.desc; opacity: 0.8; Layout.fillWidth: true; elide: Text.ElideRight }
                PC.Label { text: "☂ " + modelData.rain + "%"; opacity: 0.7 }
                PC.Label { text: modelData.min + "° / " + modelData.max + "°"; font.weight: Font.DemiBold }
            }
        }
        Item { Layout.fillHeight: true }
    }
}
