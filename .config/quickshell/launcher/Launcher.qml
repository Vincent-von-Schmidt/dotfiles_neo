import Quickshell
import Quickshell.Io
import Quickshell.Wayland
import Quickshell.Widgets
import QtQuick
import QtQuick.Layouts

Scope {
    id: root

    required property var theme
    property int selectedIndex: 0

    readonly property string query: searchInput.text.trim()
    readonly property bool mathMode:
        /^[\d\s+\-*\/%^().]+$/.test(query)
        && /\d/.test(query)
        && /[+\-*\/%^]/.test(query.replace(/^\s*[+-]/, ""))
        && !/\/\/|\/\*/.test(query)

    readonly property string mathResult: {
        if (!mathMode)
            return "";
        try {
            const value = eval(query.replace(/\^/g, "**"));
            if (typeof value !== "number" || !isFinite(value) )
                return "";
            return String(parseFloat(value.toPrecision(12)));
        } catch (e) {
            return "";
        }
    }

    IpcHandler {
        target: "launcher"

        function toggle(): void {
            launcher.visible = !launcher.visible

            // select query if query exists at launch
            if (searchInput.text != "")
                searchInput.selectAll()
        }
    }

    ScriptModel {
        id: filteredApps
        objectProp: "id"
        values: {
            const allApplications = [...DesktopEntries.applications.values];
            const query = searchInput.text.trim().toLowerCase();

            if (root.mathMode)
                return [];

            if (query == "")
                return allApplications.sort((a, b) => a.name.localeCompare(b.name));

            return allApplications.filter(app =>
                (app.name && app.name.toLowerCase().includes(query)) ||
                (app.genericName && app.genericName.toLowerCase().includes(query)) ||
                (app.keywords && app.keywords.some(keyword => keyword.toLowerCase().includes(query))) ||
                (app.categories && app.categories.some(category => category.toLowerCase().includes(query)))
            ).sort((a, b) => {
                const aName = a.name.toLowerCase();
                const bName = b.name.toLowerCase();
                const aStarts = aName.startsWith(query);
                const bStarts = bName.startsWith(query);

                if (aStarts && !bStarts)
                    return -1;
                
                if (!aStarts && bStarts)
                    return 1;

                return aName.localeCompare(bName);
            });
        }
    }

    PanelWindow {
        id: launcher
        visible: false
        focusable: true
        color: "transparent"

        WlrLayershell.layer: WlrLayer.Overlay
        WlrLayershell.keyboardFocus: WlrKeyboardFocus.Exclusive
        WlrLayershell.namespace: "launcher"

        exclusionMode: ExclusionMode.Ignore

        anchors {
            top: true
            bottom: true
            left: true
            right: true
        }

        Rectangle {
            id: box

            anchors.horizontalCenter: parent.horizontalCenter
            y: Math.round(parent.height * 0.25) - 16

            width: 400
            height: root.mathMode ? 144 : 500 // 144 = 50 (height) * 2 + 12 (spacing) + 2 * 16 (margins)

            color: "transparent"

            ColumnLayout {
                anchors.fill: parent
                anchors.margins: 16
                spacing: 12

                Rectangle {
                    id: searchbar

                    Layout.fillWidth: true
                    Layout.preferredHeight: 50
                    Layout.alignment: Qt.AlignTop

                    radius: 4

                    color: root.theme.color.background_main

                    TextInput {
                        id: searchInput
                        anchors.fill: parent
                        anchors.margins: 16

                        color: root.theme.color.text_primary
                        font.family: root.theme.font.family
                        font.pixelSize: root.theme.font.size

                        clip: true
                        focus: true

                        Text {
                            id: placeholder

                            anchors.left: parent.left
                            anchors.right: parent.right
                            anchors.verticalCenter: parent.verticalCenter

                            color: root.theme.color.text_muted
                            font.family: root.theme.font.family
                            font.pixelSize: root.theme.font.size

                            text: "Search..."

                            visible: !parent.text
                        }

                        onTextChanged: {
                            if (text === "") {
                                searchResults.visible = false
                            } else {
                                searchResults.visible = true
                            }
                        }

                        Keys.onEscapePressed: launcher.visible = false

                        Keys.onPressed: event => {
                            if (event.key === Qt.Key_Down) {
                                event.accepted = true;
                                root.selectedIndex = Math.min(root.selectedIndex + 1, resultList.count);
                                resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
                            } else if (event.key === Qt.Key_Up) {
                                event.accepted = true;
                                root.selectedIndex = Math.max(root.selectedIndex - 1, 0);
                                resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
                            } else if (event.key === Qt.Key_Tab) {
                                event.accepted = true;
                                root.selectedIndex = Math.min(root.selectedIndex + 1, resultList.count);
                                resultList.positionViewAtIndex(root.selectedIndex, ListView.Contain)
                            } else if (event.key === Qt.Key_Return || event.key === Qt.Key_Enter) {
                                event.accepted = true;
                                if (root.mathMode) {
                                    if (root.mathResult !== "") {
                                        Quickshell.execDetached(["wl-copy", root.mathResult]);
                                        launcher.visible = false;
                                    }
                                } else if (root.selectedIndex >= 0) {
                                    // todo: filter resultList content with custom model based on DesktopEntries
                                    const selectedApplication = filteredApps.values[root.selectedIndex]
                                    if (selectedApplication)
                                        selectedApplication.execute();
                                        launcher.visible = false;
                                }
                            }
                        }
                    }
                }

                Rectangle {
                    id: searchResults

                    // wdith: 400
                    // height: 338

                    Layout.fillWidth: true
                    Layout.fillHeight: true

                    radius: 4

                    color: root.mathMode ? root.theme.color.active : root.theme.color.background_main

                    visible: false

                    ListView {
                        id: resultList
                        model: filteredApps

                        visible: !root.mathMode

                        width: parent.width
                        height: parent.height
                        clip: true
                        spacing: 2

                        boundsBehavior: Flickable.StopAtBounds
                        currentIndex: root.selectedIndex

                        delegate: Rectangle {
                            id: entry

                            required property var modelData
                            required property int index

                            width: parent.width
                            height: 50
                            radius: 4

                            color: {
                                if (root.selectedIndex == entry.index)
                                    return root.theme.color.active
                                return "transparent"
                            }

                            RowLayout {
                                anchors.fill: parent
                                anchors.leftMargin: 12
                                anchors.rightMargin: 12
                                spacing: 6

                                IconImage {
                                    Layout.preferredWidth: 28
                                    Layout.preferredHeight: 28
                                    Layout.alignment: Qt.AlignVCenter

                                    source: Quickshell.iconPath(entry.modelData.icon ?? "", true)
                                    visible: (entry.modelData.icon ?? "") !== ""
                                }

                                Text {
                                    Layout.fillWidth: true
                                    Layout.alignment: Qt.AlignVCenter

                                    text: entry.modelData.name
                                    color: root.theme.color.text_primary
                                    font.family: root.theme.font.family
                                    font.pixelSize: root.theme.font.size
                                    font.bold: root.selectedIndex === entry.index
                                    elide: Text.ElideRight
                                }
                            }
                        }
                    }

                    // math
                    Text {
                        visible: root.mathMode
                        width: parent.width
                        height: 50
                        verticalAlignment: Text.AlignVCenter
                        leftPadding: 16

                        text: root.mathResult !== "" ? "= "  + root.mathResult : "..."
                        color: root.theme.color.text_primary
                        font.family: root.theme.font.family
                        font.pixelSize: root.theme.font.size
                        font.bold: root.selectedIndex === entry.index
                        elide: Text.ElideRight
                    }
                }
            }
        }
    }
}
