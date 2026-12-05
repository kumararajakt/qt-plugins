import QtQuick
import QtQuick.Templates as T

T.ComboBox {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding,
                             implicitIndicatorHeight + topPadding + bottomPadding)
    leftPadding: 12
    rightPadding: 28
    topPadding: 6
    bottomPadding: 6

    delegate: ItemDelegate {
        width: ListView.view ? ListView.view.width : control.width
        text: control.textRole ? (Array.isArray(control.model) ? modelData[control.textRole] : model[control.textRole]) : modelData
        palette.text: control.palette.text
        palette.highlightedText: control.palette.highlightedText
        highlighted: control.highlightedIndex === index
        hoverEnabled: control.hoverEnabled
    }

    indicator: Canvas {
        x: control.mirrored ? control.padding : control.width - width - 10
        y: control.topPadding + (control.availableHeight - height) / 2
        width: 10
        height: 6
        property color strokeColor: control.enabled ? control.palette.windowText : control.palette.placeholderText
        onStrokeColorChanged: requestPaint()
        onPaint: {
            var ctx = getContext("2d")
            ctx.reset()
            ctx.strokeStyle = strokeColor
            ctx.lineWidth = 1.6
            ctx.lineCap = "round"
            ctx.lineJoin = "round"
            ctx.beginPath()
            ctx.moveTo(1, 1)
            ctx.lineTo(width / 2, height - 1)
            ctx.lineTo(width - 1, 1)
            ctx.stroke()
        }
    }

    contentItem: Text {
        text: control.displayText
        font: control.font
        color: control.enabled ? control.palette.text : control.palette.placeholderText
        verticalAlignment: Text.AlignVCenter
        elide: Text.ElideRight
    }

    background: Rectangle {
        implicitWidth: 140
        implicitHeight: 34
        radius: CutefishTheme.radius
        color: control.down ? CutefishTheme.pressFill(control.palette)
             : control.hovered ? CutefishTheme.hoverFill(control.palette)
             : CutefishTheme.controlSurface(control.palette)
        border.width: control.visualFocus ? 2 : 1
        border.color: control.visualFocus ? control.palette.highlight : CutefishTheme.borderColor(control.palette)
    }

    popup: T.Popup {
        y: control.height + 4
        width: control.width
        implicitHeight: contentItem.implicitHeight + topPadding + bottomPadding
        padding: 4

        contentItem: ListView {
            clip: true
            implicitHeight: contentHeight
            model: control.popup.visible ? control.delegateModel : null
            currentIndex: control.highlightedIndex
            T.ScrollIndicator.vertical: T.ScrollIndicator { }
        }

        background: Rectangle {
            radius: CutefishTheme.popupRadius
            color: CutefishTheme.popupSurface(control.palette)
            border.width: 1
            border.color: CutefishTheme.borderColor(control.palette)
        }
    }
}
