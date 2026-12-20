import Quickshell
import Quickshell.Hyprland
import QtQuick

Rectangle {
    id: root

    required property var theme
    property bool interactive: true

    color: theme.color.background_sec
    height: 24
    width: workspaces.width
    radius: 4

    Row {
        id: workspaces

        Repeater {
            model: Hyprland.workspaces

            Rectangle {
                id: workspace

                required property var modelData

                color: modelData.focused ? root.theme.color.active : root.theme.color.background_sec
                height: root.height
                width: root.height
                radius: 4

                Text {
                    anchors.centerIn: parent
                    text: workspace.modelData.name
                    color: root.theme.color.text_primary
                    font.family: root.theme.font.family
                    font.pixelSize: root.theme.font.size
                    font.bold: workspace.modelData.focused
                }

                MouseArea {
                    enabled: root.interactive
                    anchors.fill: parent
                    onClicked: workspace.modelData.activate()
                }
            }
        }
    }
}
