#include "filecontroller.h"


FileController::FileController(QObject *parent)
    : QObject{parent}
{}


void FileController::createDir(QString path, QString name)
{
    QDir dir(path);

    dir.mkpath(name);

    emit fileListChanged(path);

}

void FileController::renameFile(QString filepath, QString newName)
{
    QFileInfo fileInfo(filepath);
    QString dirPath = fileInfo.absolutePath();


    QFile file(filepath);
    file.rename(dirPath + "/" + newName);

    emit fileListChanged(dirPath);
}

void FileController::moveFile(QString filepath, QString newPath)
{
    QFileInfo fileInfo(filepath);

    QString fileName = fileInfo.fileName();

    QFile file(filepath);

    file.rename(newPath.append("/")+fileName);


    emit fileListChanged(fileInfo.absolutePath());
}


void FileController::copyFile(QString filepath)
{

    QFile file(filepath);
    QFileInfo fileinfo(filepath);
    QString ext = fileinfo.completeSuffix();

    file.copy(filepath + "_new."+ ext);

    emit fileListChanged(fileinfo.absolutePath());
}

void FileController::deleteFile(QString filepath)
{
    QFileInfo fileinfo(filepath);
    QFile file(filepath);
    file.remove();

    emit fileListChanged(fileinfo.absolutePath());


}

void FileController::openFile(QString filepath)
{
    QFileInfo fileinfo(filepath);
    if (fileinfo.isDir()){
        qDebug()<<"ne devrait jamais etre appelé";
        return;
    }
   QDesktopServices::openUrl(QUrl::fromLocalFile(filepath));
}

bool FileController::isDir(QString filepath)
{
    QFileInfo fileinfo(filepath);
    return fileinfo.isDir();
}

QVariantList FileController::availableActions(const QString& filepath)
{
    QVariantList actions;

    if(isDir(filepath))
        {actions.append(QVariantMap{
            {"action", static_cast<int>(FileAction::Open)},
            {"text", "Open"}
        });
    }

    actions.append(QVariantMap{
        {"action", static_cast<int>(FileAction::Delete)},
        {"text", "Delete"}
    });

    // actions.append(QVariantMap{
    //     {"action", static_cast<int>(FileAction::Rename)},
    //     {"text", "Rename"}
    // });

    // actions.append(QVariantMap{
    //     {"action", static_cast<int>(FileAction::Move)},
    //     {"text", "Move"}
    // });

    actions.append(QVariantMap{
        {"action", static_cast<int>(FileAction::Copy)},
        {"text", "Copy"}
    });

    if(isDir(filepath)){
        actions.append(QVariantMap{
            {"action", static_cast<int>(FileAction::NewDir)},
            {"text", "New folder"}
        });
    }

    return actions;

}

void FileController::executeAction(const QString& filepath, int action)
{
    auto appAction = static_cast<FileAction>(action);

    switch (appAction) {
    case FileAction::Open:
        openFile(filepath);
        break;

    case FileAction::Delete:
        deleteFile(filepath);
        break;

    case FileAction::Copy:
        copyFile(filepath);
        break;

    case FileAction::NewDir:
        createDir(filepath);
        break;

    default:
        qDebug()<<" il y a des cas que j'ai pas géré et c'est ok";
        break;
    }
}
