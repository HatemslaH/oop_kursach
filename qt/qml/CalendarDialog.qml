import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

ModalPopup {
    id: picker
    signal selected(string value)
    property date day: new Date()
    property date today: new Date()
    property int firstYear: 1950
    function pick(value) {
        day = Date.fromLocaleDateString(Qt.locale("ru_RU"), value, "dd.MM.yyyy");
        firstYear = Math.min(1950, day.getFullYear());
        yearBox.currentIndex = day.getFullYear() - firstYear;
        monthBox.currentIndex = day.getMonth();
        open();
    }
    width: 350
    height: Math.min(win.height - 20, 430)
    padding: 16
    contentItem: Column {
        spacing: 8
        LabelText {
            text: "Дата рождения"
            strong: true
            size: 20
        }
        Row {
            spacing: 8
            Choice {
                id: monthBox
                label: "Месяц"
                width: 182
                height: 44
                model: Array.from({
                    length: 12
                }, (_, i) => Qt.locale("ru_RU").standaloneMonthName(i))
            }
            Choice {
                id: yearBox
                label: "Год"
                width: 128
                height: 44
                model: Array.from({
                    length: picker.today.getFullYear() - picker.firstYear + 1
                }, (_, i) => String(picker.firstYear + i))
            }
        }
        DayOfWeekRow {
            width: parent.width
            height: 20
            locale: Qt.locale("ru_RU")
            delegate: LabelText {
                text: model.shortName
                color: win.muted
                horizontalAlignment: Text.AlignHCenter
            }
        }
        MonthGrid {
            id: grid
            width: parent.width
            height: picker.height - 200
            locale: Qt.locale("ru_RU")
            year: picker.firstYear + Math.max(0, yearBox.currentIndex)
            month: Math.max(0, monthBox.currentIndex)
            delegate: LabelText {
                objectName: "day" + model.month + "_" + model.day
                HoverHandler {
                    id: dayHover
                    enabled: model.date <= picker.today
                }
                text: model.day
                horizontalAlignment: Text.AlignHCenter
                opacity: model.month === grid.month && model.date <= picker.today ? 1 : .3
                color: current ? win.textOnPrimary : win.ink
                property bool current: model.date.toDateString() === picker.day.toDateString()
                Rectangle {
                    anchors.fill: parent
                    radius: 18
                    visible: parent.current || dayHover.hovered
                    color: parent.current ? win.primary : win.secondary
                    z: -1
                }
            }
            onClicked: date => {
                if (date <= picker.today && date.getFullYear() >= picker.firstYear) {
                    picker.day = date;
                    monthBox.currentIndex = date.getMonth();
                    yearBox.currentIndex = date.getFullYear() - picker.firstYear;
                }
            }
        }
        Row {
            anchors.right: parent.right
            spacing: 8
            ActionButton {
                flatStyle: true
                text: "Отмена"
                onClicked: picker.close()
            }
            ActionButton {
                objectName: "chooseDate"
                text: "Выбрать"
                onClicked: {
                    picker.selected(Qt.formatDate(picker.day, "dd.MM.yyyy"));
                    picker.close();
                }
            }
        }
    }
}
