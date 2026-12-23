// Trung tâm điều khiển: Wi-Fi, âm lượng, thông báo và lịch (Meta+N)
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami
import org.kde.plasma.plasma5support as P5Support
import org.kde.notificationmanager as NotificationManager

PlasmoidItem {
    id: root
    Plasmoid.icon: "configure"
    property bool wifi: false
    property int volume: 0
    property bool muted: false

    P5Support.DataSource {
        id: exec
        engine: "executable"
        onNewData: (source, data) => {
            if (source === "nmcli -t -f WIFI radio") root.wifi = data.stdout.trim() === "enabled";
            const m = /Volume: ([0-9.]+)/.exec(data.stdout);
            if (m) {
                root.volume = Math.round(parseFloat(m[1]) * 100);
                root.muted = data.stdout.indexOf("[MUTED]") >= 0;
            }
            disconnectSource(source);
        }
    }
    function run(cmd) { exec.connectSource(cmd); }
    function refresh() {
        run("nmcli -t -f WIFI radio");
        run("wpctl get-volume @DEFAULT_AUDIO_SINK@");
    }

    // Một nút gộp Wi-Fi và loa trên thanh tác vụ, như Windows 11
    compactRepresentation: MouseArea {
        Layout.minimumWidth: icons.implicitWidth + Kirigami.Units.largeSpacing
        onClicked: root.expanded = !root.expanded
        RowLayout {
            id: icons
            anchors.centerIn: parent
            Kirigami.Icon {
                source: root.wifi ? "network-wireless" : "network-wired"
                Layout.preferredWidth: Kirigami.Units.iconSizes.smallMedium
                Layout.preferredHeight: Layout.preferredWidth
            }
            Kirigami.Icon {
                source: root.volume > 0 && !root.muted ? "audio-volume-high" : "audio-volume-muted"
                Layout.preferredWidth: Kirigami.Units.iconSizes.smallMedium
                Layout.preferredHeight: Layout.preferredWidth
            }
        }
    }
    Component.onCompleted: refresh()
    Timer { interval: 15000; running: true; repeat: true; onTriggered: root.refresh() }

    fullRepresentation: ColumnLayout {
        id: panel
        property date today: new Date()
        Layout.preferredWidth: Kirigami.Units.gridUnit * 20
        Layout.preferredHeight: Kirigami.Units.gridUnit * 30

        Connections {
            target: root
            function onExpandedChanged() { if (root.expanded) { panel.today = new Date(); root.refresh(); } }
        }

        RowLayout {
            QQC2.Switch {
                text: "Wi-Fi"
                Binding on checked { value: root.wifi; restoreMode: Binding.RestoreNone }
                onToggled: { root.wifi = checked; root.run("nmcli radio wifi " + (checked ? "on" : "off")); }
            }
            Item { Layout.fillWidth: true }
            QQC2.Button { text: "Chọn mạng"; onClicked: root.run("kcmshell6 kcm_networkmanagement >/dev/null 2>&1 &") }
        }
        RowLayout {
            Kirigami.Icon { source: "audio-volume-high"; Layout.preferredWidth: Kirigami.Units.iconSizes.small; Layout.preferredHeight: width }
            QQC2.Slider {
                Layout.fillWidth: true
                from: 0; to: 100; stepSize: 5
                Binding on value { value: root.volume; restoreMode: Binding.RestoreNone }
                onMoved: { root.volume = value; if (root.muted) { root.muted = false; root.run("wpctl set-mute @DEFAULT_AUDIO_SINK@ 0"); } root.run("wpctl set-volume @DEFAULT_AUDIO_SINK@ " + (value / 100).toFixed(2)); }
            }
            QQC2.Label { text: root.volume + "%" }
        }
        Kirigami.Heading { level: 3; text: "Thông báo" }
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: Kirigami.Units.smallSpacing
            model: NotificationManager.Notifications {
                showExpired: true
                showDismissed: true
                limit: 30
                sortMode: NotificationManager.Notifications.SortByDate
            }
            delegate: QQC2.Label {
                required property var model
                width: ListView.view.width
                wrapMode: Text.Wrap
                maximumLineCount: 3
                elide: Text.ElideRight
                textFormat: Text.PlainText
                text: (model.summary || "") + "\n" + (model.body || "")
            }
        }
        Kirigami.Heading { level: 3; text: Qt.formatDate(panel.today, "MM/yyyy") }
        QQC2.DayOfWeekRow { Layout.fillWidth: true; locale: Qt.locale("vi_VN") }
        QQC2.MonthGrid {
            Layout.fillWidth: true
            locale: Qt.locale("vi_VN")
            month: panel.today.getMonth()
            year: panel.today.getFullYear()
        }
    }
}
