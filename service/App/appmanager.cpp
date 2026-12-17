#include "appmanager.h"


AppManager::AppManager(AppSerializer* serializer) : _serializer(serializer)
{
    const App hanna("hanna","Hanna","../../images/icons/hanna.png","","Ma bff quoi");
    const App nana("nana","Nana","../../images/icons/hanna.png","","Ma meilleur copine quoi");

    addApp(hanna);
    addApp(nana);

    _apps = _serializer->load();

}


void AppManager::addApp(const App& app)
{
    if (findApp(app.getId()) != nullptr)
        return;

    _apps.push_back(app);
    _serializer->save(_apps);

}

// j'aime pas
bool AppManager::removeApp(const std::string& id)
{
    auto it = std::find_if(
        _apps.begin(),
        _apps.end(),
        [&id](const App& app) {
            return app.getId() == id;
        }
        );

    if (it == _apps.end())
        return false;

    _apps.erase(it);
    _serializer->save(_apps);
    return true;
}


App* AppManager::findApp(const std::string& id)
{

    auto it = std::find_if(
        _apps.begin(),
        _apps.end(),
        [&id](const App& app) {
            return app.getId() == id;
        }
        );

    if (it == _apps.end())
        return nullptr;

    return &(*it);
}


const std::vector<App>& AppManager::getApps() const
{
    return _apps;
}


void AppManager::launchApp(const std::string& id)
{
    App* app = findApp(id);

    if (app == nullptr){
        std::cout<<" app not found..."<<std::endl;
        return;
    }

    app->running = true;
    std::cout<<app->getName()<<" launched..."<<std::endl;
    _serializer->save(_apps);
}

void AppManager::closeApp(const std::string& id)
{
    App * app = findApp(id);
    if (app == nullptr) {
        std::cout<<" app not found..."<<std::endl;
        return;
    }

    app->running = false;
    std::cout<<app->getName()<<" closed..."<<std::endl;
    _serializer->save(_apps);
}


void AppManager::addToDesktop(const std::string& id)
{
    App * app = findApp(id);
    if (app == nullptr) {
        std::cout<<" app not found..."<<std::endl;
        return;
    }

    app->onDesktop = true;
    _serializer->save(_apps);

}


void AppManager::removeFromDesktop(const std::string& id)
{
    App * app = findApp(id);
    if (app == nullptr) {
        std::cout<<" app not found..."<<std::endl;
        return;
    }

    app->onDesktop = false;
    _serializer->save(_apps);

}


void AppManager::pinApp(const std::string& id)
{
    App * app = findApp(id);
    if (app == nullptr) {
        std::cout<<" app not found..."<<std::endl;
        return;
    }

    app->pinned = true;
    _serializer->save(_apps);
}


void AppManager::unpinApp(const std::string& id)
{
    App * app = findApp(id);
    if (app == nullptr) {
        std::cout<<" app not found..."<<std::endl;
        return;
    }

    app->pinned = false;
    _serializer->save(_apps);
}
