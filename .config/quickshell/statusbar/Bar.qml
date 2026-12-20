import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import QtQuick

Scope {
    id: root

    required property var theme
    property string preferredScreen: ""
    property bool interactive: true

    TimeData { id: timeData }

    Variants {
        model: {
            const screens = Quickshell.screens;

            if (root.preferredScreen === "")
                return screens;

            return screens.filter(screen => screen.name === root.preferredScreen);
        } 

        PanelWindow {
            required property var modelData
            screen: modelData

            WlrLayershell.layer: WlrLayer.Bottom

            anchors {
                bottom: true
                left: true
                right: true
            }

            BarItem {
                id: barItem
                theme: root.theme
                anchors.fill: parent
                interactive: root.interactive
            }

            implicitHeight: barItem.implicitHeight
        }
    }

}
