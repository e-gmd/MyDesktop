#ifndef APPSERIALIZER_H
#define APPSERIALIZER_H

#include <fstream>  // Lecture et écriture de fichiers
#include <iostream> // Affichage console
#include <string>   // Manipulation de chaînes
#include <vector>

#include "model/App/app.h"

class AppSerializer
{
public:
    AppSerializer(const std::string& path) : _filePath(path) {}

    virtual std::vector<App> load() = 0;
    virtual void save(std::vector<App> apps) = 0;

protected:
    std::string _filePath;

};

#endif // APPSERIALIZER_H
