import QtQuick
import QtQuick.Templates as T

T.ToolBar {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 6

    background: Rectangle {
        implicitHeight: 42
        color: control.palette.window
        Rectangle {
            width: parent.width
            height: 1
            anchors.bottom: parent.bottom
            color: CutefishTheme.borderColor(control.palette)
        }
    }
}
