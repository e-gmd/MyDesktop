import QtQuick 2.15
import QtQuick.Controls
import "taskBar"
import ".."
import "../windows"
import QtQuick.Layouts

import MyDesktop 1.0
import "../../js/WindowManager.js" as WindowManager


Item {
    id: desktop

    anchors.fill: parent

    property int spacing: 10
    property int taskBarHeight: 65
    readonly property string desktoppath: "/Users/emma/Desktop/testbench"

    Wallpaper{
        anchors.fill: parent
        desktoppath: desktop.desktoppath
    }

    FileListModel {
        id: desktopfolder

        currentPath : desktop.desktoppath

        Component.onCompleted: {
            desktopfolder.setController(fileController)
        }
    }

    StartMenu {
        id: startMenu
    }



    GridLayout {
        anchors.fill: parent
        anchors.margins: spacing

        columns: 2
        rows: 2

        columnSpacing: spacing
        rowSpacing: spacing

        // Fichiers à gauche
        Rectangle {
            color: "transparent"
            radius: 8

            Layout.fillWidth: true
            Layout.fillHeight: true

            GridView {
                anchors.fill: parent
                anchors.margins: 10

                model: desktopfolder

                cellWidth: 100
                cellHeight: 100

                delegate: DesktopIcon {
                    itemid: filePath
                    label: name
                    type: "file"
                }
            }
        }

        // Applications à droite
        Rectangle {
            color: "transparent"
            radius: 8

            Layout.fillWidth: true
            Layout.fillHeight: true

            Repeater {
                model: appListModel

                delegate: DesktopIcon {
                    x: 20
                    y: 20 + index * 100

                    itemid: appId
                    label: name
                    type: "app"
                    iconSource: iconPath
                    visible: onDesktop

                }
            }
        }

        // TaskBar en bas
        Rectangle {
            color: "transparent"
            radius: 8

            Layout.columnSpan: 2
            Layout.fillWidth: true
            Layout.preferredHeight: taskBarHeight

            TaskBar {
                anchors.fill: parent
                startMenu: startMenu

                Clock {
                    anchors.right: parent.right
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.rightMargin: 100
                }
            }
        }
    }
}