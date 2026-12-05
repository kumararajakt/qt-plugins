import QtQuick
import QtQuick.Templates as T

T.Slider {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitHandleWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitHandleHeight + topPadding + bottomPadding)
    padding: 6

    background: Rectangle {
        x: control.leftPadding + (control.horizontal ? 0 : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.vertical ? 0 : (control.availableHeight - height) / 2)
        implicitWidth: control.horizontal ? 200 : 4
        implicitHeight: control.horizontal ? 4 : 200
        width: control.horizontal ? control.availableWidth : implicitWidth
        height: control.horizontal ? implicitHeight : control.availableHeight
        radius: 2
        color: CutefishTheme.subtleFill(control.palette)

        Rectangle {
            x: control.horizontal ? 0 : 0
            y: control.vertical ? control.visualPosition * parent.height : 0
            width: control.horizontal ? control.visualPosition * parent.width : parent.width
            height: control.horizontal ? parent.height : (1.0 - control.visualPosition) * parent.height
            radius: 2
            color: control.palette.highlight
        }
    }

    handle: Rectangle {
        x: control.leftPadding + (control.horizontal ? control.visualPosition * (control.availableWidth - width) : (control.availableWidth - width) / 2)
        y: control.topPadding + (control.vertical ? control.visualPosition * (control.availableHeight - height) : (control.availableHeight - height) / 2)
        implicitWidth: 16
        implicitHeight: 16
        radius: 8
        color: "#FFFFFF"
        border.width: 1
        border.color: control.pressed ? control.palette.highlight : CutefishTheme.borderColor(control.palette)
    }
}
