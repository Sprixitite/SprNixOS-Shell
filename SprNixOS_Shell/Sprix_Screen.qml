import Quickshell
import Quickshell.Wayland

import "./MusicNotifier"
import "./Polkit"
import "./Sidebar"

Scope {
    required property Sprix_PolkitAgent polkitAgent
    required property ShellScreen modelData

    readonly property Sprix_Sidebar sidebar: Sprix_Sidebar {
        screen: modelData
        sprixPolkit: polkitAgent
    }

    readonly property Sprix_PolkitWindow polkitWindow: Sprix_PolkitWindow {
        screen: modelData
        sprixPolkit: polkitAgent
    }

    readonly property Sprix_MusicNotifier musicNotif: Sprix_MusicNotifier {
        screen: modelData
    }
}