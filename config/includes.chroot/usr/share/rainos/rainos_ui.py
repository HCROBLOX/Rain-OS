"""Phần giao diện dùng chung: nạp ui.css theo chế độ sáng/tối và giữ cửa sổ vừa màn hình."""
import configparser
import os

SHARE = os.path.dirname(os.path.abspath(__file__))
CONF = os.path.expanduser("~/.config")
_keep = []


def mode():
    """'light' hoặc 'dark', theo bảng màu KDE đang dùng; chưa có thì theo rainos-style."""
    ini = configparser.ConfigParser(strict=False, interpolation=None)
    try:
        ini.read(os.path.join(CONF, "kdeglobals"), encoding="utf-8")
        scheme = ini.get("General", "ColorScheme", fallback="").lower()
    except (configparser.Error, UnicodeDecodeError):
        scheme = ""
    if scheme:
        # WhiteSur sáng tên là "WhiteSur", không có chữ Light
        return "dark" if "dark" in scheme else "light"
    try:
        with open(os.path.join(CONF, "rainos-style")) as f:
            return "light" if "light" in f.read().split() else "dark"
    except OSError:
        return "dark"


def stylesheet(which):
    text = ""
    for name in ("ui-%s.css" % which, "ui.css"):
        with open(os.path.join(SHARE, name), encoding="utf-8") as f:
            text += f.read()
    return text.encode("utf-8")


def load():
    """Gọi sau khi đã gi.require_version. Đổi sáng/tối thì cửa sổ đang mở đổi theo."""
    from gi.repository import Gdk, Gio, Gtk
    provider = Gtk.CssProvider()

    def apply(*_a):
        try:
            provider.load_from_data(stylesheet(mode()))
        except Exception as exc:  # thiếu file hoặc CSS lỗi: giữ giao diện hệ thống
            print("rainos_ui:", exc)

    apply()
    Gtk.StyleContext.add_provider_for_screen(
        Gdk.Screen.get_default(), provider, Gtk.STYLE_PROVIDER_PRIORITY_APPLICATION)
    for name in ("kdeglobals", "rainos-style"):
        monitor = Gio.File.new_for_path(os.path.join(CONF, name)).monitor_file(
            Gio.FileMonitorFlags.WATCH_MOVES, None)
        monitor.connect("changed", apply)
        _keep.append(monitor)


def clamp(w, h, area_w, area_h, margin=48):
    return min(w, area_w - margin), min(h, area_h - margin)


def fit(win, w, h):
    """Đặt cỡ cửa sổ, không vượt vùng làm việc (1366x768 ở 150% chỉ còn khoảng 910x510)."""
    from gi.repository import Gdk
    disp = Gdk.Display.get_default()
    mon = disp.get_primary_monitor() or disp.get_monitor(0)
    if mon:
        area = mon.get_workarea()
        w, h = clamp(w, h, area.width, area.height)
    win.set_default_size(w, h)
