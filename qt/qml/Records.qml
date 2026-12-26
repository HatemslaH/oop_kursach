import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

Rectangle {
    id: box
    required property string kind
    required property var rows
    required property string emptyText
    property int selectedId: 0
    property bool occupancy: kind === "occupancy"
    property bool report: occupancy || kind === "unassigned"
    signal choose(int id)
    radius: 16
    color: win.surface
    border.color: win.line
    function title(r) {
        switch (kind) {
        case "unit":
            return r.number + " — " + r.name;
        case "post":
            return r.post_title;
        case "occupancy":
            return r.number + " — " + r.post_title;
        default:
            return r.fullName;
        }
    }
    function subtitle(r) {
        switch (kind) {
        case "employee":
            return win.roles[r.role] + (r.phone ? " · " + r.phone : "");
        case "doctor":
            return win.specialties[r.specialty] + ", стаж " + r.years_of_practice + " лет";
        case "conscript":
            return win.statuses[r.status] + ", категория " + win.category(r) + ", ВУС: " + (r.specialty_code || "—");
        case "unit":
            return win.branches[r.branch] + (r.locality ? " · " + r.locality : "");
        case "post":
            return "ВУС " + r.specialty_code + ", свободно " + (r.slot_count - r.occupied) + "/" + r.slot_count;
        case "occupancy":
            return "Занято " + r.occupied + " из " + r.slot_count + " · Свободно " + (r.slot_count - r.occupied);
        default:
            return "ВУС: " + r.specialty_code;
        }
    }
    Column {
        visible: !box.rows.length
        anchors.centerIn: parent
        width: parent.width - 20
        spacing: 12
        Glyph {
            visible: !box.report
            text: Icons.inbox_outlined
            size: 40
            color: win.muted
            anchors.horizontalCenter: parent.horizontalCenter
        }
        LabelText {
            text: box.emptyText
            width: parent.width
            horizontalAlignment: Text.AlignHCenter
            color: win.muted
        }
    }
    ListView {
        id: list
        anchors.fill: parent
        anchors.margins: 1
        clip: true
        model: box.rows
        boundsBehavior: Flickable.StopAtBounds
        ScrollBar.vertical: ScrollBar {}
        populate: Transition {
            enabled: box.rows.length < 80
            ParallelAnimation {
                NumberAnimation {
                    property: "opacity"
                    from: 0
                    to: 1
                    duration: 180
                }
                NumberAnimation {
                    property: "scale"
                    from: 0.995
                    to: 1
                    duration: 210
                    easing.type: Easing.OutCubic
                }
            }
        }
        delegate: AbstractButton {
            id: tile
            hoverEnabled: true
            required property var modelData
            required property int index
            objectName: box.kind + "Row" + modelData.id
            property bool chosen: modelData.id === box.selectedId
            width: list.width
            height: Math.max(box.occupancy ? 75 : 60, copy.height + 14)
            enabled: !box.report
            onClicked: box.choose(modelData.id)
            Accessible.name: box.title(modelData)
            background: Item {
                Rectangle {
                    anchors.fill: parent
                    radius: tile.index === 0 || tile.index === list.count - 1 ? 14 : 0
                    readonly property color base: tile.chosen ? win.selected : win.surface
                    color: tile.down ? Qt.tint(base, Qt.alpha(win.primary, .24)) : tile.hovered || tile.visualFocus ? Qt.tint(base, Qt.alpha(win.primary, .13)) : base
                    Rectangle {
                        visible: tile.index === 0 && list.count > 1
                        anchors.bottom: parent.bottom
                        width: parent.width
                        height: 14
                        color: parent.color
                    }
                    Rectangle {
                        visible: tile.index === list.count - 1 && list.count > 1
                        anchors.top: parent.top
                        width: parent.width
                        height: 14
                        color: parent.color
                    }
                    Behavior on color {
                        ColorAnimation {
                            duration: 160
                        }
                    }
                }
                Rectangle {
                    visible: tile.index > 0
                    width: parent.width
                    height: 1
                    color: win.line
                }
            }
            contentItem: Item {
                Rectangle {
                    x: 19
                    anchors.verticalCenter: parent.verticalCenter
                    width: 36
                    height: 36
                    radius: 18
                    color: win.secondary
                    LabelText {
                        anchors.centerIn: parent
                        visible: !!tile.modelData.fullName
                        text: (tile.modelData.fullName ?? "").charAt(0).toUpperCase()
                        strong: true
                        size: 15
                        color: win.primary
                    }
                    Glyph {
                        anchors.centerIn: parent
                        visible: !tile.modelData.fullName
                        text: box.kind === "unit" ? Icons.shield_outlined : box.occupancy ? Icons.event_seat_outlined : Icons.work_outline
                        size: 20
                        color: win.primary
                    }
                }
                Column {
                    id: copy
                    x: 71
                    width: parent.width - x - (box.report ? 19 : 59)
                    anchors.verticalCenter: parent.verticalCenter
                    LabelText {
                        text: box.title(tile.modelData)
                        width: parent.width
                        strong: true
                        color: tile.chosen ? win.textOnSelected : win.ink
                        lineHeight: 20
                        lineHeightMode: Text.FixedHeight
                    }
                    LabelText {
                        text: box.subtitle(tile.modelData)
                        width: parent.width
                        size: 14
                        color: tile.chosen ? win.textOnSelected : win.muted
                        lineHeight: 19
                        lineHeightMode: Text.FixedHeight
                    }
                    Item {
                        visible: box.occupancy
                        width: parent.width
                        height: 15
                        Rectangle {
                            y: 9
                            width: parent.width
                            height: 6
                            radius: 3
                            color: win.secondary
                            Rectangle {
                                width: box.occupancy ? parent.width * tile.modelData.occupied / tile.modelData.slot_count : 0
                                height: 6
                                radius: 3
                                color: win.primary
                            }
                        }
                    }
                }
                Glyph {
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                    anchors.rightMargin: 19
                    text: Icons.check_circle
                    color: win.primary
                    size: 24
                    scale: tile.chosen ? 1 : 0
                    Behavior on scale {
                        NumberAnimation {
                            duration: 180
                        }
                    }
                }
            }
        }
    }
}
