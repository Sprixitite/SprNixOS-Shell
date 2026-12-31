
import QtQuick

Rectangle {
    id: root

    color: "transparent"

    property int padding:     ShellTheme.padding
    property alias source:    icon.source
    property alias make_mono: icon.make_mono
    property alias icon_rotation: icon.rotation

    Sprix_SysIcon {
        id: icon

        anchors.horizontalCenter: parent.horizontalCenter
        anchors.verticalCenter:   parent.verticalCenter

        anchors.margins: root.padding

        width:  Math.min(root.height, root.width) - root.padding
        height: Math.min(root.height, root.width) - root.padding
    }

}