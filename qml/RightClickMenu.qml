import QtQuick 2.15
import QtQuick.Controls

Item {

    id: root

        default property alias menuItems: contextMenu.contentData


    Menu {
        id: contextMenu

        }

    MouseArea {
        anchors.fill: parent
        acceptedButtons:  Qt.RightButton

        onClicked: function(mouse) {
            contextMenu.popup(mapToGlobal(mouse.x, mouse.y))
        }
    }

}
