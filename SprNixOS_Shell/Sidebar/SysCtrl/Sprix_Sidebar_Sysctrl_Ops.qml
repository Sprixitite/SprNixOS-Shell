import Quickshell
import Quickshell.Io
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import "../.."
import "../../Dropdowns"
import "../../Trilayout"

Rectangle {
    id: root

    color: "transparent"

    implicitHeight: ops_panel.implicitHeight + Math.max(0, dropdown_power.implicitHeight - dropdown_power.vpad)

    Sprix_ShellRect {
        id: ops_container

        anchors.left: parent.left
        anchors.right: parent.right
        implicitHeight: ops_panel.implicitHeight
        radius: ShellTheme.padding

        color: ShellTheme.panel_darkest

        Sprix_Trilayout {
            id: ops_panel

            orientation: Sprix.Orientation.Horizontal

            anchors.left: parent.left
            anchors.right: parent.right

            Sprix_Trilayout_Item {
                layout_pos:    Sprix.TrilayoutPos.End
                
                Sprix_IconBtn {
                    make_mono: true
                    source: Quickshell.iconPath("system-shutdown-symbolic")
                    implicitHeight: ShellTheme.icon_size_medium
                    implicitWidth:  ShellTheme.icon_size_medium
                    radius: ShellTheme.padding

                    onPrimaryClick: dropdown_power.open = !dropdown_power.open
                }
            }
        }

    }

    Sprix_DropdownPanel {
        id: dropdown_power

        anchors.left:  root.left
        anchors.right: root.right
        y: ops_panel.height / 2

        radius: ShellTheme.padding

        vpad: ops_panel.implicitHeight / 2

        ColumnLayout {
            // implicitHeight: shutdown_btn.implicitHeight + restart_btn.implicitHeight
            Sprix_Sidebar_Sysctrl_Op_Btn {
                type: Sprix_Sidebar_Sysctrl_Op_Btn.Type.Sleep
                Layout.fillWidth: true
            }
            Sprix_Sidebar_Sysctrl_Op_Btn {
                type: Sprix_Sidebar_Sysctrl_Op_Btn.Type.Shutdown
                Layout.fillWidth: true
            }
            Sprix_Sidebar_Sysctrl_Op_Btn {
                type: Sprix_Sidebar_Sysctrl_Op_Btn.Type.Restart
                Layout.fillWidth: true
            }
        }

        z: -10
    }

    function focusLost() {
        dropdown_power.open = false
    }
}