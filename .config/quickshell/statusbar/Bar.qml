import Quickshell
import Quickshell.Io
import QtQuick

Scope {
    id: root

    TimeData { id: timeData }

    Variants {
        model: Quickshell.screens;

        PanelWindow {
            required property var modelData
            screen: modelData

            anchors {
                bottom : true
                left: true
                right: true
            }

            implicitHeight: 30
            color: Theme.color.background_main

            // left side
            Row {
                id: left
                anchors.left: parent.left
                anchors.verticalCenter: parent.verticalCenter
                anchors.leftMargin: 5

                BarContainer {
                    width: this.content_width
                    radius: 4

                    Workspaces {
                        anchors.verticalCenter: parent.verticalCenter
                    }
                }
            }

            // center
            Row {
                id: center
                anchors.centerIn: parent
            }

            // right side
            Row {
                id: right
                anchors.right: parent.right
                anchors.verticalCenter: parent.verticalCenter
                anchors.rightMargin: 5
                spacing: 8

                BarContainer {

                    SystemTray {}

                    Sound {
                        anchors.verticalCenter: parent.verticalCenter
                    }

                    ClockWidget {
                        anchors.verticalCenter: parent.verticalCenter
                        time: timeData.time
                        color: Theme.color.text_primary
                        font.family: Theme.font.family
                        font.pixelSize: Theme.font.size
                    }
                }
            }
        }
    }

}
