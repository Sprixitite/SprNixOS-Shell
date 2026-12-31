import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import "../.."
import "../../Separators"
import "../../Volume"

Sprix_PopupWindow {
    id: root
    required property variant volume_source

    onFocusLost: ops_bar.focusLost()

    implicitHeight: 512

    ColumnLayout {
        id: child
        spacing: ShellTheme.padding

        Sprix_Sidebar_Sysctrl_Ops {
            id: ops_bar
            Layout.fillWidth: true
        }

        Sprix_VolumeControl {
            volume_source: root.volume_source
        }
    }
}