import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick

Rectangle {
    id: root

    required property var theme
    property bool isLock: false
    property bool interactive: true

    implicitHeight: 30
    color: root.theme.color.background_main

    // left side
    Row {
        id: left
        anchors.left: parent.left
        anchors.verticalCenter: parent.verticalCenter
        anchors.leftMargin: 5

        BarContainer {
            theme: root.theme
            width: this.content_width
            radius: 4

            Workspaces {
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
                interactive: root.interactive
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
        spacing: 4

        BarContainer {
            theme: root.theme

            SystemTray {
                theme: root.theme
                interactive: root.interactive
            }

            BluetoothTray {
                theme: root.theme
                interactive: root.interactive
            }
        }

        BarContainer {
            theme: root.theme
            color: soundWidget.isMute ? root.theme.color.disconnected : root.theme.color.background_sec

            Sound {
                id: soundWidget
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        BarContainer {
            theme: root.theme
            color: SystemInfo.batteryCharging ? root.theme.color.connected : root.theme.color.background_sec

            Battery {
                id: batteryWidget
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
            }
        }

        BarContainer {
            theme: root.theme

            ClockWidget {
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
                time: timeData.time
            }
        }
    }
}
