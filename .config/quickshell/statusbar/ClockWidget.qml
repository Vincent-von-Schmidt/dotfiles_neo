import QtQuick

Text {
    required property string time
    required property var theme

    color: theme.color.text_primary
    font.family: theme.font.family
    font.pixelSize: theme.font.size

    text: time
}
