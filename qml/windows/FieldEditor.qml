import QtQuick 2.15
import QtQuick.Controls

Item {

    id: root

    property string editedText


    TextField {
        id: editor

        width: root.width
        height: root.height

        font.pointSize: 12
        text: editedText

        selectByMouse: true
        focus: true

        Component.onCompleted: {
            selectAll()
        }


        Keys.onEscapePressed: {
            root.editedText = text
            destroy()
        }

        onEditingFinished: {
            root.editedText = text
        }
    }
}
