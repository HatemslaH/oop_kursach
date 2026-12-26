#include "Database.h"
#include <QDateTime>
#include <QDir>
#include <QSqlError>
#include <QSqlRecord>
#include <QUuid>

namespace {
const QStringList entities{"employee", "doctor", "conscript", "unit", "post", "examination", "assignment"};

QVariantMap displayRow(const QSqlRecord &record) {
    QVariantMap row;
    for (int i = 0; i < record.count(); ++i) {
        const auto name = record.fieldName(i);
        auto value = record.value(i);
        if (name == "birth_date" || name == "exam_date")
            value = QDateTime::fromSecsSinceEpoch(value.toLongLong()).toString("dd.MM.yyyy");
        row.insert(name, value);
    }
    if (row.contains("last_name")) {
        QStringList names{row["last_name"].toString(), row["first_name"].toString(),
                          row["middle_name"].toString()};
        row["fullName"] = names.join(' ').trimmed();
    }
    return row;
}
} // namespace

Database::Database() : connection(QSqlDatabase::addDatabase("QSQLITE", QUuid::createUuid().toString())) {}

Database::~Database() {
    const auto name = connection.connectionName();
    connection = QSqlDatabase();
    QSqlDatabase::removeDatabase(name);
}

QSqlQuery Database::query(const QString &sql, const QVariantList &args) {
    QSqlQuery q(connection);
    if (!q.prepare(sql))
        throw q.lastError().text();
    for (auto &a : args)
        q.addBindValue(a);
    if (!q.exec())
        throw q.lastError().text();
    return q;
}

QVariant Database::scalar(const QString &sql, const QVariantList &args) {
    auto q = query(sql, args);
    return q.next() ? q.value(0) : QVariant();
}

void Database::transaction(const std::function<void()> &work) {
    query("BEGIN IMMEDIATE");
    try {
        work();
        query("COMMIT");
    } catch (...) {
        connection.rollback();
        throw;
    }
}

void Database::runScript(const QString &resource) {
    QFile file(resource);
    if (!file.open(QFile::ReadOnly))
        throw file.errorString();
    // В ресурсах schema.sql и seed.sql каждая строка содержит один запрос.
    while (!file.atEnd()) {
        const auto sql = QString::fromUtf8(file.readLine()).trimmed();
        if (!sql.isEmpty())
            query(sql);
    }
}

void Database::open(const QString &path, bool clear, bool seed) {
    QDir().mkpath(QFileInfo(path).absolutePath());
    connection.setDatabaseName(path);
    if (!connection.open())
        throw connection.lastError().text();
    transaction([&] {
        const int version = scalar("PRAGMA user_version").toInt();
        if (version > 1)
            throw QString("Неизвестная версия базы данных.");
        if (version == 0)
            runScript(":/schema.sql");

        bool empty = true;
        const auto tables = entities + QStringList{"commissariat", "id_sequence"};
        for (const auto &table : tables) {
            if (clear)
                query("DELETE FROM " + table + "_rows");
            else if (seed && scalar("SELECT 1 FROM " + table + "_rows LIMIT 1").isValid()) {
                empty = false;
                break;
            }
        }
        if (seed && empty)
            runScript(":/seed.sql");
    });
}

QVariantList Database::readRows(const QString &entity) {
    QString sql = "SELECT * FROM " + entity + "_rows ORDER BY id";
    if (entity == "post")
        sql = R"(SELECT p.*, u.number,
                      (SELECT COUNT(*) FROM assignment_rows WHERE post_id=p.id) AS occupied
               FROM post_rows p JOIN unit_rows u ON u.id=p.unit_id
               ORDER BY p.id)";
    auto rows = query(sql);
    QVariantList result;
    while (rows.next())
        result.append(displayRow(rows.record()));
    return result;
}

QVariantMap Database::readAll() {
    QVariantMap result;
    for (const auto &entity : entities)
        result[entity] = readRows(entity);
    const QVariantMap defaultCard{{"name", "Военный комиссариат"}, {"address", ""}, {"phone", ""}};
    result["card"] = readRows("commissariat").value(0, defaultCard);
    return result;
}

int Database::nextId(const QString &entity) {
    const auto sequence = scalar("SELECT next_id FROM id_sequence_rows WHERE key=?", {entity}).toInt();
    const auto lastId = scalar("SELECT MAX(id) FROM " + entity + "_rows").toInt();
    const int id = qMax(sequence, lastId + 1);
    query("INSERT OR REPLACE INTO id_sequence_rows VALUES (?,?)", {entity, id + 1});
    return id;
}

void Database::saveRecord(const QString &entity, int id, const QVariantMap &values) {
    const QString table = entity + "_rows";
    auto columns = values.keys();
    auto args = values.values();
    if (id) {
        QStringList assignments;
        for (const auto &column : columns)
            assignments << column + "=?";
        args << id;
        const auto sql = "UPDATE " + table + " SET " + assignments.join(", ") + " WHERE id=?";
        if (query(sql, args).numRowsAffected() != 1)
            throw QString("Запись не найдена.");
        return;
    }
    columns << "id";
    args << nextId(entity);
    const QString placeholders = QStringList(columns.size(), "?").join(", ");
    query("INSERT INTO " + table + " (" + columns.join(", ") + ") VALUES (" + placeholders + ")", args);
}
