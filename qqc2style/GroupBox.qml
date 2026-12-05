import QtQuick
import QtQuick.Templates as T

T.GroupBox {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding,
                            implicitLabelWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    spacing: 6
    padding: 12
    topPadding: padding + (implicitLabelWidth > 0 ? label.implicitHeight + spacing : 0)

    label: Text {
        x: control.leftPadding
        width: control.availableWidth
        text: control.title
        font: control.font
        color: control.palette.windowText
        elide: Text.ElideRight
    }

    background: Rectangle {
        y: control.topPadding - control.bottomPadding
        width: parent.width
        height: parent.height - control.topPadding + control.bottomPadding
        color: CutefishTheme.subtleFill(control.palette)
        border.color: CutefishTheme.borderColor(control.palette)
        border.width: 1
        radius: CutefishTheme.radius
    }
}
