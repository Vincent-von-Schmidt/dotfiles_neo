local M = {
    -- monitors
    main_screen = "DP-2",
    sec_screen = "HDMI-A-1",

    -- applications
    terminal = "alacritty",
    fileManager = "dolphin",
    launcher = "qs ipc call launcher toggle",
    lock = "qs ipc call pam lock",
    screenshot = "hyprshot --mode region --clipboard-only"
}

return M
