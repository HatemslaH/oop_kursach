#include "Registry.h"
#include <QDateTime>
#include <QDir>
#include <QJsonDocument>
#include <QSaveFile>
#include <QSqlError>
#include <QSqlRecord>
#include <QUuid>

namespace {
const QStringList entities{"employee", "doctor", "conscript", "unit", "post", "examination", "assignment"};
QString configPath() {
#ifdef Q_OS_WIN
    auto base = qEnvironmentVariable("APPDATA");
#else
    auto base = qEnvironmentVariable("XDG_CONFIG_HOME");
#endif
    if (base.isEmpty())
        base = QDir::homePath() + "/.config";
    return base + "/oop_kursach/appearance.json";
}
void require(bool ok, const QString &message) {
    if (!ok)
        throw message;
}
} // namespace

QVariantMap Registry::appearance() const {
    QFile file(configPath());
    if (!file.open(QFile::ReadOnly))
        return {};
    return QJsonDocument::fromJson(file.readAll()).toVariant().toMap();
}
bool Registry::saveAppearance(QVariantMap settings) const {
    QSaveFile file(configPath());
    auto json = QJsonDocument::fromVariant(settings).toJson();
    return QDir().mkpath(QFileInfo(file.fileName()).absolutePath()) && file.open(QFile::WriteOnly) &&
           file.write(json) == json.size() && file.commit();
}

Registry::Registry() : db(QSqlDatabase::addDatabase("QSQLITE", QUuid::createUuid().toString())) {}
Registry::~Registry() {
    const auto name = db.connectionName();
    db = QSqlDatabase();
    QSqlDatabase::removeDatabase(name);
}
QSqlQuery Registry::query(const QString &sql, const QVariantList &args) {
    QSqlQuery q(db);
    if (!q.prepare(sql))
        throw q.lastError().text();
    for (auto &a : args)
        q.addBindValue(a);
    if (!q.exec())
        throw q.lastError().text();
    return q;
}
QVariant Registry::scalar(const QString &sql, const QVariantList &args) {
    auto q = query(sql, args);
    return q.next() ? q.value(0) : QVariant();
}
void Registry::open(const QString &path, bool clear, bool seed) {
    QDir().mkpath(QFileInfo(path).absolutePath());
    db.setDatabaseName(path);
    if (!db.open())
        throw db.lastError().text();
    query("BEGIN IMMEDIATE");
    try {
        auto script = [this](QString name) {
            QFile file(":/" + name + ".sql");
            require(file.open(QFile::ReadOnly), "Не удалось загрузить " + name);
            while (!file.atEnd()) {
                auto sql = QString::fromUtf8(file.readLine()).trimmed();
                if (!sql.isEmpty())
                    query(sql);
            }
        };
        int version = scalar("PRAGMA user_version").toInt();
        require(version <= 1, "Неизвестная версия базы данных.");
        if (!version)
            script("schema");
        bool empty = true;
        for (auto &table : entities + QStringList{"commissariat", "id_sequence"}) {
            if (clear)
                query("DELETE FROM " + table + "_rows");
            else if (scalar("SELECT 1 FROM " + table + "_rows LIMIT 1").isValid())
                empty = false;
        }
        if (seed && empty)
            script("seed");
        snapshot = readAll();
        query("COMMIT");
    } catch (...) {
        db.rollback();
        throw;
    }
}

QVariantMap Registry::readAll() {
    QVariantMap result;
    for (auto &key : entities + QStringList{"commissariat"}) {
        QString sql = "SELECT * FROM " + key + "_rows";
        if (key == "post")
            sql = "SELECT p.*,u.number,(SELECT COUNT(*) FROM assignment_rows WHERE post_id=p.id) AS occupied "
                  "FROM post_rows p JOIN unit_rows u ON u.id=p.unit_id";
        auto q = query(sql + " ORDER BY 1");
        QVariantList rows;
        while (q.next()) {
            QVariantMap row;
            auto record = q.record();
            for (int i = 0; i < record.count(); ++i) {
                auto name = record.fieldName(i);
                auto value = q.value(i);
                if (name == "birth_date" || name == "exam_date")
                    value = QDateTime::fromSecsSinceEpoch(value.toLongLong()).toString("dd.MM.yyyy");
                row[name] = value;
            }
            if (row.contains("last_name"))
                row["fullName"] = (row["last_name"].toString() + " " + row["first_name"].toString() + " " +
                                   row["middle_name"].toString())
                                      .trimmed();
            rows << row;
        }
        if (key == "commissariat")
            result["card"] =
                rows.isEmpty() ? QVariantMap{{"name", "Военный комиссариат"}, {"address", ""}, {"phone", ""}}
                               : rows.first().toMap();
        else
            result[key] = rows;
    }
    return result;
}
int Registry::nextId(const QString &key) {
    int id = scalar("SELECT MAX(COALESCE((SELECT next_id FROM id_sequence_rows WHERE "
                    "key=?),1),COALESCE(MAX(id),0)+1) FROM " +
                        key + "_rows",
                    {key})
                 .toInt();
    query("INSERT OR REPLACE INTO id_sequence_rows VALUES (?,?)", {key, id + 1});
    return id;
}

QVariantMap Registry::apply(QString op, QVariantMap fields) {
    try {
        query("BEGIN IMMEDIATE");
        QString message;
        int id = fields.value("id").toInt();
        if (op == "card") {
            query("INSERT OR REPLACE INTO commissariat_rows VALUES (1,?,?,?)",
                  {fields["name"], fields["address"], fields["phone"]});
            message = "Карточка военкомата сохранена.";
        } else if (op == "exam")
            message = examine(fields);
        else if (op == "assign")
            message = assign(fields);
        else if (op == "cancel")
            message = cancel(id);
        else if (op.startsWith("remove:"))
            message = remove(op.mid(7), id);
        else
            message = save(op, fields);
        auto updated = readAll();
        query("COMMIT");
        snapshot = updated;
        emit changed();
        return {{"ok", true}, {"message", message}};
    } catch (const QString &error) {
        db.rollback();
        return {{"ok", false}, {"message", error}};
    }
}
QString Registry::save(const QString &kind, QVariantMap f) {
    int id = f.value("id").toInt();
    const int index = entities.indexOf(kind);
    require(index >= 0 && index < 5, "Неизвестный тип записи.");
    QStringList columns;
    if (index < 3) {
        columns = {"last_name", "first_name", "middle_name", "birth_date"};
        require(!f["last_name"].toString().trimmed().isEmpty() &&
                    !f["first_name"].toString().trimmed().isEmpty(),
                "Фамилия и имя обязательны.");
        auto date = QDate::fromString(f["birth_date"].toString(), "dd.MM.yyyy");
        require(date.isValid() && date < QDate::currentDate(),
                "Дата рождения должна быть раньше текущей даты.");
        f["birth_date"] = date.startOfDay().toSecsSinceEpoch();
    }
    auto number = [&](QString key, int min, int max, QString error) {
        bool ok = false;
        int n = f[key].toInt(&ok);
        require(ok && n >= min && n <= max, error);
        f[key] = n;
    };
    if (kind == "employee") {
        columns << "role" << "phone";
        number("role", 0, 3, "Выберите должность");
    } else if (kind == "doctor") {
        columns << "specialty" << "years_of_practice";
        number("specialty", 0, 6, "Выберите специальность");
        number("years_of_practice", 0, INT_MAX, "Введите целое число от 0");
    } else if (kind == "conscript") {
        columns << "address" << "education" << "specialty_code";
        if (!id) {
            columns << "status";
            f["status"] = 0;
        }
    } else if (kind == "unit") {
        columns = {"number", "name", "branch", "locality"};
        require(!f["number"].toString().trimmed().isEmpty() && !f["name"].toString().trimmed().isEmpty(),
                "Номер и название части обязательны.");
        number("branch", 0, 4, "Выберите род войск");
    } else {
        columns = {"post_title", "specialty_code", "accepts_minor_limits", "slot_count"};
        if (!id) {
            require(scalar("SELECT 1 FROM unit_rows WHERE id=?", {f["unit_id"]}).isValid(),
                    "Часть не найдена.");
            columns << "unit_id";
        }
        require(!f["post_title"].toString().trimmed().isEmpty(), "Название должности обязательно.");
        number("slot_count", 1, INT_MAX, "Введите целое число от 1");
        int occupied = scalar("SELECT COUNT(*) FROM assignment_rows WHERE post_id=?", {id}).toInt();
        require(f["slot_count"].toInt() >= occupied,
                QString("Число мест нельзя сделать меньше уже занятых (%1).").arg(occupied));
        f["accepts_minor_limits"] = int(f["accepts_minor_limits"].toBool());
    }
    QVariantList values;
    for (auto &col : columns) {
        auto v = f.value(col, QStringLiteral(""));
        if (v.typeId() == QMetaType::QString)
            v = v.toString().trimmed();
        values << v;
    }
    if (id) {
        values << id;
        auto q = query("UPDATE " + kind + "_rows SET " + columns.join("=?, ") + "=? WHERE id=?", values);
        require(q.numRowsAffected() == 1, "Запись не найдена.");
    } else {
        values << nextId(kind);
        query("INSERT INTO " + kind + "_rows (" + columns.join(",") + ",id) VALUES (" +
                  QString("?,").repeated(columns.size()) + "?)",
              values);
    }
    const QStringList added{"Сотрудник добавлен.", "Врач добавлен.", "Призывник добавлен.",
                            "Воинская часть добавлена.", "Место службы добавлено."};
    const QStringList edited{"Сотрудник обновлён.", "Врач обновлён.", "Призывник обновлён.",
                             "Часть обновлена.", "Место обновлено."};
    return id ? edited[index] : added[index];
}
QString Registry::remove(const QString &kind, int id) {
    struct Guard {
        QString kind, relation, error, success;
    };
    const Guard guards[] = {{"employee", "assignment_rows WHERE employee_id",
                             "Нельзя удалить сотрудника: он указан в распределении.", "Сотрудник удалён."},
                            {"doctor", "examination_rows WHERE doctor_id",
                             "Нельзя удалить врача: есть его осмотры.", "Врач удалён."},
                            {"conscript", "examination_rows WHERE conscript_id",
                             "Нельзя удалить призывника: есть осмотры.", "Призывник удалён."},
                            {"unit", "post_rows WHERE unit_id",
                             "Нельзя удалить часть: у неё есть места службы.", "Часть удалена."},
                            {"post", "assignment_rows WHERE post_id",
                             "Нельзя удалить место: на него есть распределения.", "Место удалено."}};
    for (auto &g : guards)
        if (kind == g.kind) {
            require(!scalar("SELECT 1 FROM " + g.relation + "=?", {id}).isValid(), g.error);
            if (kind == "conscript")
                require(!scalar("SELECT 1 FROM assignment_rows WHERE conscript_id=?", {id}).isValid(),
                        "Нельзя удалить призывника: есть распределение.");
            require(query("DELETE FROM " + kind + "_rows WHERE id=?", {id}).numRowsAffected() == 1,
                    "Запись не найдена.");
            return g.success;
        }
    throw QString("Неизвестный тип записи.");
}
QString Registry::examine(const QVariantMap &f) {
    int id = f["id"].toInt(), doctor = f["doctor_id"].toInt(),
        fitness = f.value("partial_fitness", -1).toInt();
    QString conclusion = f["conclusion"].toString();
    require(doctor && fitness >= 0 && fitness <= 4 && !conclusion.trimmed().isEmpty(),
            "Заполните врача, категорию и заключение.");
    auto status = scalar("SELECT status FROM conscript_rows WHERE id=?", {id});
    require(status.isValid(), "Призывник не найден.");
    require(scalar("SELECT 1 FROM doctor_rows WHERE id=?", {doctor}).isValid(), "Врач не найден.");
    require(status.toInt() != 2,
            "Нельзя менять осмотры у распределённого призывника. Сначала отмените распределение.");
    int exam =
        scalar("SELECT id FROM examination_rows WHERE conscript_id=? AND doctor_id=?", {id, doctor}).toInt();
    if (!exam)
        exam = nextId("examination");
    query("INSERT INTO examination_rows VALUES (?,?,?,?,?,?) "
          "ON CONFLICT(conscript_id,doctor_id) DO UPDATE SET "
          "exam_date=excluded.exam_date,partial_fitness=excluded.partial_fitness,conclusion=excluded."
          "conclusion",
          {exam, id, doctor, QDateTime::currentSecsSinceEpoch(), fitness, conclusion});
    // Категория В строже Г, хотя в базе у неё меньший индекс.
    query("UPDATE conscript_rows SET status=1, fitness=(SELECT partial_fitness FROM examination_rows WHERE "
          "conscript_id=? "
          "ORDER BY CASE partial_fitness WHEN 2 THEN 3 WHEN 3 THEN 2 ELSE partial_fitness END DESC LIMIT 1) "
          "WHERE id=?",
          {id, id});
    return "Осмотр зарегистрирован.";
}
QString Registry::assign(const QVariantMap &f) {
    int id = f["id"].toInt(), employee = f["employee_id"].toInt(),
        criterion = f.value("criterion", 1).toInt(), branch = f.value("branch", -1).toInt();
    QString order = f["order_number"].toString().trimmed();
    require(criterion != 2 || (branch >= 0 && branch < 5), "Для критерия по роду войск укажите род войск.");
    auto person = query("SELECT status,fitness,specialty_code FROM conscript_rows WHERE id=?", {id});
    require(person.next(), "Призывник не найден.");
    require(person.value(0).toInt() == 1 && !person.isNull(1) && person.value(1).toInt() <= 1,
            "Призывник не допускается к распределению.");
    require(scalar("SELECT 1 FROM employee_rows WHERE id=?", {employee}).isValid(), "Сотрудник не найден.");
    require(!order.isEmpty(), "Номер приказа обязателен.");
    require(!scalar("SELECT 1 FROM assignment_rows WHERE conscript_id=?", {id}).isValid(),
            "У призывника уже есть действующее распределение.");
    auto posts = query(R"(SELECT p.id,p.post_title,p.specialty_code,
p.slot_count-(SELECT count(*) FROM assignment_rows WHERE post_id=p.id) AS available
FROM post_rows p JOIN unit_rows u ON u.id=p.unit_id
WHERE (?=0 OR p.accepts_minor_limits=1) AND (?!=2 OR u.branch=?) AND available>0
ORDER BY available DESC,p.id)",
                       {person.value(1), criterion, branch});
    require(posts.next(), "Нет подходящих свободных мест.");
    if (criterion == 0) {
        auto code = person.value(2).toString().trimmed();
        while (code.isEmpty() || posts.value(2).toString() != code)
            require(posts.next(), "Не удалось подобрать место по выбранному критерию.");
    }
    query("INSERT INTO assignment_rows VALUES (?,?,?,?,?,?)",
          {nextId("assignment"), id, posts.value(0), employee, QDateTime::currentSecsSinceEpoch(), order});
    query("UPDATE conscript_rows SET status=2 WHERE id=?", {id});
    return "Призывник распределён на место «" + posts.value(1).toString() + "».";
}
QString Registry::cancel(int id) {
    require(query("DELETE FROM assignment_rows WHERE conscript_id=?", {id}).numRowsAffected() == 1,
            "Распределение не найдено.");
    query("UPDATE conscript_rows SET status=1 WHERE id=?", {id});
    return "Распределение отменено.";
}
