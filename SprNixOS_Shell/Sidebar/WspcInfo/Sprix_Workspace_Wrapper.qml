import QtQuick

QtObject {
    id: root

    required property var workspace

    readonly property string id:      (workspace === null) ? "?" : workspace.id
    readonly property string name:    (workspace === null) ? "?" : workspace.name
    readonly property string windows: (workspace === null) ? "?" : workspace.toplevels.values.length
}