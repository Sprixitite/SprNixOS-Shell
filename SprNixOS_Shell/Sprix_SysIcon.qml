import Quickshell

import QtQuick
import QtQuick.Effects

Image {
    id: root
    property bool make_mono: false


    mipmap: true
    smooth: true
    layer.enabled: make_mono
    layer.effect: ShaderEffect {
        fragmentShader: make_mono ? "Sprix_SysIcon.frag.qsb" : ""
    }
    Behavior on rotation {
        RotationAnimation {
            // direction: RotationAnimation.Clockwise
            duration: ShellTheme.responsive_medium
            easing.type: Easing.InOutBack
        }
    }
    // opacity: 0.0

    // function rotateIcon(to: real) {
    //     var anim = NumberAnimation {
    //         target: root
    //         property: "rotation"
    //         to: to
    //         duration: ShellTheme.responsive_medium
    //     }
    //     anim.start()
    // }
}