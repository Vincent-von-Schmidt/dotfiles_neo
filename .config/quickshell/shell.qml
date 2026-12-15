//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QSG_RENDER_LOOP=threded

import Quickshell
import Quickshell.Io
import QtQuick
import "statusbar"
import "launcher"

Scope {
    Bar { theme: Theme }
    Launcher { theme: Theme }
}
