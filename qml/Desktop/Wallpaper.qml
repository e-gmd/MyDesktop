import QtQuick 2.15
import QtQuick.Controls
import ".."


Item{
    id: root

    property string desktoppath
    property string source: "../../images/wallpaper.png"

    anchors.fill: parent

    Image {
        anchors.fill: parent

        fillMode: Image.PreserveAspectCrop
        source: root.source


        }

    Rectangle{
        id : clickablearea

        anchors.fill: parent
        color: "transparent"

        RightClickMenu {

            anchors.fill: parent

            MenuItem {
                text: "New directory"

                onTriggered: {
                    fileController.createDir(root.desktoppath)
                }
            }

            MenuItem {
                text: "Test 2"

                onTriggered: {
                    console.log("test2")
                }
            }

            MenuItem {
                text: "Test 3"

                onTriggered: {
                    console.log("test3")
                }
            }
        }

    }


}

