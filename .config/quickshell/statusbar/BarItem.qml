import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick

Rectangle {
    id: root

    required property var theme
    property bool isLock: false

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
            theme: root.theme

            SystemTray {
                theme: root.theme
            }

            BluetoothTray {
                theme: root.theme
            }

            Sound {
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
            }

            Battery {
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
            }

            ClockWidget {
                theme: root.theme
                anchors.verticalCenter: parent.verticalCenter
                time: timeData.time
            }
        }
    }
}
