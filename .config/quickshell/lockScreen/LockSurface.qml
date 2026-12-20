import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Fusion
import Quickshell.Wayland
import "../statusbar/"

Rectangle {
	id: root

    required property var theme
	required property LockContext context
	readonly property ColorGroup colors: Window.active ? root.theme.color.background_main : root.theme.color.background_sec

	// color: colors.window
	color: "transparent"

    TimeData { id: timeData }

    // main screen
    Image {
        anchors.fill: parent
        source: root.theme.config.wallpaper_screen01
        fillMode: Image.PreserveAspectCrop
        visible: screen.name === root.theme.config.name_screen01
    }

    // secondary screen
    Image {
        anchors.fill: parent
        source: root.theme.config.wallpaper_screen02
        fillMode: Image.PreserveAspectCrop
        visible: screen.name === root.theme.config.name_screen02
    }

	// Button {
	// 	text: "Its not working, let me out"
	// 	onClicked: context.unlocked();
	// }

    Rectangle {
        anchors {
            horizontalCenter: parent.horizontalCenter
            verticalCenter: parent.verticalCenter
        }

        color: root.theme.color.background_main
        border.color: root.theme.color.active
        border.width: 2
        width: 500
        height: 150
        radius: 4

        visible: {
            if (root.theme.config.lockLoginScreen === "")
                return true;

            return screen.name === root.theme.config.lockLoginScreen
        }

        ColumnLayout {
            anchors.fill: parent
            anchors.margins: 30 

            Text {
                Layout.fillWidth: true
                Layout.preferredHeight: 30

                color: root.theme.color.text_primary
                font.family: root.theme.font.family
                font.pixelSize: root.theme.font.size
                text: "Login"
            }

            RowLayout {
                Layout.fillWidth: true
                Layout.fillHeight: true

                TextField {
                    id: passwordBox

                    implicitWidth: 400
                    padding: 10

                    color: root.theme.color.text_primary
                    // radius: 4

                    focus: true
                    enabled: !root.context.unlockInProgress
                    echoMode: TextInput.Password
                    inputMethodHints: Qt.ImhSensitiveData

                    // Update the text in the context when the text in the box changes.
                    onTextChanged: root.context.currentText = this.text;

                    // Try to unlock when enter is pressed.
                    onAccepted: root.context.tryUnlock();

                    // Update the text in the box to match the text in the context.
                    // This makes sure multiple monitors have the same text.
                    Connections {
                        target: root.context

                        function onCurrentTextChanged() {
                            passwordBox.text = root.context.currentText;
                        }
                    }

                    background: Rectangle {
                        radius: 4
                        color: root.theme.color.background_sec
                    }
                }

                Button {
                    text: ">"
                    padding: 10

                    // color: root.theme.color.text_muted

                    // don't steal focus from the text box
                    focusPolicy: Qt.NoFocus

                    enabled: !root.context.unlockInProgress && root.context.currentText !== "";
                    onClicked: root.context.tryUnlock();

                    background: Rectangle {
                        radius: 4
                        color: root.theme.color.background_sec
                    }
                }
            }
        }
    }

	// ColumnLayout {
	// 	// Uncommenting this will make the password entry invisible except on the active monitor.
	// 	// visible: Window.active

    //     visible: screen.name === "DP-2"

	// 	anchors {
	// 		horizontalCenter: parent.horizontalCenter
	// 		top: parent.verticalCenter
	// 	}

	// 	RowLayout {
	// 		TextField {
	// 			id: passwordBox

	// 			implicitWidth: 400
	// 			padding: 10

	// 			focus: true
	// 			enabled: !root.context.unlockInProgress
	// 			echoMode: TextInput.Password
	// 			inputMethodHints: Qt.ImhSensitiveData

	// 			// Update the text in the context when the text in the box changes.
	// 			onTextChanged: root.context.currentText = this.text;

	// 			// Try to unlock when enter is pressed.
	// 			onAccepted: root.context.tryUnlock();

	// 			// Update the text in the box to match the text in the context.
	// 			// This makes sure multiple monitors have the same text.
	// 			Connections {
	// 				target: root.context

	// 				function onCurrentTextChanged() {
	// 					passwordBox.text = root.context.currentText;
	// 				}
	// 			}
	// 		}

	// 		Button {
	// 			text: "Unlock"
	// 			padding: 10

	// 			// don't steal focus from the text box
	// 			focusPolicy: Qt.NoFocus

	// 			enabled: !root.context.unlockInProgress && root.context.currentText !== "";
	// 			onClicked: root.context.tryUnlock();
	// 		}
	// 	}

	// 	Label {
	// 		visible: root.context.showFailure
	// 		text: "Incorrect password"
	// 	}
	// }

    Rectangle {
        color: "transparent"

        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right

        visible: {
            if (root.theme.config.lockStatusbarScreen === "")
                return true;

            return screen.name === root.theme.config.lockStatusbarScreen
        }

        BarItem {
            id: barItem
            theme: root.theme
            isLock: true
            interactive: false

            anchors.fill: parent
            implicitWidth: parent.implicitWidth
        }

        implicitHeight: barItem.implicitHeight
    }
}
