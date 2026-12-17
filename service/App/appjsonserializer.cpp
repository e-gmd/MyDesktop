#include "appjsonserializer.h"


std::vector<App> AppJsonSerializer::load()
{
    std::ifstream file(_filePath);
    std::vector<App> apps;

    if (!file.is_open())
        std::cerr << "File oppening error \n";

    try
    {
        json data;
        file >> data;

        apps = data.get<std::vector<App>>();
    }
    catch (const json::exception& e)
    {
        std::cerr << "JSON loading error: " << e.what() << '\n';
    }
    std::cout << "Apps loaded"<< std::endl;

    return apps;
}

void AppJsonSerializer::save(std::vector<App> apps)
{
    std::ofstream file(_filePath);

    if (!file.is_open())
        return;

    json data = apps;
    file << data.dump(4);

    std::cout << "Apps saved"<< std::endl;
}

void to_json(json& j, const App& app)
{
    j = {
        {"id", app.getId()},
        {"name", app.getName()},
        {"iconPath", app.getIconPath()},
        {"executable", app.getExecutable()},
        {"description", app.getDescription()},
        {"onDesktop", app.onDesktop},
        {"pinned", app.pinned},
        {"running", app.running}
    };
}

void from_json(const json& j, App& app)
{
    app = App(
        j.at("id").get<std::string>(),
        j.at("name").get<std::string>(),
        j.at("iconPath").get<std::string>(),
        j.at("executable").get<std::string>(),
        j.at("description").get<std::string>()
        );

    app.onDesktop = j.value("onDesktop", false);
    app.pinned = j.value("pinned", false);
    app.running = j.value("running", false);
}