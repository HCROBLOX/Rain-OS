// Bảng thông báo gần đây và lịch tháng, mở bằng Meta+N
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.kirigami as Kirigami
import org.kde.notificationmanager as NotificationManager

PlasmoidItem {
    id: root
    Plasmoid.icon: "notifications"

    fullRepresentation: ColumnLayout {
        id: panel
        property date today: new Date()
        Layout.preferredWidth: Kirigami.Units.gridUnit * 20
        Layout.preferredHeight: Kirigami.Units.gridUnit * 30

        Connections {
            target: root
            function onExpandedChanged() { if (root.expanded) panel.today = new Date(); }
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
