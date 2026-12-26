#pragma once
#include <QObject>
#include <QSqlDatabase>
#include <QSqlQuery>
#include <QVariantMap>

class Registry final : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantMap data READ data NOTIFY changed)
  public:
    Registry();
    ~Registry() override;
    void open(const QString &path, bool clear, bool seed);
    QVariantMap data() const {
        return snapshot;
    }
    Q_INVOKABLE QVariantMap apply(QString operation, QVariantMap fields);
    Q_INVOKABLE QVariantMap appearance() const;
    Q_INVOKABLE bool saveAppearance(QVariantMap settings) const;
  signals:
    void changed();

  private:
    QSqlDatabase db;
    QVariantMap snapshot;
    QSqlQuery query(const QString &sql, const QVariantList &args = {});
    QVariant scalar(const QString &sql, const QVariantList &args = {});
    QVariantMap readAll();
    int nextId(const QString &key);
    QString save(const QString &kind, QVariantMap fields);
    QString remove(const QString &kind, int id);
    QString examine(const QVariantMap &fields);
    QString assign(const QVariantMap &fields);
    QString cancel(int id);
};
