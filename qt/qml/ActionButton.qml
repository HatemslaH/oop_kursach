import QtQuick
import QtQuick.Controls

Button {
    id: b
    hoverEnabled: true
    property string symbol: ""
    property bool flatStyle: false
    property bool tonal: false
    property bool danger: false
    property color foreground: !enabled ? Qt.alpha(win.ink, .38) : danger ? (flatStyle ? win.errorColor : win.dark ? "#690005" : "white") : flatStyle ? win.primary : tonal ? win.textOnSecondary : win.textOnPrimary
    padding: 16
    topPadding: 0
    bottomPadding: 0
    implicitHeight: 44
    implicitWidth: contentItem.implicitWidth + 32
    contentItem: Row {
        spacing: 8
        Glyph {
            visible: !!b.symbol
            text: b.symbol
            size: 20
            color: b.foreground
            height: parent.height
        }
        LabelText {
            text: b.text
            size: 15
            strong: true
            color: b.foreground
            height: parent.height
        }
    }
    background: Rectangle {
        radius: 9
        color: b.flatStyle ? "transparent" : !b.enabled ? Qt.alpha(win.ink, .12) : b.danger ? win.errorColor : b.tonal ? win.secondary : win.primary
        border.color: win.primary
        border.width: b.visualFocus ? 2 : 0
        Rectangle {
            anchors.fill: parent
            radius: 9
            color: b.foreground
            opacity: b.down ? .28 : b.hovered ? .17 : 0
            Behavior on opacity {
                NumberAnimation {
                    duration: 110
                }
            }
        }
    }
}
