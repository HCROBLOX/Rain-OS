// Cài đặt ảnh nền Rain OS - Giọt mưa
import QtQuick
import QtQuick.Controls as QQC2
import QtQuick.Dialogs
import QtQuick.Layouts
import org.kde.kirigami as Kirigami
import org.kde.kcmutils as KCM

KCM.SimpleKCM {
    id: page

    property string cfg_Image
    property string cfg_ImageDefault
    property bool cfg_RainEnabled
    property bool cfg_RainEnabledDefault
    property int cfg_Intensity
    property int cfg_IntensityDefault
    property bool cfg_Droplets
    property bool cfg_DropletsDefault
    property bool cfg_PauseWhenCovered
    property bool cfg_PauseWhenCoveredDefault

    Kirigami.FormLayout {
        QQC2.CheckBox {
            Kirigami.FormData.label: "Mưa:"
            text: "Bật hiệu ứng mưa rơi"
            checked: page.cfg_RainEnabled
            onToggled: page.cfg_RainEnabled = checked
        }
        QQC2.ComboBox {
            Kirigami.FormData.label: "Mức mưa:"
            enabled: page.cfg_RainEnabled
            model: ["Nhẹ (máy yếu)", "Vừa", "Nặng"]
            currentIndex: Math.max(0, Math.min(2, page.cfg_Intensity - 1))
            onActivated: page.cfg_Intensity = currentIndex + 1
        }
        QQC2.CheckBox {
            Kirigami.FormData.label: "Kính:"
            enabled: page.cfg_RainEnabled
            text: "Giọt nước đọng và trượt trên kính"
            checked: page.cfg_Droplets
            onToggled: page.cfg_Droplets = checked
        }
        QQC2.CheckBox {
            Kirigami.FormData.label: "Tiết kiệm:"
            enabled: page.cfg_RainEnabled
            text: "Dừng mưa khi cửa sổ phóng to che màn hình"
            checked: page.cfg_PauseWhenCovered
            onToggled: page.cfg_PauseWhenCovered = checked
        }
        RowLayout {
            Kirigami.FormData.label: "Ảnh nền:"
            QQC2.TextField {
                id: imageField
                Layout.preferredWidth: Kirigami.Units.gridUnit * 18
                text: page.cfg_Image
                onEditingFinished: page.cfg_Image = text
            }
            QQC2.Button {
                text: "Chọn..."
                icon.name: "document-open"
                onClicked: dialog.open()
            }
        }
    }

    FileDialog {
        id: dialog
        title: "Chọn ảnh nền"
        nameFilters: ["Ảnh (*.png *.jpg *.jpeg *.webp)"]
        onAccepted: {
            page.cfg_Image = selectedFile.toString();
            imageField.text = page.cfg_Image;
        }
    }
}
