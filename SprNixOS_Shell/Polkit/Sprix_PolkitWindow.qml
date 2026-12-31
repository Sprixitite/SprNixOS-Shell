import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import "../"

Sprix_OverlayPanel {
    id: root

    keyboardFocusExclusive: true
    mouseFocus: true

    Item {
        id: state_machine
        states: [
            State {
                name: "HIDE"
                when: !root.showBg
                PropertyChanges {
                    target: root
                    visible: false
                }
                PropertyChanges {
                    target: bg
                    opacity: 0
                }
            },
            State {
                name: "SHOW"
                when: root.showBg
                PropertyChanges {
                    target: root
                    visible: true
                }
                PropertyChanges {
                    target: bg
                    opacity: 0.5
                }
            }
        ]

        transitions: [
            Transition {
                to: "SHOW"
                OpacityAnimator {
                    duration: ShellTheme.responsive_medium
                    easing.type: Easing.OutCubic
                }
            },
            Transition {
                to: "HIDE"
                OpacityAnimator {
                    duration: ShellTheme.responsive_medium
                    easing.type: Easing.InCubic
                }
            }
        ]
    }

    required property Sprix_PolkitAgent sprixPolkit

    readonly property bool showBg: sprixPolkit.isActive
    readonly property bool showPrompt: Sprix_FocusMgr.isCurrentFocus(root.screen)
    onShowPromptChanged: {
        prompt_panel.set_visible(showPrompt)
        if (showPrompt) {
            response_input.forceActiveFocus()
        }
    }

    Connections {
        target: sprixPolkit
        function onRequestStart(authFlow) {
            root.keyboardFocus = true
            title_label.text = authFlow.message
            desc_label.text = authFlow.supplementaryMessage
            response_input.echoMode = authFlow.responseVisible ? TextInput.Normal : TextInput.Password
        }

        function onRequestEnd() {
            root.keyboardFocus = false
        }

        function onResponseStateChanged() {
            response_input.text = sprixPolkit.responseState
        }
    }

    Shortcut {
        sequence: "Escape"
        onActivated: root.cancelRequest()
    }

    Rectangle {
        id: bg

        color: "black"

        anchors.fill: parent
    }

    WrapperItem {
        anchors.centerIn: parent
        Sprix_PanelRect {
            id: prompt_panel

            ColumnLayout {
                Sprix_ShellLabel {
                    id: title_label
                    text: "Title"
                    Layout.alignment: Qt.AlignCenter
                    labelType: Sprix.LabelType.H2
                }
                Sprix_ShellLabel {
                    id: desc_label
                    text: "Description"
                    Layout.fillHeight: true
                }
                TextField {
                    id: response_input

                    inputMethodHints: Qt.ImhSensitiveData | Qt.ImhNoPredictiveText | Qt.ImhNoAutoUppercase
                    placeholderText: "Response"
                    text: ""

                    Layout.fillWidth: true

                    onAccepted: root.submitRequest()
                    onEditingFinished: sprixPolkit.responseState = response_input.text
                }
                RowLayout {
                    implicitHeight: 3
                    Layout.fillWidth: true
                    Sprix_ShellBtn {
                        Sprix_ShellLabel {
                            text: "Cancel"
                            labelType: Sprix.LabelType.H3
                        }
                        Layout.fillWidth:  true
                        Layout.fillHeight: true

                        onPrimaryClick: root.cancelRequest()
                    }
                    Sprix_ShellBtn {
                        Sprix_ShellLabel {
                            text: "Confirm"
                            labelType: Sprix.LabelType.H3
                        }
                        Layout.fillWidth:  true
                        Layout.fillHeight: true

                        onPrimaryClick: root.submitRequest()
                    }
                }
            }
        }
    }

    function cancelRequest() {
        console.log("Cancelling request...")
        sprixPolkit.cancelRequest()
    }

    function submitRequest() {
        console.log("Submitting request...")
        sprixPolkit.submitRequest()
    }

}