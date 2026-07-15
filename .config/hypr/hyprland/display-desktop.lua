-- ░█▀▄░▀█▀░█▀▀░█▀█░█░░░█▀█░█░█
-- ░█░█░░█░░▀▀█░█▀▀░█░░░█▀█░░█░
-- ░▀▀░░▀▀▀░▀▀▀░▀░░░▀▀▀░▀░▀░░▀░

hl.monitor({ output = "DP-2",     mode = "2560x1440@144",  position = "1090x480",       scale = 1, transform = 0,bitdepth = 10 })
hl.monitor({ output = "HDMI-A-1", mode = "1920x1080@60.0", position = "0x0", scale = 1, transform = 1, })
hl.monitor({ output = "DP.1", disabled=true })

-- second screen default to workspace 10
hl.workspace_rule({
    workspace = "10",
    monitor = "HDMI-A-1",
    default = true,
})