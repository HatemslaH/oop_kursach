import QtQuick
import QtQuick.Controls

TextField {
    id: field
    hoverEnabled: true
    property string label: ""
    property string symbol: ""
    property string error: ""
    property bool floating: activeFocus || text.length > 0
    width: parent.width
    height: 56
    leftPadding: symbol ? 52 : 20
    rightPadding: 16
    color: win.ink
    font.family: win.font.family
    font.pixelSize: 16
    font.letterSpacing: 0.15
    selectByMouse: true
    selectionColor: win.selected
    selectedTextColor: win.ink
    Accessible.name: label
    LabelText {
        visible: !!field.error
        x: 16
        y: field.height
        size: 12
        color: win.errorColor
        text: field.error
    }
    background: Rectangle {
        radius: 9
        color: win.surface
        border.width: field.activeFocus ? 2 : 1
        border.color: field.error ? win.errorColor : (field.activeFocus || field.hovered) ? win.primary : win.outline
        Glyph {
            x: 0
            width: 48
            height: parent.height
            text: field.symbol
            color: win.muted
        }
        Rectangle {
            x: field.floating ? 16 : field.leftPadding - 4
            y: field.floating ? -8 : (parent.height - height) / 2
            visible: !!field.label
            color: win.surface
            width: caption.width + 8
            height: caption.height
            LabelText {
                id: caption
                x: 4
                text: field.label
                size: field.floating ? 12 : 16
                color: field.error ? win.errorColor : field.floating ? win.primary : win.muted
            }
            Behavior on y {
                NumberAnimation {
                    duration: 130
                }
            }
        }
    }
}
