import Quickshell
import Quickshell.Widgets
import Quickshell.Services.SystemTray

import QtQuick
import QtQuick.Layouts

import ".."
import "../.."

Sprix_RowOrColumn {
    id: root

    property int item_size_main: ShellTheme.icon_size_medium
    property int item_size_cross: ShellTheme.icon_size_medium

    readonly property var layout_size_main: SystemTray.items.length * item_size_main

    implicitHeight: !horizontal ? layout_size_main : item_size_cross
    implicitWidth:   horizontal ? layout_size_main : item_size_cross

    Repeater {
        model: SystemTray.items

        Sprix_IconBtn {
            required property variant modelData

            source: modelData.icon

            implicitHeight:  root.horizontal ? root.item_size_cross : root.item_size_main
            implicitWidth:  !root.horizontal ? root.item_size_cross : root.item_size_main

            onPrimaryClick:   modelData.activate()
            onSecondaryClick: (mouse, screen_pos) => modelData.display(root.QsWindow.window, screen_pos.x, screen_pos.y)
            onTertiaryClick:  modelData.secondaryActivate()
        }
    }

}