#ifndef FILECONTROLLER_H
#define FILECONTROLLER_H

#include <QObject>
#include <QFile>
#include <QDir>
#include <QUrl>
#include <QDesktopServices>
#include <QVariantMap>
#include <QVariantList>


enum class FileAction {
    Open,
    Delete,
    Move,
    Copy,
    Rename,
    NewDir,
};

class FileController : public QObject
{
    Q_OBJECT
public:
    explicit FileController(QObject *parent = nullptr);

    Q_INVOKABLE void createDir(QString path, QString name="New directory");
    void copyFile(QString filepath);
    void deleteFile(QString filepath);
    Q_INVOKABLE void openFile(QString filepath);
    Q_INVOKABLE bool isDir(QString filepath);
    Q_INVOKABLE void renameFile(QString filepath, QString newName);
    Q_INVOKABLE void moveFile(QString filepath, QString newPath);

    Q_INVOKABLE QVariantList availableActions(const QString& filepath);
    Q_INVOKABLE void executeAction(const QString& filepath, int action);

signals:
    void fileListChanged(const QString &filepath);

};

#endif // FILECONTROLLER_H
