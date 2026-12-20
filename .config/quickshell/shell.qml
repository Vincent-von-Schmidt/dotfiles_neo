//@ pragma UseQApplication
//@ pragma Env QS_NO_RELOAD_POPUP=1
//@ pragma Env QSG_RENDER_LOOP=threded

import Quickshell
import Quickshell.Wayland
import Quickshell.Io
import QtQuick
import "statusbar"
import "launcher"
import "notifications"
import "lockScreen"

Scope {
    IpcHandler {
        target: "pam"

        function lock(): void {
            lock.locked = true;
        }
    }

    Bar { 
        theme: Theme
        preferredScreen: Theme.config.statusbarScreen
    }

    Launcher { theme: Theme }

    NotificationPopup { 
        theme: Theme
        preferredScreen: Theme.config.notificationScreen
    }

    LockContext {
        id: lockContext

        onUnlocked: {
            lock.locked = false;

            // Qt.quit();
        }
    }

    WlSessionLock {
		id: lock

		// Lock the session immediately when quickshell starts.
		locked: false

		WlSessionLockSurface {
			LockSurface {
                theme: Theme
				anchors.fill: parent
				context: lockContext
                width: parent.width
			}
		}
	}
}
