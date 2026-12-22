hl.workspace_rule({
    workspace   = "name:V",
    monitor     = "DP-1",
    persistent  = true, 
    default     = true
})

for i = 1, 10 do
    hl.workspace_rule({
        workspace   = i,
        monitor     = "eDP-1",
    })
end

hl.workspace_rule({
    workspace   = "name:D1",
    monitor     = "eDP-1",
})

hl.workspace_rule({
    workspace   = "name:D2",
    monitor     = "DP-1",
})

hl.workspace_rule({
    workspace   = "name:F",
    monitor     = "eDP-1",
})
