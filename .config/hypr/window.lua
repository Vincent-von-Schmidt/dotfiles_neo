-- See https://wiki.hypr.land/configuring/core/rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name = "rofi",
    match = {
        title = "Rofi",
    },
    float = true
})

hl.window_rule({
    name = "xwayland-video-bridge-fixes",
    match = {
        class = "xwaylandvideobridge"
    },

    no_initial_focus = true,
    no_focus = true,
    no_anim = true,
    no_blur = true,
    max_size = {1,1},
    opacity = 0.0
})

hl.window_rule({
    name = "steam-settings",
    match = {
        class = "steam",
        title = "Steam Settings"
    },
    float = true
})

hl.window_rule({
    name = "steam-floating",
    match = {
        class = "steam",
        title = "negative:^.*Steam.*$" 
    },
    float = true
})

hl.window_rule({
    name = "discord",
    match = {
        class = "discord",
    },
    workspace = "name:V"
})

-- TODO
-- hl.window_rule({
--     name = "bitwarden",
--     match = {
--         class = "firefox",
--         title = "Extension: (Bitwarden Password Manager) - Bitwarden — Mozilla Firefox"
--     },
--     float = true
-- })

-- ::: TODO:::
-- move fullscreen windows to main monitor
-- local fullscreen_toggle = false
-- local fullscreen_workspace = "1"
-- hl.on("window.fullscreen", function(w)
--     if fullscreen_toggle then
--         hl.dispatch(hl.dsp.window.move({ window = w, workspace = fullscreen_workspace }))
--         hl.dispatch(hl.dsp.focus({ workspace = "name:V" }))
--         hl.dispatch(hl.dsp.focus({ workspace = fullscreen_workspace }))
--         fullscreen_toggle = false
--     else
--         fullscreen_workspace = w.workspace
--         hl.dispatch(hl.dsp.window.move({ window = w, workspace = "name:F" }))
--         fullscreen_toggle = true
--     end
-- end)

