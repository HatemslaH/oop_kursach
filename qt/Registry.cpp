#include "Registry.h"

void Registry::require(bool ok, const QString &message) {
    if (!ok)
        throw message;
}

void Registry::open(const QString &path, bool clear, bool seed) {
    db.open(path, clear, seed);
    snapshot = db.readAll();
}

QVariantMap Registry::apply(QString operation, QVariantMap fields) {
    QString message;
    QVariantMap updated;
    try {
        db.transaction([&] {
            message = execute(operation, fields);
            updated = db.readAll();
        });
    } catch (const QString &error) {
        return {{"ok", false}, {"message", error}};
    }
    snapshot = std::move(updated);
    emit changed();
    return {{"ok", true}, {"message", message}};
}

QString Registry::execute(const QString &operation, const QVariantMap &fields) {
    const int id = fields.value("id").toInt();
    if (operation == "card") {
        db.query("INSERT OR REPLACE INTO commissariat_rows VALUES (1,?,?,?)",
                 {fields["name"], fields["address"], fields["phone"]});
        return "Карточка военкомата сохранена.";
    }
    if (operation == "exam")
        return examine(fields);
    if (operation == "assign")
        return assign(fields);
    if (operation == "cancel")
        return cancel(id);
    if (operation.startsWith("remove:"))
        return remove(operation.mid(7), id);
    return save(operation, fields);
}
