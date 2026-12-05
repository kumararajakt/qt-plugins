import QtQuick
import QtQuick.Templates as T

T.ToolTip {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    margins: 6
    padding: 8

    contentItem: Text {
        text: control.text
        font: control.font
        color: control.palette.toolTipText
    }

    background: Rectangle {
        radius: CutefishTheme.smallRadius
        color: control.palette.toolTipBase
        border.width: 1
        border.color: CutefishTheme.borderColor(control.palette)
    }
}
