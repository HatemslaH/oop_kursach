#include "Registry.h"
#include <QFile>
#include <QFontDatabase>
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickStyle>

int main(int argc, char **argv) {
    QGuiApplication app(argc, argv);
    QQuickStyle::setStyle("Basic");
    QFontDatabase::addApplicationFont(":/icons.otf");
    Registry registry;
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
    try {
        registry.open(config.value("DB_PATH", ".data/commissariat.db"), flag("CLEAR_DATABASE_ON_START"),
                      flag("SEED_DATABASE"));
    } catch (const QString &error) {
        qCritical().noquote() << error;
        return 1;
    }
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("registry", &registry);
    engine.load(QUrl("qrc:/qml/Main.qml"));
    if (engine.rootObjects().isEmpty())
        return 1;
    return app.exec();
}
