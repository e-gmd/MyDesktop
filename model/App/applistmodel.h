#ifndef APPLISTMODEL_H
#define APPLISTMODEL_H

#include <QObject>
#include <QAbstractListModel>
#include "service/App/appmanager.h"

class AppListModel : public QAbstractListModel
{
    Q_OBJECT
public:
    enum Roles {
        IdRole = Qt::UserRole + 1,
        NameRole,
        IconRole,
        DescriptionRole,
        OnDesktopRole,
        PinnedRole,
        RunningRole
    };


    explicit AppListModel(AppManager& manager, QObject* parent = nullptr);

    int rowCount(const QModelIndex& parent = QModelIndex()) const override;

    QVariant data(const QModelIndex& index, int role = Qt::DisplayRole) const override;

    QHash<int, QByteArray> roleNames() const override;


public slots :
    void refresh();

private:
    AppManager& manager_;
};

#endif // APPLISTMODEL_H
