import Quickshell
import Quickshell.Hyprland

import QtQuick
import QtQuick.Layouts

import ".."
import "../.."

Sprix_SidebarBtn {
    id: root

    padding: 0

    panel: Sprix_Sidebar_WspcInfo_Popup {
        workspaceData: display_data
        parentControl: root
    }

    QtObject {
        id: internal
        
        property var hyprlandMonitor: null
        property var hyprlandWorkspace: {
            if (hyprlandMonitor === null) {
                return null
            } else {
                return hyprlandMonitor.activeWorkspace
            }
        }
    }

    Sprix_Workspace_Wrapper {
        id: display_data
        workspace: internal.hyprlandWorkspace
    }

    QsWindow.onWindowChanged: {
        console.log("window changed")
        internal.hyprlandMonitor = Hyprland.monitorFor(root.QsWindow.window.screen)
    }

    Sprix_IconRect {
        Layout.alignment: Qt.AlignHCenter
        padding: ShellTheme.padding
        implicitWidth: ShellTheme.icon_size_sidebar
        implicitHeight: ShellTheme.icon_size_sidebar
        make_mono: true
        source: Quickshell.iconPath("computer-symbolic")
    }

    Sprix_ShellLabel {
        Layout.alignment: Qt.AlignHCenter
        text: display_data.id
    }

    Sprix_IconRect {
        Layout.alignment: Qt.AlignHCenter
        padding: ShellTheme.padding
        implicitWidth: ShellTheme.icon_size_sidebar
        implicitHeight: ShellTheme.icon_size_sidebar
        make_mono: true
        source: Quickshell.iconPath("applications-system-symbolic")
    }

    Sprix_ShellLabel {
        Layout.alignment: Qt.AlignHCenter
        text: display_data.windows
    }

}