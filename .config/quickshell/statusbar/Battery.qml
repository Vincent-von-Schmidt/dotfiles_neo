import Quickshell
import QtQuick

Text {
    id: root

    required property var theme

    color: theme.color.text_primary
    font.family: theme.font.family
    font.pixelSize: theme.font.size

    text: "󰂎 " + SystemInfo.batteryLevel
}
