import QtQuick
import QtQuick.Templates as T

T.Switch {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             Math.max(implicitContentHeight, implicitIndicatorHeight) + topPadding + bottomPadding)
    padding: 6
    spacing: 8

    indicator: Rectangle {
        implicitWidth: 40
        implicitHeight: 22
        x: control.leftPadding
        y: parent.height / 2 - height / 2
        radius: height / 2
        color: control.checked
               ? control.palette.highlight
               : (control.hovered ? CutefishTheme.hoverFill(control.palette) : CutefishTheme.subtleFill(control.palette))
        border.width: control.checked ? 0 : 1
        border.color: CutefishTheme.borderColor(control.palette)
        opacity: control.enabled ? 1.0 : 0.5

        Behavior on color { ColorAnimation { duration: CutefishTheme.animDuration } }

        Rectangle {
            x: control.checked ? parent.width - width - 3 : 3
            y: 3
            width: 16
            height: 16
            radius: 8
            color: "#FFFFFF"
            Behavior on x { NumberAnimation { duration: CutefishTheme.animDuration; easing.type: Easing.OutCubic } }
        }
    }

    contentItem: Text {
        leftPadding: control.indicator && !control.mirrored ? control.indicator.width + control.spacing : 0
        rightPadding: control.indicator && control.mirrored ? control.indicator.width + control.spacing : 0
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.windowText : control.palette.placeholderText
        verticalAlignment: Text.AlignVCenter
    }
}
