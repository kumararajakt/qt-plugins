import QtQuick
import QtQuick.Templates as T

T.SpinBox {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            contentItem.implicitWidth + 2 * padding + up.implicitIndicatorWidth + down.implicitIndicatorWidth)
    implicitHeight: Math.max(implicitContentHeight + topPadding + bottomPadding,
                             implicitBackgroundHeight,
                             up.implicitIndicatorHeight,
                             down.implicitIndicatorHeight)
    padding: 6
    leftPadding: padding + (control.mirrored ? (up.indicator ? up.indicator.width : 0) : (down.indicator ? down.indicator.width : 0))
    rightPadding: padding + (control.mirrored ? (down.indicator ? down.indicator.width : 0) : (up.indicator ? up.indicator.width : 0))

    contentItem: TextInput {
        text: control.displayText
        font: control.font
        color: control.enabled ? control.palette.text : control.palette.placeholderText
        selectionColor: control.palette.highlight
        selectedTextColor: control.palette.highlightedText
        horizontalAlignment: Qt.AlignHCenter
        verticalAlignment: Qt.AlignVCenter
        readOnly: !control.editable
        validator: control.validator
        inputMethodHints: control.inputMethodHints
    }

    up.indicator: Rectangle {
        x: control.mirrored ? 0 : parent.width - width
        height: parent.height
        implicitWidth: 28
        implicitHeight: 32
        radius: CutefishTheme.radius
        color: control.up.pressed ? CutefishTheme.pressFill(control.palette)
             : control.up.hovered ? CutefishTheme.hoverFill(control.palette)
             : "transparent"
        Text {
            anchors.centerIn: parent
            text: "+"
            font.pixelSize: 15
            color: control.enabled && control.up.enabled ? control.palette.text : control.palette.placeholderText
        }
    }

    down.indicator: Rectangle {
        x: control.mirrored ? parent.width - width : 0
        height: parent.height
        implicitWidth: 28
        implicitHeight: 32
        radius: CutefishTheme.radius
        color: control.down.pressed ? CutefishTheme.pressFill(control.palette)
             : control.down.hovered ? CutefishTheme.hoverFill(control.palette)
             : "transparent"
        Text {
            anchors.centerIn: parent
            text: "−"
            font.pixelSize: 15
            color: control.enabled && control.down.enabled ? control.palette.text : control.palette.placeholderText
        }
    }

    background: Rectangle {
        implicitWidth: 120
        implicitHeight: 34
        radius: CutefishTheme.radius
        color: control.palette.base
        border.width: control.activeFocus ? 2 : 1
        border.color: control.activeFocus ? control.palette.highlight : CutefishTheme.borderColor(control.palette)
    }
}
