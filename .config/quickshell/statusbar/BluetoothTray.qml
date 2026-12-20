import Quickshell
import Quickshell.Io
import Quickshell.Bluetooth
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var theme
    property bool interactive: true

    color: "transparent"
    height: 24
    width: trayIcons.width
    radius: 4

    RowLayout {
        id: trayIcons
        anchors.centerIn: parent
        spacing: 2

        Repeater {
            model: ScriptModel {
                id: bluetooth
                objectProp: "id"
                values: {
                    const devices = [...Bluetooth.devices.values];

                    function deviceFilter(device) {
                        if (device.address == "88:C9:E8:FB:04:09") {
                            // WH-1000XM5
                            device.name = ""
                            return device
                        }
                        else if (device.address == "B8:7B:D4:1C:64:0F") {
                            // Pixel Buds Pro 2
                            device.name = "󱡏"
                            return device
                        }
                    }

                    return devices.filter(deviceFilter)
                }
            }

            Rectangle {
                id: box
                required property BluetoothDevice modelData

                Layout.preferredWidth: 20
                Layout.preferredHeight: 20

                color: this.modelData.connected ? root.theme.color.connected : root.theme.color.disconnected
                radius: 4

                MouseArea {
                    id: clickableArea

                    enabled: root.interactive
                    anchors.fill: parent

                    cursorShape: Qt.PointingHandCursor
                    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                    onClicked: (mouse) => {
                        if (mouse.button === Qt.LeftButton) {
                            if (box.modelData.connected)
                                box.modelData.disconnect()
                            else
                                box.modelData.connect()
                        }
                    }

                    Text {
                        anchors.centerIn: parent

                        color: root.theme.color.text_primary
                        font.family: root.theme.font.family
                        font.pixelSize: root.theme.font.size

                        text: box.modelData.name
                    }
                }
            }
        }
    }
}
