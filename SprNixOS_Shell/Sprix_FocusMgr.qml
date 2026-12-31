pragma Singleton

import Quickshell
import Quickshell.Hyprland

import QtQuick

Singleton {
    id: root

    Connections {
        target: Hyprland

        function onFocusedMonitorChanged() {
            root.focusedMonitorChanged()
        }
    }

    function focusedMonitorChanged() {
        if (Hyprland.focusedMonitor === null) {
            root.currentFocus = Quickshell.screens[0]
            return
        }
        for (const screen of Quickshell.screens) {
            if (screen === null) { continue }
            if (Hyprland.monitorFor(screen).focused) {
                var old = root.currentFocus
                root.currentFocus = screen
                root.focusChanged(old, screen)
                return
            }
        }
    }

    function isCurrentFocus(screen) {
        return root.currentFocus === screen
    }

    signal focusChanged(from: ShellScreen, to: ShellScreen)

    property ShellScreen currentFocus: Quickshell.screens[0]

}