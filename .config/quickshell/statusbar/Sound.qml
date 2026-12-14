import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Text {
    id: root

    readonly property PwNode sink: Pipewire.defaultAudioSink

    color: Theme.color.text_primary
    font.family: Theme.font.family
    font.pixelSize: Theme.font.size

    text: {
        if (!sink?.ready || !sink.audio)
            return "--%"

        return "%1%".arg(Math.round(sink.audio.volume * 100))
    }

    PwObjectTracker {
        objects: [root.sink]
    }
}
