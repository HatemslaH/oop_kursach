import QtQuick
import QtQuick.Controls
import "Icons.js" as Icons

ModalPopup {
    id: editor
    required property string kind
    required property var record
    required property var owner
    property bool person: ["employee", "doctor", "conscript"].includes(kind)
    property bool assignment: kind === "assign"
    property bool assigned: assignment && who.status === 2
    property var who: win.dataSet.conscript.find(r => r.id === record.id) ?? record
    property string message: ""
    property bool validate: false
    property var doctors: win.dataSet.doctor
    property var employees: []
    Component.onCompleted: employees = win.dataSet.employee
    property var titles: {
        let edit = !!record.id;
        return {
            employee: edit ? "Редактировать сотрудника" : "Новый сотрудник",
            doctor: edit ? "Редактировать врача" : "Новый врач",
            conscript: edit ? "Редактировать призывника" : "Новый призывник",
            unit: "Воинская часть",
            post: "Место службы",
            exam: "Осмотр призывника",
            assign: "Распределение",
            details: "Карточка призывника",
            remove: "Удалить запись?"
        };
    }
    closePolicy: person ? Popup.CloseOnEscape : Popup.CloseOnEscape | Popup.CloseOnPressOutside
    width: Math.min(win.width - 32, assignment || kind === "details" ? 568 : kind === "exam" ? 528 : 508)
    height: Math.min(win.height - 24, heading.height + body.height + footer.height + 104)
    padding: 24
    bottomPadding: 20
    enter: Transition {
        NumberAnimation {
            property: "opacity"
            from: 0
            to: 1
            duration: 140
        }
    }
    onOpened: {
        if (person)
            lastName.forceActiveFocus();
        else if (kind === "remove")
            dismiss.forceActiveFocus();
    }
    function save(op) {
        validate = true;
        for (let field of [lastName, firstName, role, years, numberField, unitName, postTitle, capacity]) {
            if (field.visible && field.error) {
                scroll.contentY = Math.min(Math.max(0, field.y - 12), Math.max(0, scroll.contentHeight - scroll.height));
                field.forceActiveFocus();
                return;
            }
        }
        let f = {
            id: record.id ?? 0,
            last_name: lastName.text,
            first_name: firstName.text,
            middle_name: middleName.text,
            birth_date: birth.text,
            role: role.currentIndex,
            phone: phone.text,
            specialty: specialty.currentIndex,
            years_of_practice: years.text,
            address: address.text,
            education: education.text,
            specialty_code: code.text,
            number: numberField.text,
            name: unitName.text,
            branch: branch.currentIndex,
            locality: locality.text,
            unit_id: record.unit_id ?? 0,
            post_title: postTitle.text,
            accepts_minor_limits: minor.checked,
            slot_count: capacity.text,
            doctor_id: doctors[doctor.currentIndex]?.id ?? 0,
            partial_fitness: fitness.currentIndex,
            conclusion: conclusion.text,
            employee_id: employees[employee.currentIndex]?.id ?? 0,
            criterion: criterion.currentIndex,
            order_number: order.text
        };
        let result = registry.apply(op === "remove" ? "remove:" + owner.kind : op, f);
        if (result.ok && assignment) {
            message = result.message;
            return;
        }
        if (result.ok || kind === "remove" || kind === "post") {
            if (result.ok && person)
                owner.clearSearch();
            if (result.ok && kind === "remove") {
                owner.selectedId = 0;
                owner.picked();
            }
            close();
        }
        win.feedback(result);
    }
    contentItem: Item {
        LabelText {
            id: heading
            width: parent.width
            text: editor.titles[editor.kind]
            strong: true
            size: 22
            height: Math.max(28, implicitHeight)
        }
        Flickable {
            id: scroll
            y: heading.height + 13
            width: parent.width
            height: footer.y - y - 24
            contentHeight: body.height + 16 + (years.visible && years.error || capacity.visible && capacity.error ? 16 : 0)
            boundsBehavior: Flickable.StopAtBounds
            clip: true
            ScrollBar.vertical: ScrollBar {}
            Column {
                id: body
                y: 8
                width: scroll.width
                spacing: 16
                LabelText {
                    visible: editor.kind === "remove"
                    width: parent.width
                    text: "«" + (editor.record.fullName ?? editor.record.post_title ?? (editor.record.number + " — " + editor.record.name)) + "»\nВосстановить запись после удаления не получится."
                    lineHeight: 1.35
                }
                Column {
                    visible: editor.assignment || editor.kind === "exam" || editor.kind === "details"
                    width: parent.width
                    spacing: 4
                    LabelText {
                        text: editor.record.fullName ?? ""
                        strong: true
                        size: editor.kind === "details" ? 20 : 16
                        width: parent.width
                        height: Math.max(24, implicitHeight)
                    }
                    LabelText {
                        visible: !!editor.message
                        text: editor.message
                        color: win.primary
                        width: parent.width
                    }
                    LabelText {
                        visible: editor.assignment
                        text: "Категория: " + win.category(editor.who)
                        height: 22
                    }
                    LabelText {
                        visible: editor.assignment
                        text: "Статус: " + win.statuses[editor.who.status]
                        height: 22
                    }
                }
                Details {
                    visible: editor.kind === "details"
                    personData: visible ? editor.record : {}
                }
                Field {
                    id: lastName
                    objectName: "lastName"
                    visible: editor.person
                    label: "Фамилия"
                    text: editor.record.last_name ?? ""
                    error: editor.validate && !text.trim() ? "Введите фамилию" : ""
                }
                Field {
                    id: firstName
                    objectName: "firstName"
                    visible: editor.person
                    label: "Имя"
                    text: editor.record.first_name ?? ""
                    error: editor.validate && !text.trim() ? "Введите имя" : ""
                }
                Field {
                    id: middleName
                    visible: editor.person
                    label: "Отчество"
                    text: editor.record.middle_name ?? ""
                }
                Field {
                    id: birth
                    objectName: "birth"
                    visible: editor.person
                    label: "Дата рождения"
                    text: editor.record.birth_date ?? "01.01.2004"
                    readOnly: true
                    Glyph {
                        anchors.right: parent.right
                        width: 48
                        height: parent.height
                        text: Icons.calendar_today_outlined
                        color: win.muted
                    }
                    MouseArea {
                        anchors.fill: parent
                        onClicked: calendar.pick(birth.text)
                    }
                    Keys.onReturnPressed: calendar.pick(birth.text)
                    CalendarDialog {
                        id: calendar
                        onSelected: value => birth.text = value
                    }
                }
                Rectangle {
                    visible: editor.person
                    height: 1
                    width: parent.width
                    color: win.line
                }
                Choice {
                    id: role
                    objectName: "role"
                    visible: editor.kind === "employee"
                    label: "Должность"
                    model: win.roles
                    currentIndex: editor.record.role ?? -1
                    error: editor.validate && currentIndex < 0 ? "Выберите должность" : ""
                }
                Field {
                    id: phone
                    visible: editor.kind === "employee"
                    label: "Телефон"
                    text: editor.record.phone ?? ""
                }
                Choice {
                    id: specialty
                    visible: editor.kind === "doctor"
                    label: "Специальность"
                    model: win.specialties
                    currentIndex: editor.record.specialty ?? 0
                }
                Field {
                    id: years
                    visible: editor.kind === "doctor"
                    label: "Стаж в годах"
                    text: editor.record.years_of_practice ?? "0"
                    error: editor.validate && !/^\+?\d+$/.test(text.trim()) ? "Введите целое число от 0" : ""
                }
                Field {
                    id: address
                    visible: editor.kind === "conscript"
                    label: "Адрес"
                    text: editor.record.address ?? ""
                }
                Field {
                    id: education
                    visible: editor.kind === "conscript"
                    label: "Образование"
                    text: editor.record.education ?? ""
                }
                Field {
                    id: postTitle
                    objectName: "postTitle"
                    visible: editor.kind === "post"
                    label: "Должность"
                    text: editor.record.post_title ?? ""
                    error: editor.validate && !text.trim() ? "Введите должность" : ""
                }
                Field {
                    id: code
                    visible: editor.kind === "conscript" || editor.kind === "post"
                    label: "ВУС"
                    text: editor.record.specialty_code ?? ""
                }
                CheckBox {
                    id: minor
                    hoverEnabled: true
                    background: Rectangle {
                        radius: 9
                        color: minor.hovered ? win.secondary : "transparent"
                    }
                    visible: editor.kind === "post"
                    checked: !!editor.record.accepts_minor_limits
                    height: 48
                    width: parent.width
                    indicator: Rectangle {
                        x: 12
                        y: 15
                        width: 18
                        height: 18
                        border.width: 2
                        border.color: minor.checked ? win.primary : win.muted
                        radius: 4
                        color: minor.checked ? win.primary : "transparent"
                        Glyph {
                            anchors.centerIn: parent
                            visible: minor.checked
                            text: Icons.check
                            size: 16
                            color: win.textOnPrimary
                        }
                    }
                    contentItem: LabelText {
                        leftPadding: 52
                        text: "Допуск категории Б"
                        strong: true
                    }
                }
                Field {
                    id: capacity
                    visible: editor.kind === "post"
                    label: "Число мест"
                    text: editor.record.slot_count ?? "1"
                    error: editor.validate && (!/^\+?\d+$/.test(text.trim()) || Number(text) < 1) ? "Введите целое число от 1" : ""
                }
                Field {
                    id: numberField
                    objectName: "number"
                    visible: editor.kind === "unit"
                    label: "Номер"
                    text: editor.record.number ?? ""
                    error: editor.validate && !text.trim() ? "Введите номер части" : ""
                }
                Field {
                    id: unitName
                    objectName: "unitName"
                    visible: editor.kind === "unit"
                    label: "Название"
                    text: editor.record.name ?? ""
                    error: editor.validate && !text.trim() ? "Введите название части" : ""
                }
                LabelText {
                    visible: editor.kind === "exam" && !editor.doctors.length
                    text: "Сначала добавьте врача в разделе «Врачи»."
                    width: parent.width
                }
                Choice {
                    id: doctor
                    visible: editor.kind === "exam"
                    label: "Врач"
                    model: editor.doctors.map(r => r.fullName + " (" + win.specialties[r.specialty] + ")")
                }
                Choice {
                    id: fitness
                    visible: editor.kind === "exam"
                    label: "Частная категория"
                    model: win.categories
                }
                Rectangle {
                    visible: editor.kind === "exam"
                    width: parent.width
                    height: 104
                    radius: 9
                    color: win.surface
                    border.width: conclusion.activeFocus ? 2 : 1
                    border.color: (conclusion.activeFocus || conclusion.hovered) ? win.primary : win.outline
                    ScrollView {
                        anchors.fill: parent
                        anchors.margins: 12
                        clip: true
                        TextArea {
                            id: conclusion
                            hoverEnabled: true
                            objectName: "conclusion"
                            font.pixelSize: 16
                            color: win.ink
                            wrapMode: TextEdit.Wrap
                            selectByMouse: true
                            background: null
                        }
                    }
                    LabelText {
                        x: 16
                        y: conclusion.activeFocus || conclusion.text ? -8 : 16
                        text: "Заключение"
                        size: y < 0 ? 12 : 16
                        color: y < 0 ? win.primary : win.muted
                        Rectangle {
                            anchors.fill: parent
                            anchors.margins: -2
                            color: win.surface
                            z: -1
                        }
                    }
                }
                LabelText {
                    visible: editor.assignment && !editor.assigned && !editor.employees.length
                    text: "Сначала добавьте сотрудника в разделе «Сотрудники»."
                    width: parent.width
                }
                Choice {
                    id: employee
                    visible: editor.assignment && !editor.assigned
                    label: "Сотрудник"
                    model: editor.employees.map(r => r.fullName)
                }
                Choice {
                    id: criterion
                    visible: employee.visible
                    label: "Критерий"
                    model: ["По совпадению ВУС", "По числу свободных мест", "По роду войск"]
                    currentIndex: 1
                }
                Choice {
                    id: branch
                    visible: editor.kind === "unit" || (employee.visible && criterion.currentIndex === 2)
                    label: "Род войск"
                    model: win.branches
                    currentIndex: editor.assignment ? -1 : editor.record.branch ?? 0
                }
                Field {
                    id: locality
                    visible: editor.kind === "unit"
                    label: "Населённый пункт"
                    text: editor.record.locality ?? ""
                }
                Field {
                    id: order
                    objectName: "order"
                    visible: employee.visible
                    label: "Номер приказа"
                }
            }
        }
        Flow {
            id: footer
            width: parent.width
            anchors.bottom: parent.bottom
            layoutDirection: Qt.RightToLeft
            spacing: 8
            ActionButton {
                objectName: "submit"
                visible: editor.kind !== "details" && !editor.assigned
                danger: editor.kind === "remove"
                text: danger ? "Удалить" : editor.assignment ? "Распределить" : "Сохранить"
                enabled: editor.assignment ? !!editor.employees.length : editor.kind !== "exam" || !!editor.doctors.length
                onClicked: editor.save(editor.kind)
            }
            ActionButton {
                id: dismiss
                objectName: "dismiss"
                flatStyle: true
                text: editor.assignment || editor.kind === "details" ? "Закрыть" : "Отмена"
                onClicked: editor.close()
            }
            ActionButton {
                objectName: "cancelAssignment"
                visible: editor.assigned
                flatStyle: true
                danger: true
                text: "Отменить распределение"
                onClicked: editor.save("cancel")
            }
        }
    }
}
