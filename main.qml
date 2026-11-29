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


// Window {
//     id: window
//     width: 640
//     height: 480
//     visible: true
//     title: qsTr("Hello World")

//     InputPanel {
//         id: inputPanel
//         z: 99
//         x: 0
//         y: window.height
//         width: window.width

//         states: State {
//             name: "visible"
//             when: inputPanel.active
//             PropertyChanges {
//                 target: inputPanel
//                 y: window.height - inputPanel.height
//             }
//         }
//         transitions: Transition {
//             from: ""
//             to: "visible"
//             reversible: true
//             ParallelAnimation {
//                 NumberAnimation {
//                     properties: "y"
//                     duration: 250
//                     easing.type: Easing.InOutQuad
//                 }
//             }
//         }
//     }
// }
