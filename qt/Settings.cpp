#include "Settings.h"
#include "Registry.h"
#include <QDir>
#include <QJsonDocument>
#include <QSaveFile>

namespace {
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
} // namespace

Settings Settings::load() {
    QFile file(".env");
    QMap<QString, QString> config;
    if (file.open(QFile::ReadOnly)) {
        while (!file.atEnd()) {
            auto line = QString::fromUtf8(file.readLine()).trimmed();
            int sep = line.indexOf('=');
            if (sep <= 0 || line.startsWith('#'))
                continue;
            auto value = line.mid(sep + 1).trimmed();
            if (value.size() >= 2 && (value.front() == '"' || value.front() == '\'') &&
                value.front() == value.back())
                value = value.mid(1, value.size() - 2);
            config[line.left(sep).trimmed()] = value;
        }
    } else
        config["SEED_DATABASE"] = "true";
    auto flag = [&](QString key) {
        return QStringList{"true", "1", "yes"}.contains(config.value(key).toLower());
    };
    return {config.value("DB_PATH", ".data/commissariat.db"), flag("CLEAR_DATABASE_ON_START"),
            flag("SEED_DATABASE")};
}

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
