cmake_minimum_required(VERSION 3.21)
project(Commissariat LANGUAGES CXX)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick QuickControls2 Sql)
qt_standard_project_setup(REQUIRES 6.5)
include(CTest)

if(MSVC)
    add_compile_options(/utf-8)
endif()

add_library(commissariat_core OBJECT
    Database.cpp Database.h
    Registry.cpp Registry.h
    Records.cpp
    Service.cpp
    Settings.cpp Settings.h
)
target_compile_features(commissariat_core PUBLIC cxx_std_17)
target_link_libraries(commissariat_core PUBLIC Qt6::Quick Qt6::QuickControls2 Qt6::Sql)

qt_add_resources(commissariat_core assets
    PREFIX "/"
    FILES
        schema.sql
        seed.sql
        icons.otf
        MaterialIcons_LICENSE.txt
        qml/Icons.js
        qml/ActionButton.qml
        qml/CalendarDialog.qml
        qml/Card.qml
        qml/Choice.qml
        qml/Details.qml
        qml/Editor.qml
        qml/Field.qml
        qml/Glyph.qml
        qml/LabelText.qml
        qml/Main.qml
        qml/ModalPopup.qml
        qml/Panel.qml
        qml/Records.qml
        qml/Reports.qml
)

qt_add_executable(commissariat main.cpp)
target_link_libraries(commissariat PRIVATE commissariat_core)

if(BUILD_TESTING)
    find_package(Qt6 REQUIRED COMPONENTS Test)
    qt_add_executable(scenarios tests.cpp)
    target_link_libraries(scenarios PRIVATE commissariat_core Qt6::Test)

    add_test(NAME scenarios COMMAND scenarios)
    set_tests_properties(scenarios PROPERTIES
        ENVIRONMENT "QT_QPA_PLATFORM=offscreen;QT_QUICK_BACKEND=software;QT_SCALE_FACTOR=1"
    )
endif()
