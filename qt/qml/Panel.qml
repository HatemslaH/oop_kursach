import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

Flickable {
    id: panel
    required property string kind
    property var unit: null
    property int selectedId: 0
    property var current: items.find(r => r.id === selectedId) ?? null
    property bool people: kind !== "unit" && kind !== "post"
    property bool stacked: people && width < 680
    property var all: win.dataSet[kind]
    property var items: {
        if (kind === "post")
            return all.filter(r => r.unit_id === unit?.id);
        if (!people || !search.text.trim())
            return all;
        const normalize = s => s.toLowerCase().replace(/ё/g, "е");
        let words = normalize(search.text.trim()).split(/\s+/);
        return all.filter(r => {
            let extra = kind === "employee" ? win.roles[r.role] + " " + r.phone : kind === "doctor" ? win.specialties[r.specialty] : r.specialty_code + " " + win.statuses[r.status];
            let hay = normalize(r.fullName + " " + extra);
            return words.every(w => hay.includes(w));
        });
    }
    signal picked
    function clearSearch() {
        search.clear();
    }
    contentHeight: records.y + records.height
    clip: true
    boundsBehavior: Flickable.StopAtBounds
    LabelText {
        text: ({
                employee: "Сотрудники",
                doctor: "Врачи медкомиссии",
                conscript: "Призывники",
                unit: "Воинские части",
                post: "Места службы" + (panel.unit ? " · " + panel.unit.number : "")
            })[panel.kind]
        size: panel.people ? 26 : 20
        strong: true
        height: panel.people ? (panel.stacked ? 32 : 48) : 25
        width: panel.width - (panel.people && !panel.stacked ? 372 : 0)
        elide: Text.ElideRight
        wrapMode: Text.NoWrap
    }
    Field {
        id: search
        objectName: "search"
        visible: panel.people
        width: panel.stacked ? panel.width : 360
        x: panel.width - width
        y: panel.stacked ? 44 : 0
        height: 48
        font.pixelSize: 14
        symbol: Icons.search
        placeholderText: ({
                employee: "ФИО, должность или телефон",
                doctor: "ФИО или специальность",
                conscript: "ФИО, ВУС или статус"
            })[panel.kind] ?? ""
        placeholderTextColor: win.muted
        rightPadding: count.width + 60
        onTextChanged: panel.selectedId = 0
        LabelText {
            id: count
            size: 12
            color: win.ink
            height: parent.height
            anchors.right: parent.right
            anchors.rightMargin: search.text ? 48 : 41
            text: search.text ? panel.items.length + " из " + panel.all.length : panel.all.length
        }
        Glyph {
            visible: !!search.text
            text: Icons.close
            size: 18
            width: 42
            height: parent.height
            anchors.right: parent.right
            color: win.muted
            MouseArea {
                anchors.fill: parent
                onClicked: search.clear()
                hoverEnabled: true
                ToolTip.visible: containsMouse
                ToolTip.text: "Очистить поиск"
            }
        }
    }
    Flow {
        id: actions
        width: panel.width
        y: panel.people ? search.y + 60 : 37
        spacing: 8
        Repeater {
            model: panel.kind === "conscript" ? 6 : 3
            ActionButton {
                objectName: panel.kind + index
                text: ["Добавить", "Изменить", "Удалить", "Осмотр", "Распределение", "Карточка"][index]
                symbol: [Icons.add, Icons.edit_outlined, Icons.delete_outline, Icons.medical_services_outlined, Icons.assignment_outlined, Icons.badge_outlined][index]
                tonal: index > 0
                enabled: index === 0 ? panel.kind !== "post" || !!panel.unit : !!panel.current
                onClicked: win.edit([panel.kind, panel.kind, "remove", "exam", "assign", "details"][index], index === 0 ? {
                    unit_id: panel.unit?.id ?? 0
                } : panel.current, panel)
            }
        }
    }
    Records {
        id: records
        width: panel.width
        y: actions.y + actions.height + 12
        height: Math.max(160, panel.height - y)
        rows: panel.items
        kind: panel.kind
        selectedId: panel.selectedId
        onChoose: id => {
            panel.selectedId = id;
            panel.picked();
        }
        emptyText: panel.people && panel.all.length ? "Ничего не найдено. Измените запрос." : ({
                employee: "Добавьте первого сотрудника",
                doctor: "Добавьте первого врача",
                conscript: "Добавьте первого призывника",
                unit: "Добавьте воинскую часть",
                post: panel.unit ? "Добавьте место службы" : "Выберите воинскую часть"
            })[panel.kind]
    }
}
