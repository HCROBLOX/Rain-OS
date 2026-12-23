// Menu Start Rain: tìm kiếm, ô ghim, nút nguồn
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.plasma5support as P5Support
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root
    Plasmoid.icon: "/usr/share/icons/hicolor/scalable/apps/rainos-start.svg"
    property var apps: []

    P5Support.DataSource {
        id: exec
        engine: "executable"
        onNewData: (source, data) => {
            if (source.endsWith("rainos-apps list")) {
                try { root.apps = JSON.parse(data.stdout); } catch (e) { console.warn(e); }
            }
            disconnectSource(source);
        }
    }
    function run(cmd) { exec.connectSource(cmd); }
    function launch(id) {
        // id là tên file .desktop: bọc nháy đơn để không chạy thành lệnh
        run("/usr/local/bin/rainos-apps launch '" + id.replace(/'/g, "'\\''") + "'");
        root.expanded = false;
    }
    function power(method) {
        run("gdbus call --session --dest org.kde.LogoutPrompt --object-path /LogoutPrompt --method org.kde.LogoutPrompt." + method);
        root.expanded = false;
    }

    fullRepresentation: ColumnLayout {
        id: menu
        Layout.preferredWidth: Kirigami.Units.gridUnit * 30
        Layout.preferredHeight: Kirigami.Units.gridUnit * 28
        spacing: Kirigami.Units.largeSpacing

        readonly property var shown: {
            const q = search.text.trim().toLowerCase();
            if (q) return root.apps.filter(a => a.name.toLowerCase().indexOf(q) >= 0);
            if (all.checked) return root.apps;
            return root.apps.filter(a => a.pin >= 0).sort((a, b) => a.pin - b.pin);
        }
        Connections {
            target: root
            function onExpandedChanged() {
                if (!root.expanded) return;
                search.clear(); all.checked = false;
                root.run("/usr/local/bin/rainos-apps list");
                search.forceActiveFocus();
            }
        }
        Component.onCompleted: root.run("/usr/local/bin/rainos-apps list")

        QQC2.TextField {
            id: search
            Layout.fillWidth: true
            placeholderText: "Tìm ứng dụng"
            onAccepted: if (menu.shown.length) root.launch(menu.shown[0].id)
            Keys.onDownPressed: grid.forceActiveFocus()
        }
        RowLayout {
            Kirigami.Heading { Layout.fillWidth: true; level: 4; text: search.text ? "Kết quả" : all.checked ? "Tất cả" : "Đã ghim" }
            QQC2.Button { id: all; checkable: true; text: checked ? "Đã ghim" : "Tất cả ứng dụng" }
        }
        QQC2.ScrollView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            GridView {
                id: grid
                clip: true
                model: menu.shown
                cellWidth: Math.floor(width / 6)
                cellHeight: Kirigami.Units.gridUnit * 6
                keyNavigationEnabled: true
                Keys.onReturnPressed: if (currentIndex >= 0) root.launch(menu.shown[currentIndex].id)
                delegate: QQC2.ItemDelegate {
                    required property var modelData
                    required property int index
                    width: grid.cellWidth
                    height: grid.cellHeight
                    highlighted: grid.activeFocus && grid.currentIndex === index
                    onClicked: root.launch(modelData.id)
                    contentItem: ColumnLayout {
                        Kirigami.Icon {
                            Layout.alignment: Qt.AlignHCenter
                            Layout.preferredWidth: Kirigami.Units.iconSizes.large
                            Layout.preferredHeight: Kirigami.Units.iconSizes.large
                            source: modelData.icon
                        }
                        QQC2.Label {
                            Layout.fillWidth: true
                            horizontalAlignment: Text.AlignHCenter
                            elide: Text.ElideRight
                            textFormat: Text.PlainText
                            text: modelData.name
                        }
                    }
                }
            }
        }
        RowLayout {
            Item { Layout.fillWidth: true }
            QQC2.ToolButton { icon.name: "system-lock-screen"; text: "Khóa"; onClicked: { root.run("loginctl lock-session"); root.expanded = false; } }
            QQC2.ToolButton { icon.name: "system-suspend"; text: "Ngủ"; onClicked: { root.run("systemctl suspend"); root.expanded = false; } }
            QQC2.ToolButton { icon.name: "system-log-out"; text: "Đăng xuất"; onClicked: root.power("promptLogout") }
            QQC2.ToolButton { icon.name: "system-reboot"; text: "Khởi động lại"; onClicked: root.power("promptReboot") }
            QQC2.ToolButton { icon.name: "system-shutdown"; text: "Tắt máy"; onClicked: root.power("promptShutDown") }
        }
    }
}
