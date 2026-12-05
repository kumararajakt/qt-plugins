import QtQuick
import QtQuick.Templates as T
import QtQuick.Controls.impl

T.ItemDelegate {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)
    padding: 8
    leftPadding: 12
    rightPadding: 12
    spacing: 8

    contentItem: IconLabel {
        spacing: control.spacing
        mirrored: control.mirrored
        display: control.display
        alignment: control.display === IconLabel.IconOnly || control.display === IconLabel.TextUnderIcon ? Qt.AlignCenter : Qt.AlignLeft
        icon: control.icon
        text: control.text
        font: control.font
        color: !control.enabled ? control.palette.placeholderText
             : control.highlighted ? control.palette.highlightedText
             : control.palette.text
    }

    background: Rectangle {
        implicitHeight: 36
        radius: 6
        color: control.highlighted ? control.palette.highlight
             : control.down ? CutefishTheme.pressFill(control.palette)
             : control.hovered ? CutefishTheme.hoverFill(control.palette)
             : "transparent"
    }
}
