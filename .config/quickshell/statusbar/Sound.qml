import Quickshell
import Quickshell.Services.Pipewire
import QtQuick

Text {
    id: root

    required property var theme
    readonly property PwNode sink: Pipewire.defaultAudioSink
    readonly property bool isMute: sink.audio.volume === 0 || sink.audio.muted

    color: theme.color.text_primary
    font.family: theme.font.family
    font.pixelSize: theme.font.size

    text: {
        if (!sink?.ready || !sink.audio)
            return " --%"

        return " " + "%1%".arg(Math.round(sink.audio.volume * 100))
    }

    PwObjectTracker {
        objects: [root.sink]
    }
}
