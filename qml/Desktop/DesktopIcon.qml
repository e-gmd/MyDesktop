import QtQuick 2.15
import QtQuick.Controls

Button {
    id: root

    // Propriétés personnalisées
    property string label
    property url iconSource
    property int iconSize: 48
    property bool showLabel: true

    width: 90
    height: showLabel ? 90 : 60


    background: Rectangle {
        color: root.down ? "#554a6075" : "transparent"
        radius: 8
    }

    contentItem: Column {
        spacing: 4

        Image {
            source: root.iconSource

            width: root.iconSize
            height: root.iconSize

            anchors.horizontalCenter: parent.horizontalCenter

            fillMode: Image.PreserveAspectFit
        }

        Text {
            text: root.label

            visible: root.showLabel

            color: "white"
            font.pixelSize: 12

            anchors.horizontalCenter: parent.horizontalCenter
        }
    }

}
