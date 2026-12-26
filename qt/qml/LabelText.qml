import QtQuick

Text {
    property int size: 16
    property bool strong: false
    color: win.ink
    font.family: Qt.platform.os === "windows" ? "Arial" : "Liberation Sans"
    font.pixelSize: size
    font.bold: strong
    textFormat: Text.PlainText
    verticalAlignment: Text.AlignVCenter
    wrapMode: Text.Wrap
}
