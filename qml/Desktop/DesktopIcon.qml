import QtQuick 2.15
import QtQuick.Controls
import ".."
import "../windows"

import "../../js/WindowManager.js" as WindowManager
import MyDesktop 1.0

Button {
    id: root

    // Propriétés personnalisées
    property string itemid
    property string label
    property url iconSource: ""
    property bool showLabel: true

    property string type
    property var controller: type === "app"
                             ? appController
                             : fileController

    width: 90
    height: showLabel ? root.width : 0.3*root.width

    Component.onCompleted: {
        if(root.type == "file"){
            if(root.iconSource == ""){
                if (root.controller.isDir(root.itemid))
                    root.iconSource = "../../images/icons/folder.png"
                else
                    root.iconSource = "../../images/icons/file.png"
            }
        }
    }


    background: Rectangle {
        color: root.down ? "#554a6075" : "transparent"
        radius: 8
    }

    contentItem: Column {
        spacing: 4

        Image {
            source: root.iconSource

            width: 0.6*root.width
            height: 0.6*root.width

            anchors.horizontalCenter: parent.horizontalCenter

            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: root.label

            visible: root.showLabel

            color: "white"
            font.pixelSize: 12
            clip: true
            font.bold: true

            anchors.horizontalCenter: parent.horizontalCenter
        }

    }


    onClicked: {
        if (type === "app")
            WindowManager.openExplorer(desktop, "/Users/emma/Desktop/testbench", 800, 100) //applauch()
        else if (controller.isDir(itemid))
            WindowManager.openExplorer(desktop, itemid, 100, 100)
        else
            controller.openFile(itemid)
    }


    Component {
        id: textedit

        FieldEditor{
            anchors.fill:parent
            editedText: root.label
            Keys.onReturnPressed: {
                root.controller.renameFile(root.itemid, editedText)
                destroy()
            }
        }
    }

    function rename() {
        let editor = textedit.createObject(root, {"x": 0, "y": 0})
        if (editor) {editor.forceActiveFocus()}
    }


    RightClickMenu {
        anchors.fill: parent

        Repeater {
            model: root.controller.availableActions(root.itemid)

            delegate: MenuItem {
                text: modelData.text

                onTriggered: {
                    root.controller.executeAction(root.itemid, modelData.action)
                }


            }
        }

        MenuItem {
            text: "Rename"
            visible: type === "file"

            onTriggered: {
                console.log("File renamed:", root.label)
                rename()
            }
        }

        MenuItem {
            text: "Move File"
            visible: type === "file"

            onTriggered: {
                console.log("File not moved yet:", root.label)
                root.controller.moveFile(root.itemid, "/Users/emma/Desktop/testbench/new2")
            }
        }


    }

}
