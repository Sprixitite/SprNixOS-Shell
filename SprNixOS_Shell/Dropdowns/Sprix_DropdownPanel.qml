import Quickshell
import Quickshell.Widgets

import QtQuick

import ".."

Sprix_ShellRect {
    id: root
    color: ShellTheme.panel_medium
    clip: true
    layer.enabled: true

    SequentialAnimation {
        id:     show_anim
        PropertyAction {
            target: root
            property: "visible"
            value: true
        }
        NumberAnimation {
            target: root
            property: "implicitHeight"
            to: root.item.implicitHeight + (root.vpad*2)
            duration: ShellTheme.responsive_medium
            easing.type: Easing.OutCubic
        }
    }

    SequentialAnimation {
        id:     hide_anim
        NumberAnimation {
            target: root
            property: "implicitHeight"
            to: 0
            duration: ShellTheme.responsive_medium
            easing.type: Easing.InCubic
        }
        PropertyAction {
            target: root
            property: "visible"
            value: false
        }
    }

    property bool open: false
    property real vpad: 0
    property int  margin: ShellTheme.padding

    onOpenChanged: {
        if (open) {
            hide_anim.stop()
            show_anim.start()
        } else {
            hide_anim.start()
            show_anim.stop()
        }
    }

    default property Item item: Rectangle { color: "transparent" }
    
    children: [item]

    Binding { root.item.x:     root.margin                    }
    Binding { root.item.y:     root.margin + root.vpad        }
    Binding { root.item.width: root.width - (root.margin * 2) }
    Binding { root.item.height: 128 }
}