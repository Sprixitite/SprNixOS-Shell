import Quickshell
import Quickshell.Widgets

import QtQuick
import QtQuick.Layouts

Item {
    id: root

    // layer.enabled: true
    opacity: 0.0
    y: ShellTheme.popup_distance

    default property Item child: Rectangle {
        color: "red"
        implicitHeight: 32
        implicitWidth:  32
    }
    property alias color:  rect.color
    property alias border_color: rect.border.color
    property alias radius: rect.radius
    property alias margin: wrapper.margin

    implicitHeight: rect.implicitHeight
    implicitWidth:  rect.implicitWidth

    Rectangle {
        id: rect
        radius: ShellTheme.padding_2x

        color: ShellTheme.panel_darkest

        border.color: ShellTheme.panel_border
        border.width: 1

        anchors.fill: parent

        implicitHeight: wrapper.implicitHeight
        implicitWidth:  wrapper.implicitWidth

        WrapperItem {
            id: wrapper
            margin: ShellTheme.padding

            anchors.fill: parent

            child: root.child
        }
    }

    ParallelAnimation {
        id: show_anim
        OpacityAnimator {
            target: root
            to: 1.0
            duration: ShellTheme.responsive_medium
            easing.type: Easing.OutCubic
        }
        NumberAnimation {
            target: root
            property: "y"
            to: 0
            duration: ShellTheme.responsive_medium
            easing.type: Easing.OutCubic
        }
        onStarted: root.shown()
    }

    ParallelAnimation {
        id: hide_anim
        OpacityAnimator {
            target: root
            to: 0.0
            duration: ShellTheme.responsive_medium
            easing.type: Easing.InCubic
        }
        NumberAnimation {
            target: root
            property: "y"
            to: ShellTheme.popup_distance
            duration: ShellTheme.responsive_medium
            easing.type: Easing.InCubic
        }
        onFinished: root.hidden()
    }

    function show() {
        hide_anim.stop()
        show_anim.start()
    }
    
    function hide() {
        show_anim.stop()
        hide_anim.start()
    }

    function set_visible(to: bool) {
        if (to) {
            root.show()
        } else {
            root.hide()
        }
    }

    signal shown()
    signal hidden()
}