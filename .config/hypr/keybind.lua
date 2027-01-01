local theme = require("theme")

local mainMod = "ALT" -- Sets "Windows" key as main modifier

local closeWindowBind = hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + O", hl.dsp.layout("togglesplit"))    -- dwindle only
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + J",  hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + H",  hl.dsp.focus({ direction = "left" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- vertical workspace
local focus_vertical_toggle = false
hl.bind(mainMod .. " + plus", function()
    if focus_vertical_toggle then
        hl.dispatch(hl.dsp.focus({ last = true }))
        focus_vertical_toggle = false
    else
        hl.dispatch(hl.dsp.focus({ workspace = "name:V" }))
        focus_vertical_toggle = true
    end
end)
hl.bind(mainMod .. " + SHIFT + plus" , hl.dsp.window.move({ workspace = "name:V" }))

-- vertical sec workspace
local focus_vertical_toggle = false
hl.bind(mainMod .. " + numbersign", function()
    if focus_vertical_toggle then
        hl.dispatch(hl.dsp.focus({ last = true }))
        focus_vertical_toggle = false
    else
        hl.dispatch(hl.dsp.focus({ workspace = "name:#" }))
        focus_vertical_toggle = true
    end
end)
hl.bind(mainMod .. " + SHIFT + numbersign" , hl.dsp.window.move({ workspace = "name:#" }))

-- show desktop
local show_desktop_toggle = false
local active_workspace = "1" 
hl.bind(mainMod .. " + D", function() 
    if show_desktop_toggle then
        hl.dispatch(hl.dsp.focus({ workspace = "name:V"  }))
        hl.dispatch(hl.dsp.focus({ workspace = active_workspace }))
        show_desktop_toggle = false
    else
        hl.dispatch(hl.dsp.focus({ monitor = theme.main_screen }))
        active_workspace = hl.get_active_workspace()

        hl.dispatch(hl.dsp.focus({ workspace = "name:D2" }))
        hl.dispatch(hl.dsp.focus({ workspace = "name:D1" }))
        show_desktop_toggle = true
    end
end)

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })

hl.bind("XF86MonBrightnessUp", function()
    local monitor = hl.get_active_monitor()

    if monitor.name == "eDP-1" then 
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl --device intel_backlight -e4 -n2 set 5%+"))
    elseif monitor.name == "DP-1" then 
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl --device asus_screenpad -e4 -n2 set 5%+"))
    else
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"))
    end 
end, { locked = true, repeating = true })

hl.bind("XF86MonBrightnessDown", function()
    local monitor = hl.get_active_monitor()

    if monitor.name == "eDP-1" then 
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl --device intel_backlight -e4 -n2 set 5%-"))
    elseif monitor.name == "DP-1" then 
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl --device asus_screenpad -e4 -n2 set 5%-"))
    else
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"))
    end 
end, { locked = true, repeating = true })

local asus_screenpad_toggle = true
hl.bind("code:248", function()
    if asus_screenpad_toggle then
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl --device asus_screenpad set 0%"))
        asus_screenpad_toggle = false
    else
        hl.dispatch(hl.dsp.exec_cmd("brightnessctl --device asus_screenpad set 100%"))
        asus_screenpad_toggle = true
    end
end)

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)

-- applications
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd(theme.screenshot)) -- screenshot
hl.bind("SUPER + L", hl.dsp.exec_cmd(theme.lock)) -- lock screen
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(theme.launcher)) -- launcher
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(theme.terminal)) -- terminal
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd(theme.terminal, {  -- terminal
    float = true,
    size = { "monitor_w / 2", "monitor_h / 2" }
}))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(theme.fileManager)) -- fileManager
