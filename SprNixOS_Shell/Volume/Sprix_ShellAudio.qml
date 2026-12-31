import Quickshell
import Quickshell.Services.Pipewire

PwObjectTracker {
    objects: [
        Pipewire.defaultAudioSink
    ]

    // Default audio sink can sometimes be null, assume here that this means no output
    // Doing so silences a null deref warning that doesn't actually cause any problems in normal use
    property real volume: (Pipewire.defaultAudioSink === null) ? 0 : Pipewire.defaultAudioSink.audio.volume

    property string icon: if (volume < 0.001) {
        return Quickshell.iconPath("audio-volume-muted-symbolic")
    } else if (volume < (1/3)) {
        return Quickshell.iconPath("audio-volume-low-symbolic")
    } else if (volume < (2/3)) {
        return Quickshell.iconPath("audio-volume-medium-symbolic")
    } else if (volume <= 1) {
        return Quickshell.iconPath("audio-volume-high-symbolic")
    } else {
        return Quickshell.iconPath("audio-volume-overamplified-symbolic")
    }

    function setVolume(to: real) {
        Pipewire.defaultAudioSink.audio.volume = to
    }
}