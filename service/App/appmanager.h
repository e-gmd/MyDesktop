#ifndef APPMANAGER_H
#define APPMANAGER_H

#include <vector>
#include <iostream>

#include "model/App/app.h"
#include "service/App/appjsonserializer.h"


class AppManager
{
public:
    AppManager(AppSerializer* serializer);

    void addApp(const App&app);
    bool removeApp(const std::string& id);

    App* findApp(const std::string& id);

    const std::vector<App>& getApps() const;

    void launchApp(const std::string& id);
    void closeApp(const std::string& id);

    // Préférences
    void addToDesktop(const std::string& id);
    void removeFromDesktop(const std::string& id);

    void pinApp(const std::string& id);
    void unpinApp(const std::string& id);


private:
    std::vector<App> _apps;
    AppSerializer* _serializer;

};

#endif // APPMANAGER_H
