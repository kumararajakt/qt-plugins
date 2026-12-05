import QtQuick
import QtQuick.Templates as T

T.Dialog {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding,
                            implicitHeaderWidth, implicitFooterWidth)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding
                             + (implicitHeaderHeight > 0 ? implicitHeaderHeight + spacing : 0)
                             + (implicitFooterHeight > 0 ? implicitFooterHeight + spacing : 0))
    padding: 16

    header: Label {
        text: control.title
        visible: control.title
        elide: Label.ElideRight
        font.bold: true
        font.pointSize: control.font.pointSize * 1.15
        padding: 16
        bottomPadding: 0
        color: control.palette.windowText
    }

    footer: DialogButtonBox {
        visible: count > 0
    }

    background: Rectangle {
        radius: CutefishTheme.popupRadius
        color: CutefishTheme.popupSurface(control.palette)
        border.width: 1
        border.color: CutefishTheme.borderColor(control.palette)
    }
}
