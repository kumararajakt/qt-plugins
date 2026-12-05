import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl

T.Button {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 8
    leftPadding: 14
    rightPadding: 14
    spacing: 6

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        icon: control.icon
        text: control.text
        font: control.font
        color: !control.enabled
               ? control.palette.placeholderText
               : (control.highlighted || control.checked)
                 ? control.palette.highlightedText
                 : control.palette.buttonText
    }

    background: Rectangle {
        implicitWidth: 80
        implicitHeight: 32
        radius: CutefishTheme.radius
        color: {
            if (control.flat && !control.down && !control.checked && !control.hovered)
                return "transparent"
            if (control.highlighted || control.checked)
                return control.down ? Qt.darker(control.palette.highlight, 1.15)
                     : control.hovered ? Qt.lighter(control.palette.highlight, 1.1)
                     : control.palette.highlight
            if (control.down)
                return CutefishTheme.pressFill(control.palette)
            if (control.hovered)
                return CutefishTheme.hoverFill(control.palette)
            return CutefishTheme.controlSurface(control.palette)
        }
        border.width: (control.flat || control.highlighted || control.checked) ? 0 : 1
        border.color: control.visualFocus
                      ? control.palette.highlight
                      : CutefishTheme.borderColor(control.palette)
        opacity: control.enabled ? 1.0 : 0.55

        Behavior on color { ColorAnimation { duration: CutefishTheme.animDuration } }
    }
}
