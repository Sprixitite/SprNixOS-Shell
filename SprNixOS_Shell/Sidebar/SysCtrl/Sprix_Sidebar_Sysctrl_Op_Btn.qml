import Quickshell
import Quickshell.Io
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import "../.."

Sprix_ShellBtn {
    id: root

    enum Type {
        Shutdown,
        Restart,
        Sleep
    }

    required property int type
    readonly property string icon: {
        var icon_path = Quickshell.iconPath("dialog-error-symbolic")
        if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Shutdown) {
            icon_path = Quickshell.iconPath("system-shutdown-symbolic")
        } else if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Restart) {
            icon_path = Quickshell.iconPath("system-reboot-symbolic")
        } else if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Sleep) {
            icon_path = Quickshell.iconPath("weather-clear-night-symbolic")
        }
        return icon_path
    }
    readonly property string label: {
        if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Shutdown) {
            return "Shutdown"
        } else if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Restart) {
            return "Reboot"
        } else if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Sleep) {
            return "Sleep"
        }
        return "Invalid"
    }
    readonly property list<string> cmd: {
        if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Shutdown) {
            return [ "systemctl", "poweroff" ]
        } else if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Restart) {
            return [ "systemctl", "reboot" ]
        } else if (type === Sprix_Sidebar_Sysctrl_Op_Btn.Type.Sleep) {
            return [ "systemctl", "suspend" ]
        } else {
            return []
        }
    }
    property int margin: ShellTheme.padding

    RowLayout {
        spacing: root.margin
        id: layout

        width: root.width

        Sprix_IconRect {

            make_mono: true
            source: root.icon
            Layout.alignment: Qt.AlignVCenter | Qt.AlignRight
            Layout.preferredWidth: ShellTheme.icon_size_small
            Layout.preferredHeight: ShellTheme.icon_size_small
        }

        Sprix_ShellLabel {
            text: root.label
            Layout.alignment: Qt.AlignVCenter | Qt.AlignLeft
            labelType: Sprix.LabelType.H4
        }

        Process {
            id: btn_process
            running: false
            command: root.cmd
        }
    }

    onPrimaryClick: btn_process.startDetached()
}