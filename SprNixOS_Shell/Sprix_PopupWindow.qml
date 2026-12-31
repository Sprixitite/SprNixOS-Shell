import Quickshell
import Quickshell.Hyprland

import QtQuick

PopupWindow {
    id: root
    default property alias child: prect.child
    required property Item parentControl

    property int side: Sprix.Side.Top
    property int edge_pad: ShellTheme.padding

    anchor.item: parentControl
    anchor.gravity: Sprix.side_to_opposite_edge(side)
    anchor.edges:   Sprix.side_to_opposite_edge(side)
    anchor.margins {
        top:    (side === Sprix.Side.Bottom) ? -edge_pad : 0
        right:  (side === Sprix.Side.Left)   ? -edge_pad : 0
        bottom: (side === Sprix.Side.Top)    ? -edge_pad : 0
        left:   (side === Sprix.Side.Right)  ? -edge_pad : 0
    }

    Component.onCompleted: {
        console.log("completed", anchor.rect)
    }

    property alias window_color: prect.color
    property alias window_border: prect.border_color
    property alias radius: prect.radius

    property int maxImplicitHeight: prect.implicitHeight
    property int maxImplicitWidth:  prect.implicitWidth

    color: "transparent"

    // Rectangle {
    //     property var child
    //     property var border_color

    //     id: prect
    //     color: "red"
    //     implicitHeight: 32
    //     implicitWidth:  32
    // }

    Sprix_PanelRect {
        id: prect
        // anchors.fill: parent
        onShown: root.visible = true
        onHidden: root.visible = false
    }

    implicitHeight: maxImplicitHeight + ShellTheme.popup_distance
    implicitWidth:  maxImplicitWidth

    HyprlandFocusGrab {
        id: grab
        windows: [ root ]
        onCleared: { prect.hide(); root.focusLost() }
    }

    function show() {
        grab.active = true
        prect.show()
    }

    signal focusLost()

}