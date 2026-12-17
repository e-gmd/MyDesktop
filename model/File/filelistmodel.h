#ifndef FILELISTMODEL_H
#define FILELISTMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include <QFileInfo>
#include <QDir>
#include "controller/filecontroller.h"

class FileListModel : public QAbstractListModel
{
    Q_OBJECT
public:
    enum Roles{
        IdRole = Qt::UserRole + 1,
        NameRole,
        PathRole,
        IsDirectoryRole,
        SizeRole,
    };

    Q_PROPERTY(QString currentPath
                   READ currentPath
                       WRITE setCurrentPath
                           NOTIFY currentPathChanged)

    Q_INVOKABLE void setController(FileController *controller);

    FileListModel(QObject *parent = nullptr);

    int rowCount(const QModelIndex& parent = QModelIndex()) const override;

    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;

    QHash<int, QByteArray> roleNames() const override;

    QString currentPath() const;
    void setCurrentPath(const QString& path);

signals:
    void currentPathChanged();

public slots :
    void refresh();
    Q_INVOKABLE void cd(QString filepath);

private:
    QList<QFileInfo> _files;
    QString _currentPath;

};

#endif // FILELISTMODEL_H
