// Báo "covered" khi có cửa sổ đang phóng to (không thu nhỏ) trên màn hình ảo hiện tại.
// Lọc theo màn hình không dùng được ở đây (ảnh nền không biết mình nằm trên màn hình nào) nên
// có cửa sổ phóng to ở bất kỳ màn hình nào thì mưa dừng ở mọi màn hình: an toàn, chỉ hơi dè dặt.
import QtQuick
import org.kde.taskmanager as TaskManager

Item {
    readonly property bool covered: tasks.count > 0

    TaskManager.TasksModel {
        id: tasks
        groupMode: TaskManager.TasksModel.GroupDisabled
        filterByVirtualDesktop: true
        filterByActivity: true
        filterMinimized: true       // bỏ cửa sổ đã thu nhỏ
        filterNotMaximized: true    // chỉ giữ cửa sổ đang phóng to
    }
}
