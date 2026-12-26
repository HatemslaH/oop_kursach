import QtQuick

Column {
    id: details
    required property var personData
    property var exams: win.dataSet.examination.filter(e => e.conscript_id === personData.id)
    width: parent.width
    Rectangle {
        width: parent.width
        height: 73
        radius: 12
        color: win.secondary
        Row {
            x: 16
            y: 12
            Repeater {
                model: ["Статус", "Категория годности"]
                Column {
                    width: (details.width - 32) / 2
                    spacing: 4
                    LabelText {
                        text: modelData
                        size: 14
                        color: win.textOnSecondary
                        height: 20
                    }
                    LabelText {
                        text: index ? win.category(details.personData) : win.statuses[details.personData.status] ?? ""
                        strong: true
                        size: 20
                        color: win.primary
                        height: 25
                    }
                }
            }
        }
    }
    Item {
        height: 16
        width: 1
    }
    Repeater {
        model: ["birth_date", "address", "education", "specialty_code"]
        Item {
            width: details.width
            visible: !!details.personData[modelData]
            height: Math.max(24, val.implicitHeight) + 10
            LabelText {
                y: 5
                text: ["Дата рождения", "Адрес", "Образование", "ВУС"][index]
                color: win.muted
                size: 14
            }
            LabelText {
                id: val
                x: 136
                y: 5
                width: parent.width - x
                text: details.personData[modelData] ?? ""
            }
        }
    }
    Item {
        height: 36
        width: parent.width
        Rectangle {
            y: 18
            height: 1
            width: parent.width
            color: win.line
        }
    }
    LabelText {
        text: "Осмотры"
        size: 20
        strong: true
        height: 25
    }
    LabelText {
        visible: !details.exams.length
        text: "Осмотров пока нет"
        size: 14
        color: win.muted
        height: 36
    }
    Repeater {
        model: details.exams
        Column {
            width: details.width
            property var doctor: win.dataSet.doctor.find(r => r.id === modelData.doctor_id) ?? {}
            Item {
                width: parent.width
                height: index ? 32 : 16
                Rectangle {
                    visible: index > 0
                    y: 16
                    height: 1
                    width: parent.width
                    color: win.line
                }
            }
            Item {
                width: parent.width
                height: 24
                LabelText {
                    text: modelData.exam_date
                    color: win.muted
                    size: 14
                }
                LabelText {
                    anchors.right: parent.right
                    text: "Категория " + win.categories[modelData.partial_fitness]
                    color: win.primary
                    size: 14
                    strong: true
                }
            }
            LabelText {
                text: parent.doctor.fullName ?? ""
                width: parent.width
                strong: true
                height: 24
            }
            LabelText {
                text: win.specialties[parent.doctor.specialty] ?? ""
                size: 14
                color: win.muted
                height: 20
            }
            Item {
                height: 8
                width: 1
            }
            LabelText {
                text: modelData.conclusion
                width: parent.width
                lineHeight: 24
                lineHeightMode: Text.FixedHeight
            }
        }
    }
}
