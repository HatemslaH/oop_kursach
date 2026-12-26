import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

Item {
    id: report
    property int tab: 0
    property var people: win.dataSet.conscript
    LabelText {
        text: "Отчёты"
        size: 26
        strong: true
        height: 34
    }
    Rectangle {
        id: tabs
        y: 46
        height: 48
        width: Math.min(780, parent.width)
        radius: 14
        color: win.surface
        border.color: win.line
        Rectangle {
            x: 4 + report.tab * width
            y: 4
            width: (tabs.width - 8) / 3
            height: 40
            radius: 10
            color: win.selected
            Behavior on x {
                NumberAnimation {
                    duration: 230
                    easing.type: Easing.InOutCubic
                }
            }
        }
        Row {
            x: 4
            y: 4
            Repeater {
                model: ["Годные без распределения", "Заполненность мест", "Карточка призывника"]
                AbstractButton {
                    id: segment
                    hoverEnabled: true
                    objectName: "report" + index
                    width: (tabs.width - 8) / 3
                    height: 40
                    enabled: index < 2 || report.people.length > 0
                    onClicked: report.tab = index
                    ToolTip.text: enabled ? modelData : "Сначала добавьте призывника"
                    ToolTip.visible: hovered && (!enabled || tabs.width < 720)
                    background: Rectangle {
                        color: win.primary
                        opacity: segment.down ? .26 : segment.hovered || segment.visualFocus ? .15 : 0
                        radius: 10
                    }
                    contentItem: Item {
                        Row {
                            anchors.centerIn: parent
                            spacing: 6
                            Glyph {
                                visible: index === report.tab
                                text: Icons.check
                                color: win.primary
                                size: 18
                            }
                            LabelText {
                                text: tabs.width < 720 ? ["Годные", "Места", "Карточка"][index] : modelData
                                size: 14
                                color: segment.enabled ? (index === report.tab ? win.textOnSelected : win.muted) : Qt.alpha(win.ink, .38)
                            }
                        }
                    }
                }
            }
        }
    }
    Item {
        id: reportBody
        y: 106
        width: parent.width
        height: parent.height - y
        clip: true
        Connections {
            target: report
            function onTabChanged() {
                transition.restart();
            }
        }
        ParallelAnimation {
            id: transition
            NumberAnimation {
                target: reportBody
                property: "opacity"
                from: 0
                to: 1
                duration: 240
                easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: reportBody
                property: "x"
                from: report.width * .035
                to: 0
                duration: 240
                easing.type: Easing.OutCubic
            }
        }
        Records {
            anchors.fill: parent
            visible: report.tab === 0
            rows: report.people.filter(r => r.status === 1 && (r.fitness === 0 || r.fitness === 1))
            kind: "unassigned"
            emptyText: "Нет годных призывников без распределения"
        }
        Records {
            anchors.fill: parent
            visible: report.tab === 1
            rows: win.dataSet.post
            kind: "occupancy"
            emptyText: "В частях пока нет мест службы"
        }
        Rectangle {
            anchors.fill: parent
            visible: report.tab === 2
            radius: 16
            color: win.surface
            border.color: win.line
            Flickable {
                anchors.fill: parent
                anchors.margins: 1
                clip: true
                contentHeight: body.height + 48
                boundsBehavior: Flickable.StopAtBounds
                ScrollBar.vertical: ScrollBar {}
                Column {
                    id: body
                    x: 23
                    y: 23
                    width: Math.min(780, parent.width - 46)
                    spacing: 12
                    Choice {
                        id: person
                        objectName: "reportPerson"
                        model: report.people.map(r => r.fullName)
                        label: "Призывник"
                    }
                    Details {
                        personData: report.people[person.currentIndex] ?? {}
                    }
                }
            }
        }
    }
}
