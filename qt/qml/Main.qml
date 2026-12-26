import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

ApplicationWindow {
    id: win
    visible: true
    width: 1280
    height: 720
    minimumWidth: 420
    minimumHeight: 340
    title: "Военкомат"
    font.family: Qt.platform.os === "windows" ? "Arial" : "Liberation Sans"
    property var dataSet: registry.data
    readonly property var settings: registry.appearance()
    property bool dark: settings.dark === true
    property bool collapsed: settings.collapsed === true
    property bool overlayOpen: settings.overlayOpen === true
    property bool narrow: width < 980
    property bool compact: narrow ? !overlayOpen : collapsed
    property int section: 0
    readonly property var roles: ["Военком", "Начальник отдела", "Инспектор", "Делопроизводитель"]
    readonly property var specialties: ["Терапевт", "Хирург", "Невролог", "Психиатр", "Офтальмолог", "Отоларинголог", "Стоматолог"]
    readonly property var statuses: ["На учёте", "Осмотрен", "Распределён"]
    readonly property var branches: ["Сухопутные войска", "ВКС", "ВМФ", "РВСН", "ВДВ"]
    readonly property var categories: ["А", "Б", "В", "Г", "Д"]
    function category(row) {
        return categories[row.fitness] ?? "—";
    }
    property color surface: dark ? "#18231f" : "white"
    property color primary: dark ? "#84dfbd" : "#11654f"
    property color textOnPrimary: dark ? "#00382a" : "white"
    property color secondary: dark ? "#293e38" : "#e6eeea"
    property color textOnSecondary: dark ? "#d5eae2" : "#26473c"
    property color selected: dark ? "#174c3e" : "#d9efe6"
    property color textOnSelected: dark ? "#b3f3d9" : "#104834"
    property color line: dark ? "#354740" : "#d5e0dc"
    property color ink: dark ? "#e6f0eb" : "#192e28"
    property color muted: dark ? "#b0c5bb" : "#50635d"
    property color outline: dark ? "#89938e" : "#707974"
    property color errorColor: dark ? "#ffb4ab" : "#ba1a1a"
    color: dark ? "#101815" : "#f3f6f5"
    Behavior on color {
        ColorAnimation {
            duration: 320
        }
    }
    Behavior on surface {
        ColorAnimation {
            duration: 320
        }
    }
    Behavior on ink {
        ColorAnimation {
            duration: 320
        }
    }
    Behavior on primary {
        ColorAnimation {
            duration: 320
        }
    }
    function persist() {
        if (!registry.saveAppearance({
            dark,
            collapsed,
            overlayOpen
        }))
            notify("Не удалось сохранить настройки интерфейса.");
    }
    function closeMenu() {
        if (overlayOpen) {
            overlayOpen = false;
            persist();
        }
    }
    function notify(msg) {
        notice.text = msg;
        timer.restart();
    }
    function feedback(result) {
        if (result.ok)
            notify(result.message);
        else {
            failure.message = result.message;
            failure.open();
        }
    }
    function edit(kind, record, owner) {
        editorLoader.source = "";
        editorLoader.setSource("Editor.qml", {
            kind,
            record,
            owner
        });
        editorLoader.item.open();
    }
    Loader {
        id: editorLoader
    }
    Item {
        id: page
        x: (win.narrow ? 69 : sidebar.width) + (win.narrow ? 12 : 28)
        width: win.width - x - (win.narrow ? 12 : 28)
        y: (win.narrow ? 12 : 24) + offset
        height: win.height - (win.narrow ? 24 : 52)
        property real offset: 0
        Card {
            anchors.fill: parent
            visible: win.section === 0
        }
        Loader {
            anchors.fill: parent
            sourceComponent: [null, employees, doctors, conscripts, units, reports][win.section]
        }
        Component {
            id: employees
            Panel {
                kind: "employee"
            }
        }
        Component {
            id: doctors
            Panel {
                kind: "doctor"
            }
        }
        Component {
            id: conscripts
            Panel {
                kind: "conscript"
            }
        }
        Component {
            id: reports
            Reports {}
        }
        Component {
            id: units
            Item {
                id: pair
                property bool split: width >= 880
                property int tab: 0
                Row {
                    id: tabs
                    visible: !pair.split
                    width: parent.width
                    Repeater {
                        model: ["Части", left.current ? "Места · " + left.current.number : "Места службы"]
                        delegate: ActionButton {
                            objectName: "unitTab" + index
                            width: tabs.width / 2
                            flatStyle: true
                            text: modelData
                            onClicked: pair.tab = index
                            Rectangle {
                                anchors.bottom: parent.bottom
                                width: parent.width
                                height: 2
                                color: win.primary
                                visible: index === pair.tab
                            }
                        }
                    }
                }
                Panel {
                    id: left
                    kind: "unit"
                    visible: pair.split || pair.tab === 0
                    y: pair.split ? 0 : 60
                    height: parent.height - y
                    width: pair.split ? (parent.width - 24) / 2 : parent.width
                    onPicked: right.selectedId = 0
                }
                Panel {
                    id: right
                    kind: "post"
                    unit: left.current
                    visible: pair.split || pair.tab === 1
                    x: pair.split ? left.width + 24 : 0
                    y: left.y
                    height: left.height
                    width: left.width
                }
            }
        }
        ParallelAnimation {
            id: arrive
            NumberAnimation {
                target: page
                property: "offset"
                from: 8
                to: 0
                duration: 200
                easing.type: Easing.OutCubic
            }
            NumberAnimation {
                target: page
                property: "opacity"
                from: .65
                to: 1
                duration: 200
            }
        }
    }
    onSectionChanged: arrive.restart()
    Rectangle {
        anchors.fill: parent
        color: "#61000000"
        visible: win.narrow && win.overlayOpen
        MouseArea {
            anchors.fill: parent
            onClicked: win.closeMenu()
        }
    }
    Rectangle {
        id: sidebar
        width: win.compact ? 69 : 217
        height: parent.height
        color: win.surface
        clip: true
        Behavior on width {
            NumberAnimation {
                duration: 340
                easing.type: Easing.InOutCubic
            }
        }
        Rectangle {
            anchors.right: parent.right
            width: 1
            height: parent.height
            color: win.line
        }
        Row {
            x: 10
            y: 8
            visible: win.height >= 530
            Glyph {
                text: Icons.account_balance_rounded
                color: win.primary
                width: 48
                height: 48
                size: 28
            }
            LabelText {
                text: "Военкомат"
                size: 20
                strong: true
                height: 48
                opacity: (sidebar.width - 69) / 148
            }
        }
        Flickable {
            id: menu
            x: 10
            y: win.height >= 530 ? 72 : 8
            width: sidebar.width - 21
            height: bottom.y - y - 8
            contentHeight: 312
            clip: true
            boundsBehavior: Flickable.StopAtBounds
            Rectangle {
                width: menu.width
                height: 48
                y: win.section * 52
                color: win.selected
                radius: 10
                Behavior on y {
                    NumberAnimation {
                        duration: 220
                        easing.type: Easing.OutCubic
                    }
                }
            }
            Repeater {
                model: ["Карточка", "Сотрудники", "Врачи", "Призывники", "Части", "Отчёты"]
                MenuEntry {
                    objectName: "menu" + index
                    text: modelData
                    y: index * 52
                    active: index === win.section
                    symbol: [Icons.home_outlined, Icons.people_outline, Icons.medical_services_outlined, Icons.person_outline, Icons.shield_outlined, Icons.assessment_outlined][index]
                    onClicked: {
                        win.section = index;
                        win.closeMenu();
                    }
                }
            }
        }
        Column {
            id: bottom
            x: 10
            y: sidebar.height - 120
            spacing: 4
            Item {
                width: sidebar.width - 21
                height: 4
                Rectangle {
                    y: 0
                    width: parent.width
                    height: 1
                    color: win.line
                }
            }
            MenuEntry {
                objectName: "theme"
                text: win.dark ? "Светлая тема" : "Тёмная тема"
                symbol: win.dark ? Icons.light_mode_outlined : Icons.dark_mode_outlined
                onClicked: {
                    win.dark = !win.dark;
                    win.persist();
                }
            }
            MenuEntry {
                objectName: "collapse"
                text: "Свернуть меню"
                ToolTip.text: win.compact ? "Развернуть меню" : text
                symbol: Icons.keyboard_double_arrow_left
                flip: win.compact
                onClicked: {
                    if (win.narrow)
                        win.overlayOpen = !win.overlayOpen;
                    else
                        win.collapsed = !win.collapsed;
                    win.persist();
                }
            }
        }
    }
    component MenuEntry: AbstractButton {
        id: entry
        property string symbol
        property bool active: false
        property bool flip: false
        width: sidebar.width - 21
        height: 48
        ToolTip.visible: hovered && win.compact
        ToolTip.text: text
        ToolTip.delay: 450
        background: Rectangle {
            radius: 10
            color: entry.down || entry.visualFocus ? win.selected : entry.hovered ? Qt.alpha(win.primary, .08) : "transparent"
        }
        contentItem: Row {
            Glyph {
                text: entry.symbol
                width: 48
                height: 48
                color: entry.active ? win.textOnSelected : win.muted
                scale: entry.active ? 1.13 : 1
                Behavior on scale {
                    NumberAnimation {
                        duration: 220
                        easing.type: Easing.OutBack
                    }
                }
                rotation: entry.flip ? 180 : 0
                Behavior on rotation {
                    NumberAnimation {
                        duration: 340
                    }
                }
            }
            LabelText {
                text: entry.text
                height: 48
                size: 15
                strong: entry.active
                color: entry.active ? win.textOnSelected : win.muted
                opacity: (sidebar.width - 69) / 148
            }
        }
    }
    Rectangle {
        anchors.horizontalCenter: parent.horizontalCenter
        y: win.height - 64
        width: win.width > 550 ? 440 : win.width - 24
        height: 52
        radius: 5
        color: win.dark ? "#dfe4df" : "#2c322f"
        visible: timer.running
        Glyph {
            x: 16
            height: parent.height
            text: Icons.check_circle_outline
            color: notice.color
        }
        LabelText {
            id: notice
            x: 52
            height: parent.height
            width: parent.width - 104
            size: 14
            color: win.dark ? "#2c322f" : "white"
        }
        Glyph {
            anchors.right: parent.right
            width: 48
            height: parent.height
            text: Icons.close
            color: notice.color
            MouseArea {
                anchors.fill: parent
                onClicked: timer.stop()
            }
        }
        Timer {
            id: timer
            interval: 2000
        }
    }
    Popup {
        id: failure
        property string message: ""
        modal: true
        focus: true
        anchors.centerIn: Overlay.overlay
        z: 100
        width: Math.min(win.width - 32, Math.max(412, Math.min(560, messageLabel.implicitWidth + 48)))
        padding: 24
        bottomPadding: 20
        Overlay.modal: Rectangle {
            color: "#52000000"
        }
        background: Rectangle {
            color: win.surface
            radius: 16
        }
        contentItem: Column {
            spacing: 20
            Glyph {
                anchors.horizontalCenter: parent.horizontalCenter
                text: Icons.error_outline
                color: win.errorColor
                size: 26
            }
            LabelText {
                text: "Не удалось выполнить действие"
                size: 22
                strong: true
                width: parent.width
                horizontalAlignment: Text.AlignHCenter
            }
            LabelText {
                id: messageLabel
                text: failure.message
                width: parent.width
                lineHeight: 1.4
            }
            ActionButton {
                anchors.right: parent.right
                objectName: "ack"
                text: "Понятно"
                onClicked: failure.close()
            }
        }
    }
}
