#include "Registry.h"
#include "Settings.h"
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
    const auto settings = Settings::load();
    try {
        registry.open(settings.databasePath, settings.clearDatabase, settings.seedDatabase);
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
