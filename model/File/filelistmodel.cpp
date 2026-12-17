#include "filelistmodel.h"

FileListModel::FileListModel(QObject *parent)
    : QAbstractListModel{parent}
{}


int FileListModel::rowCount(const QModelIndex& parent) const
{
    if (parent.isValid())
        return 0;

    return _files.size();
}

void FileListModel::setController(FileController *controller)
{
    connect(controller, &FileController::fileListChanged,
            this, [this](const QString &path) {
        if(path==_currentPath)refresh();
            });

    //connect(controller, &FileController::fileListChanged,this, &FileListModel::refresh);

}


QVariant FileListModel::data(const QModelIndex& index, int role) const{
    if (!index.isValid() || index.row() >= _files.size())
        return {};

    const QFileInfo& file = _files.at(index.row());

    switch (role) {
    case NameRole:
        return file.fileName();

    case PathRole:
        return file.absoluteFilePath();

    case IsDirectoryRole:
        return file.isDir();

    case SizeRole:
        return file.size();
    default:
        return {};
    }

}

QHash<int, QByteArray> FileListModel::roleNames() const
{
    return {
        {NameRole, "name"},
        {PathRole, "filePath"},
        {IsDirectoryRole, "isDirectory"},
        {SizeRole, "size"}
    };
}

void FileListModel::refresh()
{
    beginResetModel();

    QDir dir(_currentPath);

    QFileInfoList entries = dir.entryInfoList(
        QDir::AllEntries | QDir::NoDotAndDotDot
        );

    _files = entries;

    endResetModel();
}

QString FileListModel::currentPath() const
{
    return _currentPath;
}

void FileListModel::setCurrentPath(const QString& path)
{

    QString newPath = QDir::cleanPath(path);

    _currentPath = newPath;

    emit currentPathChanged();
    refresh();
}


void FileListModel::cd(QString filepath)
{
    setCurrentPath(filepath);
}
