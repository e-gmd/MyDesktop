#ifndef APPCONTROLLER_H
#define APPCONTROLLER_H
//#pragma once

#include <QObject>
#include <QString>
#include <QVariantMap>
#include <QVariantList>

#include "service/App/appmanager.h"

class AppController : public QObject
{
    Q_OBJECT

public:
    explicit AppController(
        AppManager& manager,
        QObject* parent = nullptr
        );

    Q_INVOKABLE void launchApp(const QString& id);

    Q_INVOKABLE QVariantList availableActions(const QString& id);
    Q_INVOKABLE void executeAction(const QString& id, int action);

signals:
    void appLaunched(const QString& id);
    void appLaunchFailed(const QString& id);

    void appListChanged();

private:
    AppManager& _manager;
};

#endif // APPCONTROLLER_H