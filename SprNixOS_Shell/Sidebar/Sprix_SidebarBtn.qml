import QtQuick
import QtQuick.Layouts

import ".." 

Sprix_ShellBtn {
    id: root
    default property alias data: layout.data

    required property int side

    readonly property int orientation: Sprix.side_to_orientation(root.side)

    property variant panel: undefined
    property int padding: ShellTheme.padding
    property int item_gaps: ShellTheme.padding

    Layout.fillHeight: horizontal
    Layout.fillWidth: !horizontal

    implicitHeight:  horizontal ? ShellTheme.sidebar_width : contentImplicitHeight
    implicitWidth:  !horizontal ? ShellTheme.sidebar_width : contentImplicitWidth

    margin: 0
    leftMargin:    horizontal ? ShellTheme.padding : 0
    rightMargin:   horizontal ? ShellTheme.padding : 0
    topMargin:    !horizontal ? ShellTheme.padding : 0
    bottomMargin: !horizontal ? ShellTheme.padding : 0

    Sprix_RowOrColumn {
        id: layout

        padding: item_gaps
        orientation: root.orientation

        implicitWidth:  (root.orientation === Sprix.Orientation.Vertical)   ? ShellTheme.sidebar_width : 0
        implicitHeight: (root.orientation === Sprix.Orientation.Horizontal) ? ShellTheme.sidebar_width : 0
    }

    function set_panel_side() {
        if (root.panel === undefined) { return }
        root.panel.side = root.side
    }

    onPanelChanged: set_panel_side()
    onSideChanged:  set_panel_side()

    onPrimaryClick: if (panel != undefined) {
        panel.show()
    }
}