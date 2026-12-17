
#ifndef APP_H
#define APP_H

#include <string>


enum class AppAction {
    Open,
    Close,
    AddToDesktop,
    RemoveFromDesktop,
    Pin,
    Unpin
};

class App
{
public:
    App() = default;
    App(std::string id, std::string name, std::string iconPath, std::string executable, std::string description) :
        _id(id), _name(name), _iconPath(iconPath), _executable(executable), _description(description){}

    std::string getId() const {return _id;}
    std::string getName() const {return _name;}
    std::string getIconPath() const {return _iconPath;}
    std::string getExecutable() const {return _executable;}
    std::string getDescription() const {return _description;}

    bool onDesktop = false;
    bool pinned = false;
    bool running = false;


private:
    std::string _id;
    std::string _name;
    std::string _iconPath;
    std::string _executable;
    std::string _description;

};
#endif // APP_H
