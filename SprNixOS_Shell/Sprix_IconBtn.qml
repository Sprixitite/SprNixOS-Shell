import Quickshell
import Quickshell.Widgets

Sprix_ShellBtn {
    id: root

    property alias make_mono:      iconRect.make_mono
    property alias source:         iconRect.source
    property alias icon_rotation:  iconRect.icon_rotation
    property alias padding:        iconRect.padding

    Sprix_IconRect {
        id: iconRect
        implicitHeight: root.implicitHeight
        implicitWidth:  root.implicitWidth
    }

}