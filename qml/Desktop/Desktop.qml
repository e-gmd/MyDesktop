import QtQuick 2.15
import QtQuick.Controls
import "../taskBar"

Item {

    id: desktop

    Item {
            id: desktopArea

            anchors.fill: parent
            anchors.bottomMargin: 65

            Wallpaper{
                anchors.fill: parent
            }

            DesktopIcon {
                anchors.fill: parent

                x: 30
                y: 130

                label: "Hanna"
                iconSource: "../../images/icons/hanna.png"
                }


            StartMenu{
                id : startMenu

            }


            TaskBar{
                anchors.bottom: parent.bottom
                width: parent.width
                startMenu: startMenu
            }


        }

}
