import Quickshell
import Quickshell.Widgets

import QtQuick

Rectangle {
    id: root

    color: "transparent"

    implicitHeight: wrapper.implicitHeight
    implicitWidth:  wrapper.implicitWidth

    default property alias item: wrapper.child

    readonly property real contentImplicitWidth:  wrapper.implicitWidth
    readonly property real contentImplicitHeight: wrapper.implicitHeight

    property alias margin:       wrapper.margin
    property alias leftMargin:   wrapper.leftMargin
    property alias rightMargin:  wrapper.rightMargin
    property alias topMargin:    wrapper.topMargin
    property alias bottomMargin: wrapper.bottomMargin

    property alias radius:          btn_overlay.radius
    property alias hard_side:       btn_overlay.hard_side
    property alias preventStealing: btn_mouse_area.preventStealing
    property alias propagateComposedEvents: btn_mouse_area.propagateComposedEvents

    Sprix_ShellRect {
        id: btn_overlay

        state: "RELEASED"

        anchors.fill: parent

        states: [
            State {
                name: "RELEASED"
                PropertyChanges {
                    target: btn_overlay
                    color:  Qt.rgba(1,1,1,0)
                }
            },
            State {
                name: "HOVERING"
                PropertyChanges {
                    target: btn_overlay
                    color:  Qt.rgba(1,1,1,0.25)
                }
            },
            State {
                name: "PRESSED"
                PropertyChanges {
                    target: btn_overlay
                    color:  Qt.rgba(1,1,1,0.5)
                }
            }
        ]

        transitions: Transition {
            to: "*"
            ColorAnimation { target: btn_overlay; duration: ShellTheme.responsive_fast }
        }

    }

    MouseArea {
        id: btn_mouse_area

        anchors.fill: parent
        acceptedButtons: Qt.AllButtons

        hoverEnabled: true

        onClicked: (mouse) => {
            mouse.accepted = true
            var screen_pos = btn_mouse_area.mapToGlobal(mouse.x, mouse.y)
            if (mouse.button === Qt.LeftButton) {
                root.primaryClick(mouse, screen_pos)
            } else if (mouse.button === Qt.RightButton) {
                root.secondaryClick(mouse, screen_pos)
            } else if (mouse.button === Qt.MiddleButton) {
                root.tertiaryClick(mouse, screen_pos)
            } else {
                console.log("got mouse click event of unknown type")
                mouse.accepted = false
            }
        }

        onEntered:  if (btn_overlay.state != "PRESSED") {
            btn_overlay.state = "HOVERING"
        }
        onExited:   if (btn_overlay.state != "PRESSED") {
            btn_overlay.state = "RELEASED"
        }

        onPressed:  btn_overlay.state = "PRESSED"
        onReleased: if (containsMouse) {
            btn_overlay.state = "HOVERING"
        } else {
            btn_overlay.state = "RELEASED"
        }
    }

    WrapperItem {
        id: wrapper
        // anchors.fill: parent
        margin: ShellTheme.padding
        anchors.centerIn: parent
    }

    signal primaryClick(mouse: MouseEvent, screen_pos: point)
    signal secondaryClick(mouse: MouseEvent, screen_pos: point)
    signal tertiaryClick(mouse: MouseEvent, screen_pos: point)
}