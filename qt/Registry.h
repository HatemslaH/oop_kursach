#pragma once
#include "Database.h"
#include <QObject>
#include <QVariantMap>

class Registry final : public QObject {
    Q_OBJECT
    Q_PROPERTY(QVariantMap data READ data NOTIFY changed)
  public:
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
    Database db;
    QVariantMap snapshot;
    QString execute(const QString &operation, const QVariantMap &fields);
    static void require(bool ok, const QString &message);
    QString save(const QString &kind, const QVariantMap &fields);
    QString savePost(int id, const QVariantMap &fields);
    QString remove(const QString &kind, int id);
    QString examine(const QVariantMap &fields);
    QString assign(const QVariantMap &fields);
    QString cancel(int id);
};
