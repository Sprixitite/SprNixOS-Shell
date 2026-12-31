import Quickshell
import Quickshell.Services.UPower

import QtQuick
import QtQuick.Layouts

import ".."
import "../.."

Sprix_PopupWindow {
    required property var powerSource

    ColumnLayout {
        spacing: 0

        Sprix_ShellLabel {
            text: "Power Status"
            labelType: Sprix.LabelType.H3
        }

        Sprix_ShellLabel {
            
        }
    }
}