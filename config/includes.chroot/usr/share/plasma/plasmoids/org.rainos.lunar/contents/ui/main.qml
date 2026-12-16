import QtQuick
import QtQuick.Layouts
import org.kde.plasma.plasmoid
import org.kde.plasma.components as PC
import org.kde.plasma.plasma5support as P5
import org.kde.kirigami as Kirigami

PlasmoidItem {
    id: root
    preferredRepresentation: compactRepresentation
    property date month: new Date()
    property var days: []
    function show(offset) {
        month = new Date(month.getFullYear(), month.getMonth() + offset, 1)
        days = []
        cal.connectSource("/usr/local/bin/rainos-lunar --month " + month.getFullYear() + " " + (month.getMonth() + 1))
    }
    onExpandedChanged: if (expanded) { month = new Date(); show(0) }

    P5.DataSource {
        id: cal
        engine: "executable"
        onNewData: (source, data) => { root.days = JSON.parse(data.stdout); disconnectSource(source) }
    }
    property string lunar: "ÂL"

    P5.DataSource {
        engine: "executable"
        connectedSources: ["/usr/local/bin/rainos-lunar --plain"]
        interval: 600000
        onNewData: (source, data) => { lunar = data.stdout.trim() }
    }

    compactRepresentation: MouseArea {
        Layout.minimumWidth: label.implicitWidth + 16
        onClicked: root.expanded = !root.expanded
        PC.Label { id: label; anchors.centerIn: parent; text: root.lunar }
    }

    fullRepresentation: ColumnLayout {
        Layout.minimumWidth: 360
        Layout.minimumHeight: 360
        spacing: Kirigami.Units.smallSpacing

        RowLayout {
            Layout.fillWidth: true
            PC.ToolButton { text: "‹"; onClicked: root.show(-1) }
            PC.Label {
                Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter
                font.pointSize: Kirigami.Theme.defaultFont.pointSize * 1.25
                font.weight: Font.DemiBold
                text: "Tháng " + (root.month.getMonth() + 1) + " / " + root.month.getFullYear()
            }
            PC.ToolButton { text: "›"; onClicked: root.show(1) }
        }

        GridLayout {
            Layout.fillWidth: true
            columns: 7
            columnSpacing: 2; rowSpacing: 2
            Repeater {
                model: ["T2", "T3", "T4", "T5", "T6", "T7", "CN"]
                PC.Label {
                    required property string modelData
                    required property int index
                    text: modelData
                    Layout.fillWidth: true; horizontalAlignment: Text.AlignHCenter
                    font.weight: Font.DemiBold
                    opacity: 0.7
                    color: index === 6 ? "#ff7a90" : Kirigami.Theme.textColor
                }
            }
            Repeater {
                // Ô trống trước ngày 1
                model: (new Date(root.month.getFullYear(), root.month.getMonth(), 1).getDay() + 6) % 7
                Item { Layout.fillWidth: true }
            }
            Repeater {
                model: root.days
                Item {
                    id: cell
                    required property var modelData
                    readonly property date when: new Date(root.month.getFullYear(), root.month.getMonth(), modelData[0])
                    readonly property bool today: when.toDateString() === new Date().toDateString()
                    readonly property bool sunday: when.getDay() === 0
                    readonly property bool newLunarMonth: String(modelData[1]).indexOf("/") >= 0
                    Layout.fillWidth: true
                    Layout.preferredHeight: 46

                    Rectangle {
                        anchors.fill: parent; anchors.margins: 1
                        radius: 12
                        color: cell.today ? Kirigami.Theme.highlightColor : "transparent"
                        border.width: cell.newLunarMonth && !cell.today ? 1 : 0
                        border.color: Kirigami.Theme.highlightColor
                    }
                    Column {
                        anchors.centerIn: parent
                        spacing: 0
                        PC.Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: cell.modelData[0]
                            font.weight: Font.DemiBold
                            color: cell.today ? Kirigami.Theme.highlightedTextColor
                                 : (cell.sunday ? "#ff7a90" : Kirigami.Theme.textColor)
                        }
                        PC.Label {
                            anchors.horizontalCenter: parent.horizontalCenter
                            text: cell.modelData[1]
                            font.pointSize: Kirigami.Theme.smallFont.pointSize
                            opacity: cell.today ? 0.95 : 0.65
                            color: cell.today ? Kirigami.Theme.highlightedTextColor
                                 : (cell.newLunarMonth ? Kirigami.Theme.highlightColor : Kirigami.Theme.textColor)
                        }
                    }
                }
            }
        }
        Item { Layout.fillHeight: true }
    }
}
