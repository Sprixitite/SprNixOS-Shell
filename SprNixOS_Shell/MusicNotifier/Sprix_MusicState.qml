pragma Singleton

import Quickshell
import Quickshell.Services.Mpris

import QtQuick

import ".."

Singleton {
    id: root

    Variants {
        model: Mpris.players.values

        delegate: Component {
            Sprix_Obj {
                id: player_wrapper
                required property MprisPlayer modelData

                Connections {
                    target: modelData

                    function onTrackChanged()     { player_wrapper.preTrackChanged()  }
                    function onPostTrackChanged() { player_wrapper.postTrackChanged() }
                }

                Component.onCompleted: this.postTrackChanged()

                function preTrackChanged() {
                    printTrackData("old track data")
                }

                function postTrackChanged() {
                    printTrackData("new track data")
                    root.newPlaying(this.getTrackData())
                }

                function printTrackData(header: string) {
                    console.log("=== " + header + " ===")
                    console.log("Track:  ", modelData.trackTitle)
                    console.log("Album:  ", modelData.trackAlbum)
                    console.log("Artist: ", modelData.trackArtist)
                    console.log("Source: ", modelData.identity)
                    console.log("DBus:   ", modelData.dbusName)
                }

                function getTrackData() : Sprix_PlayingDescriptor {
                    var track_data = Qt.createComponent("Sprix_PlayingDescriptor.qml")
                    track_data.title      = modelData.trackTitle
                    track_data.collection = modelData.trackAlbum
                    track_data.artist     = modelData.trackArtist
                    track_data.source     = modelData.identity
                    return track_data
                }
            }
        }
    }

    property list<Sprix_PlayingDescriptor> playingAll
    property Sprix_PlayingDescriptor playingMusic: Sprix_PlayingDescriptor {
        title:         "Nothing"
        collection:    "None"
        artist:        "Nobody"
        generalSource: "None"
        exactSource:   "org.mpris.MediaPlayer2.sprix.none"
    }

    signal newPlaying(playing: Sprix_PlayingDescriptor)

}