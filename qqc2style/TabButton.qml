import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl

T.TabButton {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 8
    leftPadding: 14
    rightPadding: 14

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        icon: control.icon
        text: control.text
        font: control.font
        color: !control.enabled ? control.palette.placeholderText
             : control.checked ? control.palette.buttonText
             : control.palette.windowText
    }

    background: Rectangle {
        implicitHeight: 32
        radius: CutefishTheme.radius - 2
        color: control.checked
               ? CutefishTheme.controlSurface(control.palette)
               : (control.hovered ? CutefishTheme.hoverFill(control.palette) : "transparent")
        Behavior on color { ColorAnimation { duration: CutefishTheme.animDuration } }
    }
}
