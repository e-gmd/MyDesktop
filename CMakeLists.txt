cmake_minimum_required(VERSION 3.16)

project(MyDesktop VERSION 0.1 LANGUAGES CXX)

set(CMAKE_AUTOMOC ON)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2)
find_package(Qt6 QUIET OPTIONAL_COMPONENTS WaylandCompositor)

qt_add_executable(appMyDesktop
    main.cpp
)

qt_add_qml_module(appMyDesktop
    URI MyDesktop
    VERSION 1.0
    QML_FILES main.qml

    RESOURCES images/icons/hanna.png
    RESOURCES images/wallpaper.png

    SOURCES  model/App/app.h model/App/applistmodel.cpp model/App/applistmodel.h
    SOURCES service/App/appjsonserializer.cpp service/App/appjsonserializer.h service/App/appmanager.cpp service/App/appmanager.h service/App/appserializer.h
    SOURCES controller/appcontroller.cpp controller/appcontroller.h
    SOURCES model/File/filelistmodel.h model/File/filelistmodel.cpp
    SOURCES controller/filecontroller.h controller/filecontroller.cpp
    QML_FILES qml/RightClickMenu.qml
QML_FILES qml/windows/FileExplorer.qml qml/windows/MyWindow.qml
QML_FILES qml/desktop/Desktop.qml qml/desktop/DesktopIcon.qml qml/desktop/Wallpaper.qml
QML_FILES qml/desktop/taskBar/Clock.qml qml/desktop/taskBar/StartMenu.qml qml/desktop/taskBar/TaskBar.qml
QML_FILES qml/windows/ExplorerIcon.qml
RESOURCES images/icons/file.png images/icons/folder.png
QML_FILES qml/windows/FieldEditor.qml
QML_FILES js/WindowManager.js
QML_FILES qml/windows/ExplorerWindow.qml
QML_FILES mainMac.qml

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

include(FetchContent)

FetchContent_Declare(
    json
    GIT_REPOSITORY https://github.com/nlohmann/json.git
    GIT_TAG v3.12.0
)

FetchContent_MakeAvailable(json)

target_link_libraries(appMyDesktop
    PRIVATE
    Qt6::Quick
    Qt6::QuickControls2
    nlohmann_json::nlohmann_json)

if(TARGET Qt6::WaylandCompositor)
    message(STATUS ">>> Mode compositeur Wayland")
    target_link_libraries(appMyDesktop PRIVATE Qt6::WaylandCompositor)
    target_compile_definitions(appMyDesktop PRIVATE HAS_WAYLAND)
    qt_target_qml_sources(appMyDesktop QML_FILES main.qml)
else()
    message(STATUS ">>> Mode sans Wayland (Mac)")
    qt_target_qml_sources(appMyDesktop QML_FILES mainMac.qml)
endif()

include(GNUInstallDirs)
install(TARGETS appMyDesktop
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
