import QtQuick
import QtQuick.Window
import QtWayland.Compositor
import QtWayland.Compositor.XdgShell
import "qml/desktop"


import "qml/windows"

WaylandCompositor {
    id: comp
    socketName: "mydesktop-0"

    WaylandOutput {
        sizeFollowsWindow: true

        window: Window {
            visible: true
            width: 1280
            height: 720
            color: "#101418"

            Desktop{
                     anchors.fill: parent
                 }
        }
    }

    XdgShell {
        onToplevelCreated: (toplevel, xdgSurface) => {
            chrome.createObject(desktop, {
                shellSurface: xdgSurface,
                toplevel: toplevel
            })
        }
    }

    Component {
        id: chrome

        MyWindow {
            id: win

            required property var shellSurface
            required property var toplevel

            title: toplevel.title
            x: 50
            y: 50
            width: 640
            height: 400

            ShellSurfaceItem {
                anchors.fill: parent
                shellSurface: win.shellSurface
                autoCreatePopupItems: true
                onSurfaceDestroyed: win.destroy()
            }

            onActivated:
                comp.defaultSeat.keyboardFocus = win.shellSurface.surface

            onWidthChanged:
                toplevel.sendResizing(Qt.size(width, height - 24))

            onHeightChanged:
                toplevel.sendResizing(Qt.size(width, height - 24))

            Component.onCompleted: activated()
        }
    }
}
