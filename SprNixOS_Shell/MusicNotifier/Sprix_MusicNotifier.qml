import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

import ".."

Sprix_OverlayPanel {
    id: root

    anchors {
        top:    true
        left:   true
        right:  true
        bottom: false
    }

    Connections {
        target: Sprix_FocusMgr

        function onFocusChanged(from: ShellScreen, to: ShellScreen) { root.focusedMonitorChanged(to) }
    }

    Component.onCompleted: {
        root.focusedMonitorChanged(Sprix_FocusMgr.currentFocus)
    }

    function focusedMonitorChanged(to: ShellScreen) {
        root.visible = ShellTheme.music_notif_enabled && (to === root.screen)
    }

    visible: ShellTheme.music_notif_enabled

    implicitHeight: bg.implicitHeight

    Rectangle {
        id: bg

        color: ShellTheme.sidebar_color

        implicitWidth: contents_layout.implicitWidth
        implicitHeight: ShellTheme.sidebar_width

        bottomRightRadius: ShellTheme.sidebar_width / 2

        WrapperItem {
            id: contents_layout

            rightMargin: ShellTheme.padding
            leftMargin:  ShellTheme.padding

            anchors.verticalCenter: bg.verticalCenter
            RowLayout {
                Sprix_IconRect {
                    source: Quickshell.iconPath("folder-music-symbolic")
                    make_mono: true
                    implicitHeight: ShellTheme.icon_size_sidebar
                    implicitWidth:  ShellTheme.icon_size_sidebar
                }

                Sprix_ShellLabel {
                    text: "%1 // %2 // %3".arg(Sprix_MusicState.playingMusic.title).arg(Sprix_MusicState.playingMusic.collection).arg(Sprix_MusicState.playingMusic.artist)
                }
            }
        }
    }

}