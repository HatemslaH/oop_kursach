import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

ComboBox {
    id: box
    hoverEnabled: true
    property string label: ""
    property string error: ""
    width: parent.width
    height: 56
    leftPadding: 20
    rightPadding: 42
    Accessible.name: label
    contentItem: LabelText {
        text: box.currentIndex < 0 ? box.label : box.displayText
        strong: box.currentIndex >= 0
        color: box.currentIndex < 0 ? win.muted : win.ink
        wrapMode: Text.NoWrap
        elide: Text.ElideRight
    }
    indicator: Glyph {
        x: box.width - 40
        height: box.height
        text: Icons.arrow_drop_down
        color: win.muted
    }
    LabelText {
        visible: !!box.error
        x: 16
        y: box.height
        size: 12
        color: win.errorColor
        text: box.error
    }
    background: Rectangle {
        radius: 9
        color: win.surface
        border.color: box.error ? win.errorColor : (box.activeFocus || box.hovered) ? win.primary : win.outline
        border.width: box.activeFocus ? 2 : 1
        Rectangle {
            x: 16
            y: -8
            visible: box.currentIndex >= 0
            color: win.surface
            width: title.width + 8
            height: title.height
            LabelText {
                id: title
                x: 4
                text: box.label
                size: 12
                color: win.primary
            }
        }
    }
    delegate: ItemDelegate {
        hoverEnabled: true
        objectName: box.objectName + "Option" + index
        width: box.width
        height: 48
        contentItem: LabelText {
            text: modelData
            elide: Text.ElideRight
            wrapMode: Text.NoWrap
        }
        background: Rectangle {
            color: parent.hovered || index === box.highlightedIndex ? win.selected : win.surface
        }
    }
    popup: Popup {
        y: box.height + 2
        width: box.width
        padding: 1
        margins: 12
        modal: true
        Overlay.modal: Rectangle {
            color: "transparent"
        }
        implicitHeight: Math.min(win.height - 32, 320, list.contentHeight + 2)
        contentItem: ListView {
            id: list
            clip: true
            model: box.delegateModel
            currentIndex: box.highlightedIndex
            ScrollBar.vertical: ScrollBar {}
        }
        background: Rectangle {
            radius: 9
            color: win.surface
            border.color: win.outline
        }
    }
}
