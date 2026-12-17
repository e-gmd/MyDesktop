#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QtQml>


#include <QLocale>
#include <QTranslator>
#include <QQuickStyle>

#include "service/App/appmanager.h"
#include "controller/appcontroller.h"
#include "controller/filecontroller.h"
#include "model/App/applistmodel.h"
#include "model/File/filelistmodel.h"


int main(int argc, char *argv[])
{
    qputenv("QT_IM_MODULE", QByteArray("qtvirtualkeyboard"));

    QGuiApplication app(argc, argv);

    QTranslator translator;
    const QStringList uiLanguages = QLocale::system().uiLanguages();
    for (const QString &locale : uiLanguages) {
        const QString baseName = "MyDesktop_" + QLocale(locale).name();
        if (translator.load(":/i18n/" + baseName)) {
            app.installTranslator(&translator);
            break;
        }
    }

    QQuickStyle::setStyle("Basic");

    std::string appSavingFilePath = "save.json";
    AppJsonSerializer serializer(appSavingFilePath);

    AppManager appManager(&serializer);
    AppController appController(appManager);
    AppListModel appListModel(appManager);

    FileController fileController;


    QQmlApplicationEngine engine;

    engine.rootContext()->setContextProperty("appController", &appController);
    engine.rootContext()->setContextProperty("appListModel", &appListModel);

    QObject::connect(&appController,&AppController::appListChanged,
        &appListModel,&AppListModel::refresh);


    qmlRegisterType<FileListModel>("MyDesktop", 1, 0, "FileListModel");
    engine.rootContext()->setContextProperty("fileController", &fileController);


    #ifdef HAS_WAYLAND
        const QUrl url(QStringLiteral("qrc:/MyDesktop/main.qml"));
    #else
        const QUrl url(QStringLiteral("qrc:/MyDesktop/mainMac.qml"));
    #endif

    QObject::connect(
    &engine,
        &QQmlApplicationEngine::objectCreated,
        &app,
        [url](QObject *obj, const QUrl &objUrl) {
            if (!obj && url == objUrl)
                QCoreApplication::exit(-1);
        },
        Qt::QueuedConnection);
    engine.load(url);



    return QGuiApplication::exec();
}
