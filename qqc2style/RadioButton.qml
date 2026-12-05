import QtQuick
import QtQuick.Templates as T

T.RadioButton {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             Math.max(implicitContentHeight, implicitIndicatorHeight) + topPadding + bottomPadding)
    padding: 6
    spacing: 8

    indicator: Rectangle {
        implicitWidth: 18
        implicitHeight: 18
        x: control.leftPadding
        y: parent.height / 2 - height / 2
        radius: width / 2
        color: control.checked
               ? control.palette.highlight
               : (control.hovered ? CutefishTheme.hoverFill(control.palette) : CutefishTheme.controlSurface(control.palette))
        border.width: control.checked ? 0 : 1
        border.color: control.visualFocus ? control.palette.highlight : CutefishTheme.borderColor(control.palette)
        opacity: control.enabled ? 1.0 : 0.5

        Behavior on color { ColorAnimation { duration: CutefishTheme.animDuration } }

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
        leftPadding: control.indicator && !control.mirrored ? control.indicator.width + control.spacing : 0
        rightPadding: control.indicator && control.mirrored ? control.indicator.width + control.spacing : 0
        text: control.text
        font: control.font
        color: control.enabled ? control.palette.windowText : control.palette.placeholderText
        verticalAlignment: Text.AlignVCenter
    }
}
