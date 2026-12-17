import QtQuick
import QtQuick.Controls

import MyDesktop 1.0

Item {
    id : root

    property string currentPath: "/Users/emma/Desktop/testbench"
    width : parent.width

    FileListModel {
        id: fileModel

        currentPath: root.currentPath

        Component.onCompleted: {
            setController(fileController)
        }
    }

    Column {
        anchors.fill: parent
        spacing: 5
        Row {
            height: 20
            spacing: 10
            Button{
                id : backbutton
                text: "back"
                height: parent.height
                onClicked: fileModel.cd(fileModel.currentPath + "/..")

            }

            Text {
                color: "white"
                text: "current path : " + fileModel.currentPath
            }
        }

        ListView {
            width: parent.width
            height: parent.height - backbutton.height - parent.spacing

            model: fileModel
            clip: true

            delegate: ExplorerIcon {
                width: root.width
                itemid: filePath
                label: name
                onClicked: {
                    if (fileController.isDir(itemid))
                        fileModel.cd(itemid)
                    else
                        fileController.openFile(itemid)
                }
            }
        }
    }


}