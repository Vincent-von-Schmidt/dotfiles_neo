hl.workspace_rule({
    workspace   = "name:V",
    monitor     = "HDMI-A-1",
    persistent  = true, 
    default     = true
})

for i = 1, 10 do
    hl.workspace_rule({
        workspace   = i,
        monitor     = "DP-2",
    })
end

hl.workspace_rule({
    workspace   = "name:D1",
    monitor     = "DP-2",
})

hl.workspace_rule({
    workspace   = "name:D2",
    monitor     = "HDMI-A-1",
})

hl.workspace_rule({
    workspace   = "name:F",
    monitor     = "DP-2",
})
