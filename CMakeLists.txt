cmake_minimum_required(VERSION 3.16)

project(MyDesktop VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.2 COMPONENTS Quick REQUIRED QuickControls2)

qt_add_executable(appMyDesktop
    main.cpp
)

qt_add_qml_module(appMyDesktop
    URI MyDesktop
    VERSION 1.0
    QML_FILES main.qml
    QML_FILES
    QML_FILES
    QML_FILES
    RESOURCES images/icons/hanna.png
    RESOURCES images/wallpaper.png
    QML_FILES qml/taskBar/TaskBar.qml
    QML_FILES
    QML_FILES qml/desktop/Desktop.qml qml/desktop/DesktopIcon.qml qml/desktop/Wallpaper.qml
    QML_FILES qml/taskBar/Clock.qml
    QML_FILES qml/taskBar/StartMenu.qml
    SOURCES model/app.h
    SOURCES model/appmanager.h model/appmanager.cpp
    SOURCES controller/appcontroller.h controller/appcontroller.cpp
    SOURCES model/applistmodel.h model/applistmodel.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appMyDesktop PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appMyDesktop
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appMyDesktop
    PRIVATE
    Qt6::Quick
    Qt6::QuickControls2)

include(GNUInstallDirs)
install(TARGETS appMyDesktop
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
