import QtQuick
import QtQuick.Controls.Basic

// Rain OS 6.0: thẻ đăng nhập kính mờ, mưa nhẹ, hiện dần.
// Chỉ dùng QtQuick và Controls.Basic để chạy được trên mọi cấu hình SDDM mặc định.
Rectangle {
    id: root
    width: 1280; height: 720
    color: "#050a14"
    palette { button: "#13264a"; buttonText: "white"; window: "#0b1426"; windowText: "white"; text: "white"; base: "#0b1426"; highlight: "#1e6fd9"; highlightedText: "white"; light: "#1c3563"; midlight: "#1c3563"; mid: "#2b4a7d"; dark: "#d6e6ff" }
    property date now: new Date()
    property int userIndex: Math.max(0, userModel.lastIndex)
    property string message: ""
    property bool busy: false
    readonly property color accent: "#4db8ff"
    readonly property color accentDeep: "#1e6fd9"
    readonly property bool rainOn: config.rain !== "false"

    function login() {
        root.message = ""
        root.busy = true
        sddm.login(users.currentItem.login, password.text, session.currentIndex)
    }
    function cap(s) { return s.length ? s.charAt(0).toUpperCase() + s.slice(1) : s }

    Image {
        anchors.fill: parent
        source: config.background ? "file://" + config.background : ""
        fillMode: Image.PreserveAspectCrop
    }
    Rectangle {
        anchors.fill: parent
        gradient: Gradient {
            GradientStop { position: 0.0; color: "#8003080f" }
            GradientStop { position: 0.55; color: "#4d050a14" }
            GradientStop { position: 1.0; color: "#cc030812" }
        }
    }

    // Mưa rơi nhẹ phía sau thẻ đăng nhập
    Item {
        anchors.fill: parent
        visible: root.rainOn
        Repeater {
            model: 34
            Rectangle {
                property real seed: Math.random()
                width: 1.5
                height: 36 + seed * 56
                x: Math.random() * root.width
                radius: 1
                rotation: 8
                color: "#9fd4ff"
                opacity: 0.10 + seed * 0.22
                NumberAnimation on y {
                    from: -120; to: root.height + 40
                    duration: 1500 + seed * 1700
                    loops: Animation.Infinite
                }
            }
        }
    }

    Timer { interval: 1000; running: true; repeat: true; onTriggered: root.now = new Date() }

    Column {
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height * 0.07
        spacing: 2
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: Qt.formatTime(root.now, "HH:mm")
            color: "white"; font.pixelSize: root.height * 0.12; font.weight: Font.Light
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: root.cap(Qt.locale("vi_VN").toString(root.now, "dddd, d MMMM"))
            color: "#d6e6ff"; font.pixelSize: root.height * 0.026
        }
    }

    // Thẻ đăng nhập
    Rectangle {
        id: card
        width: 380; height: cardColumn.implicitHeight + 56
        anchors.horizontalCenter: parent.horizontalCenter
        y: parent.height * 0.34
        radius: 26
        color: "#b30b1426"
        border.color: "#38a8d4ff"; border.width: 1

        opacity: 0
        NumberAnimation on opacity { from: 0; to: 1; duration: 550; easing.type: Easing.OutCubic }
        transform: Translate {
            id: slide
            NumberAnimation on y { from: 18; to: 0; duration: 550; easing.type: Easing.OutCubic }
        }

        Column {
            id: cardColumn
            anchors.top: parent.top; anchors.topMargin: 28
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width - 56
            spacing: 14

            // Người đang chọn (dữ liệu từ userModel)
            ListView {
                id: users
                model: userModel
                currentIndex: root.userIndex
                width: parent.width; height: 150
                orientation: ListView.Horizontal
                interactive: false; clip: true
                highlightRangeMode: ListView.StrictlyEnforceRange
                highlightMoveDuration: 180
                delegate: Item {
                    required property string name
                    required property string realName
                    property string login: name
                    width: users.width; height: users.height
                    Rectangle {
                        id: avatar
                        width: 96; height: 96; radius: 48
                        anchors.horizontalCenter: parent.horizontalCenter
                        gradient: Gradient {
                            GradientStop { position: 0.0; color: root.accent }
                            GradientStop { position: 1.0; color: root.accentDeep }
                        }
                        border.color: "#b3ffffff"; border.width: 2
                        Text {
                            anchors.centerIn: parent
                            text: (realName || name).charAt(0).toUpperCase()
                            color: "white"; font.pixelSize: 42; font.weight: Font.DemiBold
                        }
                    }
                    Text {
                        anchors.top: avatar.bottom; anchors.topMargin: 12
                        anchors.horizontalCenter: parent.horizontalCenter
                        text: realName || name
                        color: "white"; font.pixelSize: 22; font.weight: Font.DemiBold
                    }
                }
            }

            TextField {
                id: password
                width: parent.width; height: 46
                echoMode: TextInput.Password
                placeholderText: "Mật khẩu"
                color: "white"; placeholderTextColor: "#99d6e6ff"
                leftPadding: 16; rightPadding: 16; font.pixelSize: 15
                focus: true
                enabled: !root.busy
                background: Rectangle {
                    radius: 23; color: "#66000000"
                    border.width: password.activeFocus ? 2 : 1
                    border.color: password.activeFocus ? root.accent : "#4dd6e6ff"
                    Behavior on border.color { ColorAnimation { duration: 150 } }
                }
                onAccepted: root.login()
            }

            Button {
                id: go
                width: parent.width; height: 46
                text: root.busy ? "Đang đăng nhập…" : "Đăng nhập"
                enabled: !root.busy
                onClicked: root.login()
                contentItem: Text {
                    text: go.text; color: "#04121f"
                    font.pixelSize: 15; font.weight: Font.DemiBold
                    horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    radius: 23
                    gradient: Gradient {
                        orientation: Gradient.Horizontal
                        GradientStop { position: 0.0; color: go.hovered ? "#7cccff" : root.accent }
                        GradientStop { position: 1.0; color: go.hovered ? "#3aa0ff" : "#1e90ff" }
                    }
                    opacity: go.enabled ? 1.0 : 0.6
                }
            }

            Text {
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
                height: 18
                text: keyboard.capsLock ? "Caps Lock đang bật" : root.message
                color: "#ffd166"; font.pixelSize: 13
            }
        }
    }

    // Đổi người dùng
    Column {
        x: 28; anchors.bottom: parent.bottom; anchors.bottomMargin: 28
        spacing: 8
        visible: users.count > 1
        Repeater {
            model: userModel
            Button {
                id: ub
                required property string name
                required property int index
                text: name; width: 170; height: 36
                onClicked: { root.userIndex = index; password.clear(); password.forceActiveFocus() }
                contentItem: Text {
                    text: ub.text; color: "white"; font.pixelSize: 13
                    horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    radius: 18
                    color: ub.index === root.userIndex ? "#cc1e6fd9" : (ub.hovered ? "#66ffffff" : "#40ffffff")
                    border.color: "#33ffffff"
                }
            }
        }
    }

    // Phiên làm việc và nút nguồn
    Row {
        anchors.right: parent.right; anchors.bottom: parent.bottom
        anchors.rightMargin: 28; anchors.bottomMargin: 28
        spacing: 10
        ComboBox {
            id: session
            width: 190; height: 36
            model: sessionModel; textRole: "name"
            currentIndex: sessionModel.lastIndex
        }
        Repeater {
            model: [
                { label: "Ngủ", ok: sddm.canSuspend, act: 0 },
                { label: "Khởi động lại", ok: sddm.canReboot, act: 1 },
                { label: "Tắt máy", ok: sddm.canPowerOff, act: 2 }
            ]
            Button {
                id: pb
                required property var modelData
                visible: modelData.ok
                text: modelData.label; height: 36
                leftPadding: 18; rightPadding: 18
                onClicked: {
                    if (modelData.act === 0) sddm.suspend()
                    else if (modelData.act === 1) sddm.reboot()
                    else sddm.powerOff()
                }
                contentItem: Text {
                    text: pb.text; color: "white"; font.pixelSize: 13
                    horizontalAlignment: Text.AlignHCenter; verticalAlignment: Text.AlignVCenter
                }
                background: Rectangle {
                    radius: 18
                    color: pb.hovered ? "#66ffffff" : "#40ffffff"
                    border.color: "#33ffffff"
                    Behavior on color { ColorAnimation { duration: 120 } }
                }
            }
        }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            root.busy = false
            root.message = "Sai mật khẩu, hãy thử lại."
            password.clear()
            password.forceActiveFocus()
        }
    }
}
