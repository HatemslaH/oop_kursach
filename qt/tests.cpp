#include "Registry.h"
#include <QFontDatabase>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQuickItem>
#include <QQuickStyle>
#include <QQuickWindow>
#include <QTemporaryDir>
#include <QtTest>

class Scenarios : public QObject {
    Q_OBJECT
    QTemporaryDir dir;
    QQuickWindow *window = nullptr;

    QQuickItem *find(QString name, QQuickItem *parent = nullptr) {
        if (!parent)
            parent = window->contentItem();
        if (!parent->isVisible())
            return nullptr;
        if (parent->objectName() == name)
            return parent;
        for (auto item : parent->childItems())
            if (auto result = find(name, item))
                return result;
        return nullptr;
    }

    void click(QString name) {
        QTRY_VERIFY2_WITH_TIMEOUT(find(name), qPrintable(name), 1000);
        auto item = find(name);
        QVERIFY2(item->isEnabled(), qPrintable(name));
        QTest::mouseClick(window, Qt::LeftButton, Qt::NoModifier,
                          item->mapToScene(item->boundingRect().center()).toPoint());
        QTest::qWait(240);
    }

    void capture(QString name) {
        auto dest = qEnvironmentVariable("SCREENSHOT_DIR");
        if (!dest.isEmpty())
            QVERIFY(window->grabWindow().save(dest + "/" + name + ".png"));
    }

  private slots:

    void initTestCase() {
        QVERIFY(dir.isValid());
        qputenv("XDG_CONFIG_HOME", dir.path().toUtf8());
        qputenv("APPDATA", dir.path().toUtf8());
        QQuickStyle::setStyle("Basic");
        QFontDatabase::addApplicationFont(":/icons.otf");
    }

    void rules() {
        Registry db;
        db.open(":memory:", false, true);
        auto ok = [&](QString op, QVariantMap row) { return db.apply(op, row)["ok"].toBool(); };
        auto person = [&](int id) { return db.data()["conscript"].toList()[id - 1].toMap(); };
        for (auto kind : QStringList{"doctor", "employee", "unit", "post", "conscript"})
            QVERIFY(!ok("remove:" + kind, {{"id", kind == "employee" ? 3 : kind == "conscript" ? 2 : 1}}));
        QVariantMap exam{{"id", 1}, {"doctor_id", 1}, {"partial_fitness", 2}, {"conclusion", "Запись"}};
        QVERIFY(ok("exam", exam));
        exam["doctor_id"] = 2;
        exam["partial_fitness"] = 3;
        QVERIFY(ok("exam", exam));
        QCOMPARE(person(1)["fitness"].toInt(), 2);
        exam["partial_fitness"] = 4;
        QVERIFY(ok("exam", exam));
        QCOMPARE(person(1)["fitness"].toInt(), 4);
        QCOMPARE(db.data()["examination"].toList().size(), 10);
        QVariantMap order{{"id", 3}, {"employee_id", 1}, {"criterion", 0}};
        QVERIFY(!ok("assign", order));
        order["order_number"] = "1";
        QVERIFY(ok("assign", order));
        QCOMPARE(db.data()["assignment"].toList().last().toMap()["post_id"].toInt(), 5);
        exam["id"] = 3;
        QVERIFY(!ok("exam", exam));
        QVERIFY(ok("cancel", order));
        order["criterion"] = 2;
        QVERIFY(!ok("assign", order));
        order["branch"] = 3;
        QVERIFY(ok("assign", order));
        QCOMPARE(db.data()["assignment"].toList().last().toMap()["post_id"].toInt(), 7);
        order["id"] = 5;
        order["criterion"] = 0;
        QVERIFY(ok("assign", order));
        auto post = db.data()["post"].toList().first().toMap();
        post["slot_count"] = 1;
        QVERIFY(!ok("post", post));
        QVERIFY(ok("cancel", order));
        order["criterion"] = 1;
        QVERIFY(ok("assign", order));
        QCOMPARE(db.data()["assignment"].toList().last().toMap()["post_id"].toInt(), 6);
    }

    void persistence() {
        auto path = dir.filePath("db");
        QVariantMap row{
            {"first_name", "Имя"}, {"last_name", "Фамилия"}, {"birth_date", "01.01.2004"}, {"role", 2}};
        {
            Registry db;
            db.open(path, false, false);
            QVERIFY(db.apply("employee", row)["ok"].toBool());
            row["id"] = 1;
            row["role"] = 1;
            QVERIFY(db.apply("employee", row)["ok"].toBool());
        }
        {
            Registry db;
            db.open(path, false, true);
            QCOMPARE(db.data()["employee"].toList().size(), 1);
            QCOMPARE(db.data()["employee"].toList().first().toMap()["role"].toInt(), 1);
            QVERIFY(db.apply("remove:employee", row)["ok"].toBool());
            row.remove("id");
            QVERIFY(db.apply("employee", row)["ok"].toBool());
            QCOMPARE(db.data()["employee"].toList().first().toMap()["id"].toInt(), 2);
        }
        Registry db;
        db.open(path, true, false);
        QVERIFY(db.data()["employee"].toList().isEmpty());
    }

    void pointerAndModalBarrier() {
        Registry db;
        db.open(":memory:", false, true);
        QQmlApplicationEngine engine;
        engine.rootContext()->setContextProperty("registry", &db);
        engine.load(QUrl("qrc:/qml/Main.qml"));
        QVERIFY(!engine.rootObjects().isEmpty());
        window = qobject_cast<QQuickWindow *>(engine.rootObjects().first());
        QTest::qWait(400);
        auto verifyHover = [&](QString name) {
            auto item = find(name);
            QVERIFY(item);
            const auto center = item->mapToScene(item->boundingRect().center()).toPoint();
            const auto sample = item->mapToScene(QPointF(8, item->height() / 2)).toPoint();
            const auto before = window->grabWindow().pixelColor(sample);
            QTest::mouseMove(window, center);
            QTRY_VERIFY(item->property("hovered").toBool());
            QTRY_VERIFY(window->grabWindow().pixelColor(sample) != before);
        };
        verifyHover("menu1");
        click("menu1");
        verifyHover("employeeRow1");
        verifyHover("employee0");
        const auto background = [&] { return window->grabWindow().pixelColor(20, 410).lightness(); };
        const int initial = background();
        click("employee0");
        QVERIFY(background() < initial * 0.7);
        click("menu3");
        QCOMPARE(window->property("section").toInt(), 1);
        QVERIFY(find("lastName"));
        click("dismiss");
        QTRY_COMPARE(background(), initial);
    }

    void desktop() {
        Registry db;
        db.open(":memory:", false, true);
        QQmlApplicationEngine engine;
        engine.rootContext()->setContextProperty("registry", &db);
        engine.load(QUrl("qrc:/qml/Main.qml"));
        QVERIFY(!engine.rootObjects().isEmpty());
        window = qobject_cast<QQuickWindow *>(engine.rootObjects().first());
        window->resize(1600, 1000);
        QTest::qWait(350);
        capture("card");
        find("card_name")->setProperty("text", "Карточка");
        click("card_save");
        QCOMPARE(db.data()["card"].toMap()["name"].toString(), "Карточка");
        click("menu1");
        click("employee0");
        QVERIFY(find("role"));
        QCOMPARE(find("role")->property("currentIndex").toInt(), -1);
        find("lastName")->setProperty("text", "Сидоров");
        find("firstName")->setProperty("text", "Иван");
        click("role");
        capture("dropdown");
        click("roleOption2");
        click("submit");
        QCOMPARE(db.data()["employee"].toList().size(), 5);
        click("employeeRow5");
        click("employee2");
        click("dismiss");
        QVERIFY(find("employeeRow5"));
        click("employee2");
        click("submit");
        QVERIFY(!find("employeeRow5"));
        QVERIFY(find("search"));
        find("search")->setProperty("text", "елена МОРОЗ");
        QTest::qWait(100);
        QVERIFY(find("employeeRow2"));
        QVERIFY(!find("employeeRow1"));
        click("employeeRow2");
        click("employee1");
        capture("edit");
        click("dismiss");
        click("menu2");
        click("doctor0");
        QVERIFY(find("lastName"));
        find("lastName")->setProperty("text", "Орлова");
        click("submit");
        QVERIFY(find("firstName"));
        find("firstName")->setProperty("text", "Анна");
        click("birth");
        capture("date");
        click("day0_15");
        click("chooseDate");
        QCOMPARE(find("birth")->property("text").toString(), "15.01.2004");
        click("submit");
        QCOMPARE(db.data()["doctor"].toList().size(), 8);
        click("menu3");
        click("theme");
        QTest::qWait(200);
        capture("dark");
        click("theme");
        click("conscriptRow4");
        click("conscript5");
        capture("details");
        click("dismiss");
        click("conscriptRow1");
        click("conscript3");
        capture("exam");
        click("submit");
        capture("rejected");
        click("ack");
        QVERIFY(find("conclusion"));
        find("conclusion")->setProperty("text", "Годен.");
        click("submit");
        QCOMPARE(db.data()["examination"].toList().size(), 9);
        click("conscript4");
        capture("assign");
        QVERIFY(find("order"));
        find("order")->setProperty("text", "Т-1");
        click("submit");
        QCOMPARE(db.data()["assignment"].toList().size(), 2);
        click("cancelAssignment");
        click("dismiss");
        QCOMPARE(db.data()["assignment"].toList().size(), 1);
        click("menu4");
        click("unitRow1");
        capture("units");
        click("postRow1");
        click("post1");
        capture("post");
        click("dismiss");
        click("post2");
        click("submit");
        click("ack");
        QVERIFY(find("postRow1"));
        click("unit0");
        QVERIFY(find("number"));
        find("number")->setProperty("text", "999");
        find("unitName")->setProperty("text", "Часть");
        click("submit");
        click("unitRow6");
        click("post0");
        QVERIFY(find("postTitle"));
        find("postTitle")->setProperty("text", "Место");
        click("submit");
        QVERIFY(find("postRow9"));
        click("menu5");
        click("report1");
        capture("report");
        click("report2");
        QVERIFY(find("reportPerson"));
        find("reportPerson")->setProperty("currentIndex", 3);
        QTest::qWait(100);
        capture("history");
        window->resize(680, 580);
        QTest::qWait(400);
        click("collapse");
        QTest::qWait(150);
        click("menu3");
        QTest::qWait(150);
        capture("narrow");
        QVERIFY(!db.appearance()["overlayOpen"].toBool());
        click("menu4");
        click("unitRow1");
        click("unitTab1");
        click("postRow1");
        click("unitTab0");
        click("unitRow2");
        click("unitTab1");
        QVERIFY(!find("postRow1"));
        QVERIFY(find("postRow4"));
        QVERIFY(!find("post1")->isEnabled());
    }

    void emptyDatabase() {
        Registry db;
        db.open(":memory:", false, false);
        QQmlApplicationEngine engine;
        engine.rootContext()->setContextProperty("registry", &db);
        engine.load(QUrl("qrc:/qml/Main.qml"));
        QVERIFY(!engine.rootObjects().isEmpty());
        window = qobject_cast<QQuickWindow *>(engine.rootObjects().first());
        QTest::qWait(300);
        click("menu5");
        QVERIFY(!find("report2")->isEnabled());
        click("menu3");
        click("conscript0");
        QVERIFY(find("lastName"));
        find("lastName")->setProperty("text", "Петров");
        find("firstName")->setProperty("text", "Иван");
        click("submit");
        click("conscriptRow1");
        click("conscript3");
        QVERIFY(!find("submit")->isEnabled());
        click("dismiss");
        click("conscript4");
        QVERIFY(!find("submit")->isEnabled());
        click("dismiss");
        click("conscript2");
        click("submit");
        QVERIFY(db.data()["conscript"].toList().isEmpty());
    }
};
QTEST_MAIN(Scenarios)
#include "tests.moc"
