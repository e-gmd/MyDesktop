#include "applistmodel.h"

AppListModel::AppListModel(AppManager& manager, QObject* parent)
    : QAbstractListModel(parent), manager_(manager)
{}

int AppListModel::rowCount(const QModelIndex& parent) const
{
    if (parent.isValid())
        return 0;

    return static_cast<int>(manager_.getApps().size());
}

QVariant AppListModel::data(const QModelIndex& index, int role) const
{
    if (!index.isValid() ||
        index.row() < 0 ||
        index.row() >= rowCount()) {
        return {};
    }

    const App& app = manager_.getApps()[index.row()];

    switch (role) {
    case IdRole:
        return QString::fromStdString(app.getId());

    case NameRole:
        return QString::fromStdString(app.getName());

    case IconRole:
        return QString::fromStdString(app.getIconPath());

    case DescriptionRole:
        return QString::fromStdString(app.getDescription());

    case OnDesktopRole:
        return app.onDesktop;

    case PinnedRole:
        return app.pinned;

    case RunningRole:
        return app.running;

    default:
        return {};
    }
}

QHash<int, QByteArray> AppListModel::roleNames() const
{
    return {
        {IdRole, "appId"},
        {NameRole, "name"},
        {IconRole, "iconPath"},
        {DescriptionRole, "description"},
        {OnDesktopRole,"onDesktop"},
        {PinnedRole, "pinned"},
        {RunningRole,"running"}
    };
}

void AppListModel::refresh()
{
    beginResetModel();
    endResetModel();
}