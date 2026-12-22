hl.monitor({
        output    = "DP-2",
        mode      = "1920x1080@144",
        transform = 0,
        position  = "1080x610",
        scale     = "auto",
})

hl.monitor({
        output    = "HDMI-A-1",
        mode      = "preferred",
        transform = 1,
        position  = "0x0",
        scale     = "auto",
        cm        = "auto",
})

hl.monitor({
        output    = "eDP-1",
        mode      = "preferred",
        position  = "0x0",
        scale     = "1",
})

hl.monitor({
        output    = "DP-1",
        mode      = "preferred",
        position  = "0x1080",
        scale     = "1",
})

-- fallback
hl.monitor({
        output    = "",
        mode      = "preferred",
        position  = "auto",
        scale     = "auto",
})
