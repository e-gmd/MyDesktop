import QtQuick 2.15
import QtQuick.Controls
import ".."
import MyDesktop 1.0

Button {
    id: root

    // Propriétés personnalisées
    property string itemid
    property string label
    property int iconSize: 25
    property url iconSource : ""

    width: parent.width
    height: 30

    Component.onCompleted: {
        if(root.iconSource == ""){
            if (fileController.isDir(root.itemid))
                root.iconSource = "../../images/icons/folder.png"
            else
                root.iconSource = "../../images/icons/file.png"
        }
    }


    contentItem: Row {
        spacing: 20

        Image {
            id : image
            source: root.iconSource

            width: root.iconSize
            height: root.iconSize

            fillMode: Image.PreserveAspectFit
        }

        Text {
            id : name
            text: root.label

            color: "white"
            font.pixelSize: 12

        }

    }


    onDoubleClicked: {
        root.rename()
    }

    Component {
        id: textedit

        FieldEditor{
            anchors.fill:parent
            editedText: root.label
            Keys.onReturnPressed: {
                fileController.renameFile(root.itemid, editedText)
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
            model: fileController.availableActions(root.itemid)

            delegate: MenuItem {
                text: modelData.text

                onTriggered: {
                    fileController.executeAction(root.itemid, modelData.action)
                }
            }
        }


        MenuItem {
            text: "Rename"

            onTriggered: {
                rename()
            }
        }

        MenuItem {
            text: "Move File"

            onTriggered: {
                console.log("File not moved yet:", root.label)
                fileController.moveFile(root.itemid, "/Users/emma/Desktop/testbench/new2")
            }
        }

    }
}

