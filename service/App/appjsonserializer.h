#ifndef APPJSONSERIALIZER_H
#define APPJSONSERIALIZER_H

#include "appserializer.h"
#include <nlohmann/json.hpp>

using json = nlohmann::json;
void to_json(json& j, const App& app);
void from_json(const json& j, App& app);

class AppJsonSerializer : public AppSerializer
{
public:
    AppJsonSerializer(const std::string& path) : AppSerializer(path){}

    std::vector<App> load() override;
    void save(std::vector<App> apps) override;

};

#endif // APPJSONSERIALIZER_H
