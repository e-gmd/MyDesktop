import QtQuick
import QtQuick.VirtualKeyboard
import QtQuick.Window
import "qml/desktop"

Window {
    id: root

    visible: true
    visibility: Window.FullScreen

    width: 1280
    height: 720

    title: "MyDesktop"

    color: "#202530"

    Desktop{
        anchors.fill: parent
    }
}