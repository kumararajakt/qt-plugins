import QtQuick
import QtQuick.Templates as T

T.RadioDelegate {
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
        implicitWidth: 18
        implicitHeight: 18
        x: control.mirrored ? control.leftPadding : control.width - width - control.rightPadding
        y: control.topPadding + (control.availableHeight - height) / 2
        radius: 9
        color: control.checked ? control.palette.highlight : CutefishTheme.controlSurface(control.palette)
        border.width: control.checked ? 0 : 1
        border.color: CutefishTheme.borderColor(control.palette)

        Rectangle {
            width: 7
            height: 7
            radius: 3.5
            anchors.centerIn: parent
            color: control.palette.highlightedText
            visible: control.checked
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
