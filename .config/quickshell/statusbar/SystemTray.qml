import Quickshell
import Quickshell.Io
import Quickshell.Services.SystemTray
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: root

    required property var theme
    property bool interactive: true

    color: theme.color.background_sec
    height: 24
    width: trayIcons.width
    radius: 4

    RowLayout {
        id: trayIcons
        anchors.centerIn: parent
        spacing: 2

        Repeater {
            model: SystemTray.items

            MouseArea {
                id: trayDelegate
                required property SystemTrayItem modelData

                enabled: root.interactive

                Layout.preferredWidth: 24
                Layout.preferredHeight: 24

                cursorShape: Qt.PointingHandCursor
                acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton

                onClicked: (mouse) => {
                    if (mouse.button === Qt.RightButton) {
                        if (modelData.hasMenu) {
                            menuAnchor.open()
                        }
                    }
                }

                IconImage {
                    anchors.centerIn: parent
                    source: trayDelegate.modelData.icon
                    implicitSize: 16
                }

                QsMenuAnchor {
                    id: menuAnchor
                    menu: trayDelegate.modelData.menu

                    anchor.window: trayDelegate.QsWindow.window
                    anchor.adjustment: PopupAdjustment.Flip
                    anchor.onAnchoring: {
                        const window = trayDelegate.QsWindow.window;
                        const widgetRect = window.contentItem.mapFromItem(
                            trayDelegate, // starting rect
                            0, // x
                            trayDelegate.height - 52, // y
                            trayDelegate.width, // width
                            trayDelegate.height // height
                        );
                        menuAnchor.anchor.rect = widgetRect;
                    }
                }
            }
        }
    }
}
