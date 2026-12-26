#include "Registry.h"
#include <QDateTime>

namespace {
int checkedNumber(const QVariant &value, int minimum, int maximum, const QString &error) {
    bool valid = false;
    const auto number = value.toInt(&valid);
    if (!valid || number < minimum || number > maximum)
        throw error;
    return number;
}

QString text(const QVariantMap &fields, const QString &key) {
    return fields.value(key, QStringLiteral("")).toString().trimmed();
}

QVariantMap personFields(const QVariantMap &fields) {
    const auto surname = text(fields, "last_name");
    const auto name = text(fields, "first_name");
    const auto birth = QDate::fromString(text(fields, "birth_date"), "dd.MM.yyyy");
    if (surname.isEmpty() || name.isEmpty())
        throw QString("Фамилия и имя обязательны.");
    if (!birth.isValid() || birth >= QDate::currentDate())
        throw QString("Дата рождения должна быть раньше текущей даты.");
    return {{"last_name", surname},
            {"first_name", name},
            {"middle_name", text(fields, "middle_name")},
            {"birth_date", birth.startOfDay().toSecsSinceEpoch()}};
}
} // namespace

QString Registry::save(const QString &kind, const QVariantMap &fields) {
    const int id = fields.value("id").toInt();
    if (kind == "employee") {
        auto values = personFields(fields);
        values["role"] = checkedNumber(fields["role"], 0, 3, "Выберите должность");
        values["phone"] = text(fields, "phone");
        db.saveRecord(kind, id, values);
        return id ? "Сотрудник обновлён." : "Сотрудник добавлен.";
    }
    if (kind == "doctor") {
        auto values = personFields(fields);
        values["specialty"] = checkedNumber(fields["specialty"], 0, 6, "Выберите специальность");
        values["years_of_practice"] =
            checkedNumber(fields["years_of_practice"], 0, INT_MAX, "Введите целое число от 0");
        db.saveRecord(kind, id, values);
        return id ? "Врач обновлён." : "Врач добавлен.";
    }
    if (kind == "conscript") {
        auto values = personFields(fields);
        values["address"] = text(fields, "address");
        values["education"] = text(fields, "education");
        values["specialty_code"] = text(fields, "specialty_code");
        if (!id)
            values["status"] = 0;
        db.saveRecord(kind, id, values);
        return id ? "Призывник обновлён." : "Призывник добавлен.";
    }
    if (kind == "unit") {
        const auto number = text(fields, "number");
        const auto name = text(fields, "name");
        require(!number.isEmpty() && !name.isEmpty(), "Номер и название части обязательны.");
        const int branch = checkedNumber(fields["branch"], 0, 4, "Выберите род войск");
        db.saveRecord(
            kind, id,
            {{"number", number}, {"name", name}, {"branch", branch}, {"locality", text(fields, "locality")}});
        return id ? "Часть обновлена." : "Воинская часть добавлена.";
    }
    if (kind == "post")
        return savePost(id, fields);
    throw QString("Неизвестный тип записи.");
}

QString Registry::savePost(int id, const QVariantMap &fields) {
    QVariantMap values;
    if (!id) {
        const int unit = fields["unit_id"].toInt();
        require(db.scalar("SELECT 1 FROM unit_rows WHERE id=?", {unit}).isValid(), "Часть не найдена.");
        values["unit_id"] = unit;
    }
    const auto title = text(fields, "post_title");
    require(!title.isEmpty(), "Название должности обязательно.");
    const auto capacity = checkedNumber(fields["slot_count"], 1, INT_MAX, "Введите целое число от 1");
    const auto occupied = db.scalar("SELECT COUNT(*) FROM assignment_rows WHERE post_id=?", {id}).toInt();
    require(capacity >= occupied,
            QString("Число мест нельзя сделать меньше уже занятых (%1).").arg(occupied));
    values["post_title"] = title;
    values["slot_count"] = capacity;
    values["specialty_code"] = text(fields, "specialty_code");
    values["accepts_minor_limits"] = int(fields["accepts_minor_limits"].toBool());
    db.saveRecord("post", id, values);
    return id ? "Место обновлено." : "Место службы добавлено.";
}

QString Registry::remove(const QString &kind, int id) {
    auto checkUnused = [&](const QString &sql, const QString &message) {
        require(!db.scalar(sql, {id}).isValid(), message);
    };
    QString success;
    if (kind == "employee") {
        checkUnused("SELECT 1 FROM assignment_rows WHERE employee_id=?",
                    "Нельзя удалить сотрудника: он указан в распределении.");
        success = "Сотрудник удалён.";
    } else if (kind == "doctor") {
        checkUnused("SELECT 1 FROM examination_rows WHERE doctor_id=?",
                    "Нельзя удалить врача: есть его осмотры.");
        success = "Врач удалён.";
    } else if (kind == "conscript") {
        checkUnused("SELECT 1 FROM examination_rows WHERE conscript_id=?",
                    "Нельзя удалить призывника: есть осмотры.");
        checkUnused("SELECT 1 FROM assignment_rows WHERE conscript_id=?",
                    "Нельзя удалить призывника: есть распределение.");
        success = "Призывник удалён.";
    } else if (kind == "unit") {
        checkUnused("SELECT 1 FROM post_rows WHERE unit_id=?",
                    "Нельзя удалить часть: у неё есть места службы.");
        success = "Часть удалена.";
    } else if (kind == "post") {
        checkUnused("SELECT 1 FROM assignment_rows WHERE post_id=?",
                    "Нельзя удалить место: на него есть распределения.");
        success = "Место удалено.";
    } else
        throw QString("Неизвестный тип записи.");
    const auto removed = db.query("DELETE FROM " + kind + "_rows WHERE id=?", {id});
    require(removed.numRowsAffected() == 1, "Запись не найдена.");
    return success;
}
