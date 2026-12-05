import QtQuick
import QtQuick.Templates as T

T.Menu {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)
    padding: 4
    overlap: 2

    delegate: MenuItem { }

    contentItem: ListView {
        implicitHeight: contentHeight
        model: control.contentModel
        interactive: Window.window ? contentHeight + control.topPadding + control.bottomPadding > Window.window.height : false
        clip: true
        currentIndex: control.currentIndex
        T.ScrollIndicator.vertical: T.ScrollIndicator { }
    }

    background: Rectangle {
        implicitWidth: 180
        implicitHeight: 36
        radius: CutefishTheme.popupRadius
        color: CutefishTheme.popupSurface(control.palette)
        border.width: 1
        border.color: CutefishTheme.borderColor(control.palette)
    }
}
