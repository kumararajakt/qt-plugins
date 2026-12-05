import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl

T.ToolButton {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 6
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
               : (control.checked || control.highlighted)
                 ? control.palette.highlight
                 : control.palette.buttonText
    }

    background: Rectangle {
        implicitWidth: 34
        implicitHeight: 34
        radius: CutefishTheme.radius
        color: {
            if (control.down)
                return CutefishTheme.pressFill(control.palette)
            if (control.checked)
                return Qt.rgba(control.palette.highlight.r, control.palette.highlight.g, control.palette.highlight.b, 0.16)
            if (control.hovered)
                return CutefishTheme.hoverFill(control.palette)
            return "transparent"
        }
        Behavior on color { ColorAnimation { duration: CutefishTheme.animDuration } }
    }
}
