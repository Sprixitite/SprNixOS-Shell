import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

Sprix_RowOrColumn {
    id: root

    property int padding: ShellTheme.padding
    property int icon_size: ShellTheme.icon_size_medium
    property list<string> icons: layout.data

    // Rectangle {
    //     color: "blue"
    //     implicitHeight: 100
    //     implicitWidth: 10
    // }

    Repeater {
        model: root.icons

        Sprix_IconRect {
            required property variant modelData

            source: modelData
            make_mono: true
            Layout.alignment: Qt.AlignHCenter

            Layout.preferredHeight: root.icon_size
            Layout.preferredWidth:  root.icon_size
        }
    }
}