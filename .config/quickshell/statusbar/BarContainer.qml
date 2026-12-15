import Quickshell
import QtQuick

Rectangle {
    id: root

    default property alias content: row.data
    property alias spacing: row.spacing
    required property var theme
    readonly property int content_width: row.width

    color: theme.color.background_sec
    height: 24
    width: row.width + 16
    radius: 4

    Row {
        id: row
        anchors.centerIn: parent
        spacing: 8
    }
}
