#pragma once
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QVariantMap>
#include <functional>

class Database {
  public:
    Database();
    ~Database();
    Q_DISABLE_COPY(Database)

    void open(const QString &path, bool clear, bool seed);
    void transaction(const std::function<void()> &work);
    QSqlQuery query(const QString &sql, const QVariantList &args = {});
    QVariant scalar(const QString &sql, const QVariantList &args = {});
    QVariantMap readAll();
    int nextId(const QString &entity);
    void saveRecord(const QString &entity, int id, const QVariantMap &values);

  private:
    QSqlDatabase connection;
    void runScript(const QString &resource);
    QVariantList readRows(const QString &entity);
};
