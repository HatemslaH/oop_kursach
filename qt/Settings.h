#pragma once
#include <QString>

struct Settings {
    QString databasePath;
    bool clearDatabase;
    bool seedDatabase;

    static Settings load();
};
