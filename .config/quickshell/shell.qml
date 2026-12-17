//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QSG_RENDER_LOOP=threded

import Quickshell
import Quickshell.Io
import QtQuick
import "statusbar"
import "launcher"
import "notifications"

Scope {
    Bar { 
        theme: Theme
        // preferredScreen: "HDMI-A-1"
    }

    Launcher { theme: Theme }

    NotificationPopup { 
        theme: Theme
        preferredScreen: "HDMI-A-1"
    }
}
