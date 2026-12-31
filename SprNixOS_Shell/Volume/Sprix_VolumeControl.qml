import Quickshell
import Quickshell.Services.Pipewire

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

import ".."
import "../Dropdowns"
import "../Separators"

RowLayout {
    id: root

    required property variant volume_source

    Sprix_DropdownBtn {
        implicitHeight: ShellTheme.padding_4x

        RowLayout {
            anchors.fill: parent
            anchors.margins: ShellTheme.padding

            Sprix_IconBtn {
                source: root.volume_source.icon
                make_mono: true
                Layout.alignment: Qt.AlignHCenter
                implicitWidth:  ShellTheme.icon_size_small
                implicitHeight: ShellTheme.icon_size_small
                
                onPrimaryClick: if (volume_source.volume < 0.001) {
                    volume_source.setVolume(1)
                } else {
                    volume_source.setVolume(0)
                }
            }

            Slider {
                implicitWidth:  ShellTheme.padding_16x
                implicitHeight: ShellTheme.icon_size_small
                // stepSize: 0.5
                snapMode: Slider.NoSnap

                id: volume_slider
                from: 0
                value: volume_source.volume
                to: 1.5
                onMoved: {
                    volume_source.setVolume(volume_slider.value)
                }

                Sprix_VSep {
                    x: parent.width * (2/3)
                    height: parent.height
                    z: -1
                }
            }
        }
    }

}