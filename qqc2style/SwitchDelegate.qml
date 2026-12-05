import QtQuick
import QtQuick.Templates as T

T.SwitchDelegate {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)
    padding: 8
    leftPadding: 12
    rightPadding: 12
    spacing: 10

    indicator: Rectangle {
        implicitWidth: 40
        implicitHeight: 22
        x: control.mirrored ? control.leftPadding : control.width - width - control.rightPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        radius: 11
        color: control.checked ? control.palette.highlight : CutefishTheme.subtleFill(control.palette)
        border.width: control.checked ? 0 : 1
        border.color: CutefishTheme.borderColor(control.palette)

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
        rightPadding: control.indicator && !control.mirrored ? control.indicator.width + control.spacing : 0
        leftPadding: control.indicator && control.mirrored ? control.indicator.width + control.spacing : 0
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.text : control.palette.placeholderText
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        implicitHeight: 38
        radius: 6
        color: control.down ? CutefishTheme.pressFill(control.palette)
             : control.hovered ? CutefishTheme.hoverFill(control.palette)
             : "transparent"
    }
}
