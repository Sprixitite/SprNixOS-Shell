import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import "../.."
import "../../Separators"

Sprix_PopupWindow {
    id: root
    required property var workspaceData

    ColumnLayout {
        spacing: ShellTheme.padding

        Sprix_ShellLabel {
            text: "ID: " + root.workspaceData.id
        }

        Sprix_ShellLabel {
            text: "Name: " + root.workspaceData.name
        }

        Sprix_ShellLabel {
            text: "Windows: " + root.workspaceData.windows
        }
    }
}