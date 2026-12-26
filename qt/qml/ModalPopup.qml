import QtQuick
import QtQuick.Controls

Popup {
    parent: Overlay.overlay
    anchors.centerIn: parent
    modal: true
    dim: true
    focus: true
    closePolicy: Popup.CloseOnEscape | Popup.CloseOnPressOutside

    Overlay.modal: Rectangle {
        color: win.dark ? "#99000000" : "#75000000"
    }
    background: Rectangle {
        color: win.surface
        radius: 16
        border.color: win.line
    }
}
