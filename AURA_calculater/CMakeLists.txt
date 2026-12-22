cmake_minimum_required(VERSION 3.16)

project(AURA_calculater VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(appAURA_calculater
    main.cpp
)

qt_add_qml_module(appAURA_calculater
    URI AURA_calculater
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES StartUI.qml
        SOURCES backend.h backend.cpp
        QML_FILES calculate.qml
        QML_FILES list_players.qml

        RESOURCES
        RESOURCES images/artistic-blurry-colorful-wallpaper-background.jpg
        QML_FILES first_start.qml
        QML_FILES about.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appAURA_calculater PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appAURA_calculater
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appAURA_calculater
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appAURA_calculater
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
