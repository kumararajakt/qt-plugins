import QtQuick
import QtQuick.Templates as T

T.ProgressBar {
    id: control
    implicitWidth: Math.max(implicitBackgroundWidth + leftInset + rightInset,
                            implicitContentWidth + leftPadding + rightPadding)
    implicitHeight: Math.max(implicitBackgroundHeight + topInset + bottomInset,
                             implicitContentHeight + topPadding + bottomPadding)

    background: Rectangle {
        implicitWidth: 200
        implicitHeight: 6
        radius: 3
        color: CutefishTheme.subtleFill(control.palette)
    }

    contentItem: Item {
        implicitWidth: 200
        implicitHeight: 6

        Rectangle {
            width: control.indeterminate ? parent.width * 0.35 : control.visualPosition * parent.width
            height: parent.height
            radius: 3
            color: control.palette.highlight
            x: control.indeterminate ? (indeterminateAnim.running ? indeterminatePos : 0) : 0

            property real indeterminatePos: 0
            SequentialAnimation on indeterminatePos {
                id: indeterminateAnim
                running: control.indeterminate && control.visible
                loops: Animation.Infinite
                NumberAnimation { from: 0; to: control.width * 0.65; duration: 750; easing.type: Easing.InOutQuad }
                NumberAnimation { from: control.width * 0.65; to: 0; duration: 750; easing.type: Easing.InOutQuad }
            }
        }
    }
}
