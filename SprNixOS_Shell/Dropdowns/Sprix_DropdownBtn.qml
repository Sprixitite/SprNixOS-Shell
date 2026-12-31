import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import ".."
import "../Separators"

RowLayout {
    id: root

    required default property Item child
    property bool dropped_down: false

    implicitHeight: Math.max(rect.height, drop_down.height)
    implicitWidth: rect.width + sep.width + drop_down.width

    spacing: 0

    Sprix_ShellRect {
        id: rect

        hard_side: Edges.Right
        color: ShellTheme.panel_medium
        radius: ShellTheme.padding

        Layout.fillWidth: true
        Layout.fillHeight: true

        implicitWidth:  rect_child.implicitWidth
        implicitHeight: rect_child.implicitHeight

        WrapperItem {
            id: rect_child
            margin: ShellTheme.padding
            children: [ root.child ]
        }
    }

    Sprix_VSep {
        id: sep
        Layout.fillHeight: true

        implicitWidth: 1
    }

    Sprix_IconBtn {
        id: drop_down
        
        hard_side: Edges.Left
        color: ShellTheme.panel_medium
        radius: ShellTheme.padding

        make_mono: true
        source: Quickshell.iconPath("go-next-symbolic")

        Layout.alignment: Qt.AlignHCenter | Qt.AlignVCenter
        Layout.fillHeight: true

        implicitHeight: 32
        implicitWidth:  32

        onPrimaryClick: {
            root.dropped_down = !root.dropped_down
            drop_down.icon_rotation = root.dropped_down ? 90 : 0
        }
    }

}