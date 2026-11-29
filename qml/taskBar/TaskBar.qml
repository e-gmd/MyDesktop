import QtQuick 2.15
import QtQuick.Controls
import "../desktop"


Rectangle {
    id: taskbar

    property Popup startMenu

    height: 65
    color: "#dd202530"

    Row {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.leftMargin: 15

        anchors.verticalCenter: parent.verticalCenter

        spacing: 10

        Button {
            text: "Start"

            onClicked: {
                if (startMenu.opened)
                    startMenu.close()
                else
                    startMenu.open()
            }
        }

        DesktopIcon {
            label: "Hanna"
            iconSource: "../../images/icons/hanna.png"

            iconSize: 32
            showLabel: false
        }

        DesktopIcon {
            label: "Hanna"
            iconSource: "../../images/icons/hanna.png"

            iconSize: 32
            showLabel: false
        }
    }
}
