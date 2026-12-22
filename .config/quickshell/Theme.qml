pragma Singleton

import Quickshell
import QtQuick

Singleton {
    id: root

    readonly property QtObject font: QtObject {
        id: font

        readonly property string family: "JetBrainsMono Nerd Font"
        readonly property int size: 12
    }

    readonly property QtObject color: QtObject {
        id: color

        readonly property color background_main: "#202326"
        readonly property color background_sec:  "#34373a"
        readonly property color active:          "#5e2028"
        readonly property color text_primary:    "#ffffff"
        readonly property color text_muted:      "#5c5f62"
        readonly property color connected:       "#0c752a"
        readonly property color disconnected:    this.active
    }

    readonly property QtObject config: QtObject {
        id: config

        readonly property string statusbarScreen:           "eDP-1"          // leave empty for all screens 
        readonly property string notificationScreen:        "eDP-1"   // leave empty for all screens 
        readonly property string lockStatusbarScreen:       "eDP-1"          // leave empty for all screens 
        readonly property string lockLoginScreen:           "eDP-1"          // leave empty for all screens 
        readonly property string wallpaper_screen01:        "file:///home/vincent/Pictures/sea_island.jpg" 
        readonly property string wallpaper_screen02:        "file:///home/vincent/Pictures/mountain_fog.png" 
        readonly property string name_screen01:             "eDP-1"
        readonly property string name_screen02:             "DP-1"
    }
}
