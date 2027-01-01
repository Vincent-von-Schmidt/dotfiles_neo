local theme = require("theme")

hl.workspace_rule({
    workspace   = "name:V",
    monitor     = theme.sec_screen,
    persistent  = true, 
    default     = true
})

hl.workspace_rule({
    workspace   = "name:#",
    monitor     = theme.sec_screen,
})

for i = 1, 10 do
    hl.workspace_rule({
        workspace   = i,
        monitor     = theme.main_screen,
    })
end

hl.workspace_rule({
    workspace   = "name:D1",
    monitor     = theme.main_screen,
})

hl.workspace_rule({
    workspace   = "name:D2",
    monitor     = theme.sec_screen,
})

hl.workspace_rule({
    workspace   = "name:F",
    monitor     = theme.main_screen,
})
