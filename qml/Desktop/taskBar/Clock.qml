import QtQuick 2.15
import QtQuick.Controls

Item {
    id: clock

    property string currentTime: ""

    function updateTime() {
        currentTime = Qt.formatDateTime(new Date(), "HH:mm:ss")
    }

    Timer {
        interval: 1000
        running: true
        repeat: true
        triggeredOnStart: true

        onTriggered: clock.updateTime()
    }

    Text {
        anchors.centerIn: parent
        text: clock.currentTime
        font.pixelSize: 20
        color: "white"
    }
}