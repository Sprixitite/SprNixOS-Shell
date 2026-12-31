import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import ".."
import "../.."
import "../../Polkit"
import "../../Separators"
import "../../Volume"

Sprix_SidebarBtn {
    id: root

    required property Sprix_PolkitAgent polkitAgent

    padding: 0

    panel: Sprix_Sidebar_Sysctrl_Popup {
        volume_source: shell_audio
        parentControl: root
    }

    Sprix_ShellAudio {
        id: shell_audio
    }

    Sprix_IconTray {
        id: icon_tray

        orientation: root.orientation

        readonly property list<string> iconList: {
            var baseIcons = [
                Quickshell.iconPath("system-shutdown-symbolic"),
                shell_audio.icon
            ]

            if (root.polkitAgent.isRegistered) {
                baseIcons = baseIcons.concat([ Quickshell.iconPath("channel-secure-symbolic") ])
            } else {
                baseIcons = baseIcons.concat([ Quickshell.iconPath("channel-insecure-symbolic") ])
            }

            return baseIcons
        }
        
        icon_size: ShellTheme.icon_size_sidebar
        padding: 0
        icons: icon_tray.iconList
    }

}