import QtQuick 2.15

MyWindow {
    id: win
    title : "test"
    x:100
    y:100

    property string currentPath
    FileExplorer {
        anchors.fill: parent
        currentPath: win.currentPath
    }
}