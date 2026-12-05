import QtQuick
import QtQuick.Templates as T

T.CheckBox {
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
        radius: CutefishTheme.smallRadius
        color: control.checkState !== Qt.Unchecked
               ? control.palette.highlight
               : (control.hovered ? CutefishTheme.hoverFill(control.palette) : CutefishTheme.controlSurface(control.palette))
        border.width: control.checkState !== Qt.Unchecked ? 0 : 1
        border.color: control.visualFocus ? control.palette.highlight : CutefishTheme.borderColor(control.palette)
        opacity: control.enabled ? 1.0 : 0.5

        Behavior on color { ColorAnimation { duration: CutefishTheme.animDuration } }

        Canvas {
            anchors.fill: parent
            visible: control.checkState !== Qt.Unchecked
            property color strokeColor: control.palette.highlightedText
            property int stateVal: control.checkState
            onStateValChanged: requestPaint()
            onStrokeColorChanged: requestPaint()
            onPaint: {
                var ctx = getContext("2d")
                ctx.reset()
                ctx.strokeStyle = strokeColor
                ctx.lineWidth = 2
                ctx.lineCap = "round"
                ctx.lineJoin = "round"
                ctx.beginPath()
                if (control.checkState === Qt.PartiallyChecked) {
                    ctx.moveTo(5, height / 2)
                    ctx.lineTo(width - 5, height / 2)
                } else {
                    ctx.moveTo(4.5, height * 0.52)
                    ctx.lineTo(width * 0.42, height * 0.72)
                    ctx.lineTo(width - 4.5, height * 0.30)
                }
                ctx.stroke()
            }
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
