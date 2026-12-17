import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import Quickshell.Io
import Quickshell.Services.Notifications
import QtQuick
import QtQuick.Layouts

Scope {
    id: root

    required property var theme
    property string preferredScreen: ""

    IpcHandler {
        target: "notification"

        function dismiss(): void {
            NotificationService.dismissAll();
        }

        function doNotDisturb_toggle(): void {
            NotificationService.doNotDisturb = !NotificationService.doNotDisturb;
        }
    }

    Variants {
        model: {
            const screens = Quickshell.screens;

            if (root.preferredScreen === "")
                return screens;

            return screens.filter(screen => screen.name === root.preferredScreen);
        } 

        PanelWindow {
            id: notificationPopup

            required property var modelData
            screen: modelData

            visible: NotificationService.notifications.length > 0
            focusable: false
            color: "transparent"

            WlrLayershell.layer: WlrLayer.Overlay
            WlrLayershell.keyboardFocus: WlrKeyboardFocus.None
            WlrLayershell.namespace: "notifications"

            exclusionMode: ExclusionMode.Ignore

            anchors {
                bottom: true
                right: true
            }

            margins.bottom: 30

            implicitWidth: 380
            implicitHeight: notifColumn.implicitHeight + 20

            ColumnLayout {
                id: notifColumn
                anchors.top: parent.top
                anchors.right: parent.right
                anchors.topMargin: 10
                anchors.rightMargin: 10
                width: 360
                spacing: 8

                Repeater {
                    model: ScriptModel {
                        objectProp: "seqId"
                        values: NotificationService.notifications
                    }

                    Rectangle {
                        id: notifCard

                        required property var modelData
                        required property int index

                        Layout.fillWidth: true
                        Layout.preferredHeight: cardContent.implicitHeight + 24

                        color: root.theme.color.background_main
                        radius: 4
                        clip: true
                        border.color: root.theme.color.active
                        border.width: 1

                        HoverHandler {
                            id: cardHover
                            onHoveredChanged: notifCard.modelData.hovered = hovered
                        }

                        NumberAnimation on opacity {
                            id: entryAnim
                            from: 0; to: 1
                            duration: 200
                            easing.type: Easing.OutCubic
                            running: false
                        }
                        Component.onCompleted: entryAnim.start()

                        ColumnLayout {
                            id: cardContent

                            anchors.fill: parent
                            anchors.leftMargin: 16
                            anchors.rightMargin: 12
                            anchors.topMargin: 12
                            anchors.bottomMargin: 12
                            spacing: 6

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8

                                // Item {
                                //     Layout.preferredWidth: 16
                                //     Layout.preferredHeight: 16
                                //     Layout.alignment: Qt.AlignVCenter

                                //     IconImage {
                                //         anchors.centerIn: parent
                                //         source: Quickshell.iconPath(notifCard.modelData.appIcon, true)
                                //         implicitSize: 16
                                //         visible: notifCard.modelData.appIcon !== ""
                                //     }

                                //     Text {
                                //         anchors.centerIn: parent
                                //         visible: notifCard.modelData.appIcon === ""
                                //         text: notifCard.modelData.appName
                                //         color: root.theme.color.text_primary
                                //         font.pixelSize: 14
                                //         font.family: root.theme.font.family
                                //     }
                                // }

                                Text {
                                    text: notifCard.modelData.appName || "Notification"
                                    color: root.theme.color.text_muted
                                    font.pixelSize: 11
                                    font.family: root.theme.font.family
                                    Layout.alignment: Qt.AlignVCenter
                                }
                            }

                            Text {
                                text: notifCard.modelData.summary
                                color: root.theme.color.text_primary
                                font.pixelSize: 13
                                font.family: root.theme.font.family
                                font.bold: true
                                elide: Text.ElideRight
                                Layout.fillWidth: true
                                visible: text !== ""
                            }

                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 8
                                visible: notifCard.modelData.body !== "" || notifCard.modelData.image !== ""

                                Text {
                                    text: notifCard.modelData.body
                                    color: root.theme.color.text_primary
                                    font.pixelSize: 12
                                    font.family: root.theme.font.family
                                    wrapMode: Text.Wrap
                                    maximumLineCount: 3
                                    elide: Text.ElideRight
                                    Layout.fillWidth: true
                                    visible: text !== ""
                                    textFormat: Text.PlainText
                                }

                                Rectangle {
                                    Layout.preferredWidth: 24
                                    Layout.preferredHeight: 24
                                    radius: 4
                                    color: "transparent"
                                    clip: true
                                    visible: notifCard.modelData.image !== ""

                                    Image {
                                        anchors.fill: parent
                                        source: notifCard.modelData.image
                                        fillMode: Image.PreserveAspectCrop
                                        sourceSize.width: 24
                                        sourceSize.height: 24
                                    }
                                }
                            }

                            // ----- actions -----
                            RowLayout {
                                Layout.fillWidth: true
                                spacing: 6
                                visible: notifCard.modelData.actions.length > 0

                                Repeater {
                                    model: notifCard.modelData.actions

                                    Rectangle {
                                        id: actionBtn
                                        required property var modelData

                                        Layout.preferredHeight: 26
                                        Layout.preferredWidth: actionText.width + 16
                                        radius: 6
                                        color: root.theme.color.background_sec

                                        Text {
                                            id: actionText
                                            anchors.centerIn: parent
                                            text: actionBtn.modelData.text || ""
                                            color: root.theme.color.text_primary
                                            font.pixelSize: 11
                                            font.family: root.theme.font.family
                                        }

                                        MouseArea {
                                            id: actionHover
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: notifCard.modelData.invokeAction(actionBtn.modelData.identifier)
                                        }
                                    }
                                }
                            }
                        }

                        MouseArea {
                            anchors.fill: parent
                            anchors.topMargin: 30
                            z: -1
                            onClicked: notifCard.modelData.dismiss()
                            cursorShape: Qt.PointingHandCursor
                        }
                    }
                }
            }
        }
    }
}
