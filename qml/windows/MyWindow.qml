import QtQuick 2.15
import QtQuick.Controls

import MyDesktop 1.0

Item{
    id : root

    default property alias windowContent: content.children
    property string title: ""
    property int minWidth: 200
    property int minHeight: 120
    property int grip: 6

    signal activated()

    width: 600
    height: 400
    //visible: true

    function raise() {
            if (!parent) return
            let maxZ = 0
            for (const sibling of parent.children) {
                if (sibling !== root && sibling.z > maxZ)
                    maxZ = sibling.z
            }
            z = maxZ + 1
        }

    onActivated: raise()


    Rectangle{
        anchors.fill: parent
        color: "#202530"
        border.color: "#505565"
        radius: 8

        Column{
            spacing : 0

            Rectangle{
                id : topBar

                color: "#2b3140"

                width: root.width
                height: 20
                visible: true
                radius: 8

                DragHandler {
                                target: root
                                onActiveChanged: if (active) root.activated()
                            }

                Text {
                                anchors.centerIn: parent
                                text: root.title
                                color: "white"
                                elide: Text.ElideRight
                            }

                Button {
                    anchors { left: parent.left; top: parent.top; bottom: parent.bottom }
                    width: 20
                    text: "X"
                    onClicked: root.destroy()
                }
            }

            Item {
                id : content
                width: root.width
                height: root.height - topBar.height
                clip: true
            }


        }
    }

    TapHandler {
            acceptedButtons: Qt.AllButtons
            onPressedChanged: if (pressed) root.activated()
        }

  //  ---------- Redimensionnement ----------
    component Edge: MouseArea {
            required property int edges
            property point startPos
            property rect startGeo

            hoverEnabled: true
            cursorShape: {
                const h = edges & (Qt.LeftEdge | Qt.RightEdge)
                const v = edges & (Qt.TopEdge | Qt.BottomEdge)
                if (h && v)
                    return ((edges & Qt.LeftEdge) && (edges & Qt.TopEdge)) ||
                           ((edges & Qt.RightEdge) && (edges & Qt.BottomEdge))
                           ? Qt.SizeFDiagCursor : Qt.SizeBDiagCursor
                return h ? Qt.SizeHorCursor : Qt.SizeVerCursor
            }

            onPressed: (m) => {
                startPos = mapToItem(root.parent, m.x, m.y)
                startGeo = Qt.rect(root.x, root.y, root.width, root.height)
                root.activated()
            }

            onPositionChanged: (m) => {
                if (!pressed) return
                const p = mapToItem(root.parent, m.x, m.y)
                const dx = p.x - startPos.x
                const dy = p.y - startPos.y
                let x = startGeo.x, y = startGeo.y
                let w = startGeo.width, h = startGeo.height

                if (edges & Qt.RightEdge)  w = Math.max(root.minWidth,  startGeo.width  + dx)
                if (edges & Qt.BottomEdge) h = Math.max(root.minHeight, startGeo.height + dy)
                if (edges & Qt.LeftEdge) {
                    w = Math.max(root.minWidth, startGeo.width - dx)
                    x = startGeo.x + startGeo.width - w
                }
                if (edges & Qt.TopEdge) {
                    h = Math.max(root.minHeight, startGeo.height - dy)
                    y = startGeo.y + startGeo.height - h
                }
                root.x = x; root.y = y; root.width = w; root.height = h
            }
        }

        // bords
        Edge { edges: Qt.LeftEdge;   anchors { left: parent.left;   top: parent.top; bottom: parent.bottom; topMargin: root.grip; bottomMargin: root.grip } width: root.grip }
        Edge { edges: Qt.RightEdge;  anchors { right: parent.right; top: parent.top; bottom: parent.bottom; topMargin: root.grip; bottomMargin: root.grip } width: root.grip }
        Edge { edges: Qt.TopEdge;    anchors { top: parent.top;     left: parent.left; right: parent.right; leftMargin: root.grip; rightMargin: root.grip } height: root.grip }
        Edge { edges: Qt.BottomEdge; anchors { bottom: parent.bottom; left: parent.left; right: parent.right; leftMargin: root.grip; rightMargin: root.grip } height: root.grip }
        // coins
        Edge { edges: Qt.LeftEdge  | Qt.TopEdge;    anchors { left: parent.left;   top: parent.top }    width: root.grip * 2; height: root.grip * 2 }
        Edge { edges: Qt.RightEdge | Qt.TopEdge;    anchors { right: parent.right; top: parent.top }    width: root.grip * 2; height: root.grip * 2 }
        Edge { edges: Qt.LeftEdge  | Qt.BottomEdge; anchors { left: parent.left;   bottom: parent.bottom } width: root.grip * 2; height: root.grip * 2 }
        Edge { edges: Qt.RightEdge | Qt.BottomEdge; anchors { right: parent.right; bottom: parent.bottom } width: root.grip * 2; height: root.grip * 2 }
}

