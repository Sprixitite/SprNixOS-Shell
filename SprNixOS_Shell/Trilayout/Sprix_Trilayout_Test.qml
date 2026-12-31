import QtQuick

import ".."

Sprix_Trilayout {
    anchors.fill: parent

    Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.Start
        layout_subpos: 0

        Rectangle {
            color: "red"
            implicitHeight: ShellTheme.sidebar_width
            implicitWidth: ShellTheme.sidebar_width
        }
    }

    Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.Middle
        layout_subpos: 0

        Rectangle {
            color: "green"
            implicitHeight: ShellTheme.sidebar_width
            implicitWidth: ShellTheme.sidebar_width
        }
    }

    Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.End
        layout_subpos: 0

        Rectangle {
            color: "blue"
            implicitHeight: ShellTheme.sidebar_width
            implicitWidth: ShellTheme.sidebar_width / 2
        }
    }

    Sprix_Trilayout_Item {
        layout_pos: Sprix.TrilayoutPos.End
        layout_subpos: 1

        Rectangle {
            color: "yellow"
            implicitHeight: ShellTheme.sidebar_width / 2
            implicitWidth:  ShellTheme.sidebar_width
        }
    }

}