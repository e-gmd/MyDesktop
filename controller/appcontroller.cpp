#include "appcontroller.h"
#include <QDebug>


AppController::AppController(AppManager& manager,QObject* parent)
    : QObject(parent),_manager(manager)
{}

void AppController::launchApp(const QString& id)
{
    const std::string appId = id.toStdString();

    App* app = _manager.findApp(appId);

    if (app == nullptr) {
        emit appLaunchFailed(id);
        return;
    }

    _manager.launchApp(appId);

    emit appLaunched(id);
}

QVariantList AppController::availableActions(const QString& id){

    QVariantList actions;

    App* app = _manager.findApp(id.toStdString());


    if (app->running) {
        actions.append(QVariantMap{
            {"action", static_cast<int>(AppAction::Close)},
            {"text", "Close"}
        });
    } else {
        actions.append(QVariantMap{
            {"action", static_cast<int>(AppAction::Open)},
            {"text", "Open"}
        });
    }

    if (app->onDesktop) {
        actions.append(QVariantMap{
            {"action", static_cast<int>(AppAction::RemoveFromDesktop)},
            {"text", "Remove from desktop"}
        });
    } else {
        actions.append(QVariantMap{
            {"action", static_cast<int>(AppAction::AddToDesktop)},
            {"text", "Add to desktop"}
        });
    }

    if (app->pinned) {
        actions.append(QVariantMap{
            {"action", static_cast<int>(AppAction::Unpin)},
            {"text", "Unpin"}
        });
    } else {
        actions.append(QVariantMap{
            {"action", static_cast<int>(AppAction::Pin)},
            {"text", "Pin"}
        });
    }

    return actions;
}


void AppController::executeAction(const QString& id, int action)
{
    auto appAction = static_cast<AppAction>(action);

    switch (appAction) {
    case AppAction::Open:
        launchApp(id);
        emit appListChanged();
        break;

    case AppAction::Close:
        _manager.closeApp(id.toStdString());
        emit appListChanged();
        break;

    case AppAction::AddToDesktop:
        _manager.addToDesktop(id.toStdString());
        emit appListChanged();
        break;

    case AppAction::RemoveFromDesktop:
        _manager.removeFromDesktop(id.toStdString());
        emit appListChanged();
        break;

    case AppAction::Pin:
        _manager.pinApp(id.toStdString());
        emit appListChanged();
        break;

    case AppAction::Unpin:
        _manager.unpinApp(id.toStdString());
        emit appListChanged();
        break;

    }
}

/*
void AppController::addToDesktop(const QString& id)
{
    _manager.addToDesktop(id.toStdString());
    emit appListChanged();
}


void AppController::removeFromDesktop(const QString& id)
{
    _manager.removeFromDesktop(id.toStdString());
    emit appListChanged();
}


void AppController::pinApp(const QString& id)
{
    _manager.pinApp(id.toStdString());
    emit appListChanged();
}


void AppController::unpinApp(const QString& id)
{
    _manager.unpinApp(id.toStdString());
    emit appListChanged();
}*/

