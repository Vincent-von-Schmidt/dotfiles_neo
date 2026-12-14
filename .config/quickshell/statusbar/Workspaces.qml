import Quickshell
import Quickshell.Hyprland
import QtQuick

Rectangle {
    id: root

    color: Theme.color.background_sec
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

                color: modelData.focused ? Theme.color.active : Theme.color.background_sec
                height: root.height
                width: root.height
                radius: 4

                Text {
                    anchors.centerIn: parent
                    text: workspace.modelData.name
                    color: Theme.color.text_primary
                    font.family: Theme.font.family
                    font.pixelSize: Theme.font.size
                    font.bold: workspace.modelData.focused
                }

                MouseArea {
                    anchors.fill: parent
                    onClicked: workspace.modelData.activate()
                }
            }
        }
    }
}
