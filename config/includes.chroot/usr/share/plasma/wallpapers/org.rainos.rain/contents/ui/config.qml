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

    Kirigami.FormLayout {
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
