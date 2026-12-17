import QtQuick 2.15
import QtQuick.Controls
import ".."


Rectangle {
    id: taskbar

    property Popup startMenu

    height: 65
    color: "#aaacab"
    radius : 5

    Row {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.leftMargin: 15

        anchors.verticalCenter: parent.verticalCenter

        spacing: 10

        Button {
            id: stratbtn
            text: "Start"
            height: parent.height
            width: parent.height

            onClicked: startMenu.opened ? startMenu.close() : startMenu.open()


            contentItem: Text {
                    text: stratbtn.text
                    font: stratbtn.font
                    color: stratbtn.down ? "#000000" : "#FFFFFF"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    elide: Text.ElideRight
                }

                background: Rectangle {
                    anchors.fill: parent
                    anchors.margins: 5
                    color: stratbtn.down  ? "#aaacab" : "#888888";
                    radius: 4
                }
        }

        Repeater {
            model: appListModel
            anchors { top: parent.top; bottom: parent.bottom; margins: 5}

            delegate: DesktopIcon {
                id:pinnedIcon
                type: "app"
                itemid: appId
                label: name
                iconSource: iconPath
                width: parent.height +5
                visible : pinned
                showLabel: pinnedIcon.hovered
            }

        }

        Rectangle{
            color: "white"
            anchors { top: parent.top; bottom: parent.bottom; margins: 5}

            width: 1
        }

        Repeater {
            model: appListModel
            anchors { top: parent.top; bottom: parent.bottom; margins: 5}

            delegate: DesktopIcon {
                id:runningIcon
                type: "app"
                itemid: appId
                label: name
                iconSource: iconPath
                width: parent.height +5
                visible : running
                showLabel: runningIcon.hovered
            }

        }


    }
}
