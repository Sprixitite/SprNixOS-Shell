import Quickshell
import Quickshell.Wayland

import QtQuick
import QtQuick.Layouts

import "./Separators"

WlrLayershell {
    anchors.top: true
    anchors.right: true
    anchors.bottom: true
    anchors.left: true

    layer: WlrLayer.Overlay

    color: "transparent"

    Rectangle {
        anchors.fill: parent
        color: "#88000000"

        Sprix_PanelRect {
            anchors.centerIn: parent

            WrapperItem {
                ColumnLayout {
                    Sprix_ShellLabel { 
                        text: "Confirm"
                    }

                    Sprix_HSep {
                        Layout.fillWidth: true
                    }

                    Sprix_ShellLabel {
                        text: "Lorem ipsum dolor sit amet"
                    }

                    Sprix_HSep {
                        Layout.fillWidth: true
                    }

                    RowLayout {
                        Sprix_ShellBtn {
                            Text {
                                text: "Cancel"
                            }
                        }

                        Sprix_ShellBtn {
                            Text {
                                text: "Confirm"
                            }
                        }
                    }
                }
            }
        }
    }
}