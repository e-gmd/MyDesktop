import QtQuick 2.15
import QtQuick.Controls
import QtQuick.Window
import QtQuick.Layouts
import ".."
import MyDesktop 1.0

Popup {
    id: startMenu

    width: 500
    height: 700

    x: 50
    y: 50

    modal: false
    focus: true

    closePolicy: Popup.CloseOnEscape
                 | Popup.CloseOnPressOutside

    FileListModel {
        id: startfileModelList

        currentPath : "/Users/emma/"

        Component.onCompleted: {
            desktopfolder.setController(fileController)
        }
    }

    background: Rectangle {
        color: "#252a35"
        radius: 12
    }

    contentItem: Item {
        clip: true

        TabBar {
            id: bar
            width: parent.width
            TabButton {
                text: qsTr("Apps")
            }
            TabButton {
                text: qsTr("Files")
            }
        }

        StackLayout {
            y: bar.height
            width: parent.width
            height: parent.height - bar.height
            currentIndex: bar.currentIndex

            Item {
                id: appTab

                ScrollView {
                    id: appScroll
                    anchors.fill: parent
                    clip: true
                    contentWidth: availableWidth
                    ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                    Grid {
                        x: (appScroll.availableWidth - width) / 2
                        y: 20
                        columns: 4
                        spacing: 20

                        Repeater {
                            model: appListModel

                            delegate: DesktopIcon {
                                type: "app"
                                itemid: appId
                                label: name
                                iconSource: iconPath
                            }
                        }
                    }
                }
            }

            Item {
                id: fileTab

                ScrollView {
                    id: fileScroll
                    anchors.fill: parent
                    clip: true
                    contentWidth: availableWidth
                    ScrollBar.horizontal.policy: ScrollBar.AlwaysOff

                    Grid {
                        x: (fileScroll.availableWidth - width) / 2
                        y: 20
                        columns: 4
                        spacing: 20

                        Repeater {
                            model: startfileModelList

                            delegate: DesktopIcon {
                                itemid: filePath
                                label: name
                                type: "file"
                            }
                        }
                    }
                }
            }
        }
    }
}