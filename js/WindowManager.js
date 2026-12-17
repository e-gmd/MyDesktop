.pragma library

function openExplorer(parentItem, path, x, y) {
    var comp = Qt.createComponent("../qml/windows/ExplorerWindow.qml")


    if (comp.status === 1) {          // 1 = Component.Ready
        var w = comp.createObject(parentItem, { "x": x, "y": y, "currentPath": path})
        if (w) w.visible = true
        return w
    }

    console.log("Erreur:", comp.errorString())
    return null
}