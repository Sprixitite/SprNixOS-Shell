import Quickshell
import Quickshell.Wayland

import QtQuick

PanelWindow {
    id: root

    property bool keyboardFocus
    property bool keyboardFocusExclusive
    property bool mouseFocus

    anchors {
        top:    true
        bottom: true
        left:   true
        right:  true
    }

    mask: Region {
        item: area_rect
        intersection: root.mouseFocus ? Intersection.Combine : Intersection.Subtract
    }

    color: "transparent"
    exclusionMode: ExclusionMode.Ignore

    onKeyboardFocusChanged: setupKeyboardFocus()
    onKeyboardFocusExclusiveChanged: setupKeyboardFocus()

    Component.onCompleted: {
        if (root.wlrTest()) {
            root.WlrLayershell.layer = WlrLayer.Overlay
        }
    }

    Rectangle {
        id: area_rect
        color: "transparent"
        anchors.fill: parent
    }

    function setupKeyboardFocus() {
        if (root.wlrTest()) {
            if (root.keyboardFocus && root.keyboardFocusExclusive) {
                root.WlrLayershell.keyboardFocus = WlrKeyboardFocus.Exclusive
            } else if (root.keyboardFocus) {
                root.WlrLayershell.keyboardFocus = WlrKeyboardFocus.OnDemand
            } else {
                root.WlrLayershell.keyboardFocus = WlrKeyboardFocus.None
            }
        } else {
            root.focusable = root.keyboardFocus
        }
    }

    function wlrTest() {
        var present = root.WlrLayershell != null
        if (!present) {
            console.log("no wayland information found? this shell only works with QS under wayland")
        }
        return present
    }
}