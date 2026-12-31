import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import "../"
import "../.."
import "../../Separators"

Sprix_PopupWindow {
    required property var time_source

    // anchor.margins.right: parentControl.width - 8

    ColumnLayout {
        spacing: 0

        Sprix_ShellLabel {
            text: Qt.formatDate(time_source.date, "dddd")
            labelType: Sprix.LabelType.H3
        }
        Sprix_ShellLabel {
            text: Qt.formatDate(time_source.date, "MMMM d, yyyy")
            labelType: Sprix.LabelType.H2
        }
    }
}