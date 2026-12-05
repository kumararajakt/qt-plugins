pragma Singleton
import QtQuick

QtObject {
    readonly property int radius: 8
    readonly property int smallRadius: 5
    readonly property int popupRadius: 10
    readonly property int animDuration: 120

    function isDark(pal) {
        return pal.window.hslLightness < 0.5
    }

    function borderColor(pal) {
        return isDark(pal) ? Qt.rgba(1, 1, 1, 0.14) : Qt.rgba(0, 0, 0, 0.12)
    }

    function subtleFill(pal) {
        return isDark(pal) ? Qt.rgba(1, 1, 1, 0.08) : Qt.rgba(0, 0, 0, 0.05)
    }

    function hoverFill(pal) {
        return isDark(pal) ? Qt.rgba(1, 1, 1, 0.12) : Qt.rgba(0, 0, 0, 0.07)
    }

    function pressFill(pal) {
        return isDark(pal) ? Qt.rgba(1, 1, 1, 0.18) : Qt.rgba(0, 0, 0, 0.12)
    }

    function controlSurface(pal) {
        return isDark(pal) ? Qt.lighter(pal.window, 1.25) : "#FFFFFF"
    }

    function popupSurface(pal) {
        return isDark(pal) ? Qt.lighter(pal.window, 1.18) : "#FFFFFF"
    }
}
