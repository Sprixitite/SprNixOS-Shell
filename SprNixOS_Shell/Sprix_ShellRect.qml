import Quickshell

import QtQuick

Rectangle {
    property var hard_side: Edges.None

    radius: ShellTheme.padding_2x
    topLeftRadius:     (hard_side & Edges.Left  || hard_side & Edges.Top)    ? 0 : radius
    topRightRadius:    (hard_side & Edges.Right || hard_side & Edges.Top)    ? 0 : radius
    bottomLeftRadius:  (hard_side & Edges.Left  || hard_side & Edges.Bottom) ? 0 : radius
    bottomRightRadius: (hard_side & Edges.Right || hard_side & Edges.Bottom) ? 0 : radius
}