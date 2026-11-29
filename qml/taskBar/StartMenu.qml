import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Window

Popup {
    id: startMenu

    width: 500
    height: 600

    x: 50
    y: 50

    modal: false
    focus: true

    closePolicy: Popup.CloseOnEscape
                 | Popup.CloseOnPressOutside

    background: Rectangle {
        color: "#252a35"
        radius: 12
    }

    contentItem: Item {

        Grid {
            anchors.top: parent.top
            anchors.topMargin: 100
            anchors.horizontalCenter: parent.horizontalCenter
            columns: 4
            spacing: 20

            Repeater {
                model: ["Browser", "Settings", "Files", "Terminal"]

                delegate: Rectangle {
                    width: 100
                    height: 100
                    color: "transparent"

                    Text {
                        anchors.centerIn: parent
                        text: modelData
                        color: "white"
                    }
                }
            }
        }
    }
}


