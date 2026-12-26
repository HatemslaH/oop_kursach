import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

Flickable {
    id: page
    contentHeight: Math.max(height, paper.height)
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    ScrollBar.vertical: ScrollBar {}
    Rectangle {
        id: paper
        width: Math.min(640, page.width)
        height: body.height + 52
        x: (page.width - width) / 2
        y: (page.contentHeight - height) / 2
        color: win.surface
        radius: 16
        border.color: win.line
        Column {
            id: body
            x: 28
            y: 28
            width: parent.width - 56
            spacing: 16
            Column {
                width: parent.width
                spacing: 6
                Glyph {
                    text: Icons.account_balance_outlined
                    size: 32
                    color: win.primary
                    height: 44
                    verticalAlignment: Text.AlignTop
                }
                LabelText {
                    text: "Карточка военкомата"
                    size: 26
                    strong: true
                    width: parent.width
                    minimumPixelSize: 18
                    fontSizeMode: Text.HorizontalFit
                    height: 34
                }
                LabelText {
                    text: "Контактные данные комиссариата"
                    color: win.muted
                    font.letterSpacing: 0.5
                    width: parent.width
                    height: 24
                }
            }
            Field {
                id: nameField
                objectName: "card_name"
                label: "Название"
                symbol: Icons.business
            }
            Field {
                id: address
                label: "Адрес"
                symbol: Icons.location_on_outlined
            }
            Field {
                id: phone
                label: "Телефон"
                symbol: Icons.phone_outlined
            }
            Row {
                anchors.right: parent.right
                spacing: 8
                property bool dirty: nameField.text !== win.dataSet.card.name || address.text !== win.dataSet.card.address || phone.text !== win.dataSet.card.phone
                ActionButton {
                    text: "Сбросить"
                    flatStyle: true
                    visible: parent.dirty
                    onClicked: page.reset()
                }
                ActionButton {
                    text: "Сохранить"
                    objectName: "card_save"
                    enabled: parent.dirty
                    onClicked: win.feedback(registry.apply("card", {
                        name: nameField.text,
                        address: address.text,
                        phone: phone.text
                    }))
                }
            }
        }
    }
    function reset() {
        nameField.text = win.dataSet.card.name;
        address.text = win.dataSet.card.address;
        phone.text = win.dataSet.card.phone;
    }
    Component.onCompleted: reset()
}
